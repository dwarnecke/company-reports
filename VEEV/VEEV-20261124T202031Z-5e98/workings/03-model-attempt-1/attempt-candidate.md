# Veeva Systems Inc. — model stage

**Constants:** `r = 9.3300% = 4.9200%` U.S. Treasury nominal 10-year par yield dated November 23, 2026 ([Treasury, Daily Treasury Par Yield Curve, row 11/23/2026, “10 Yr”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved November 24, 2026) `+ 4.4100%` implied U.S. equity-risk premium dated November 1, 2026 ([Damodaran, “Equity Risk Premiums,” trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), retrieved November 24, 2026); valuation date November 24, 2026; diluted shares `170.746m`; excess assets `$6,956.722m`; debt share `L = 0.0000%`; units are USD millions except rates and per-share values.

All forecast figures below are derived judgments. Period 1 ends November 24, 2027; period 10 ends November 24, 2036. Cash is at period end. Negative working-capital investment is a release. SBC is included in GAAP operating costs and is never added back. With no funded debt, interest, net borrowing, and the no-borrowing sensitivity are zero. Income on excess cash and investments is excluded from net income and those assets are added separately.

The calculations are rerunnable in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261124T202031Z-5e98/workings/03-model-dcf.ps1). It uses `[decimal]` arithmetic and repeated discount-factor division. Its check gives a one-year PV of `90.909090909091` for `$100` discounted at 10%.

## 1. Outcome schedules

### O1 — Integrated Standard

Period 1 combines 68/365 of FY2027 guidance with 297/365 of FY2028, in which Commercial and R&D/Quality grow 15% and 18%. The connected industry-cloud, clinical-network, data, and agent assumptions then sustain faster growth, but growth fades to 4.0% in period 10.

| P | Commercial | R&D & Quality | Revenue | Op. margin | Operating income | SBC included | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,829.9 | 2,354.4 | 4,184.3 | 31.0% | 1,297.1 | 564.9 | 298.3 | 998.8 |
| 2 | 2,086.1 | 2,754.7 | 4,840.8 | 34.0% | 1,645.9 | 568.8 | 378.5 | 1,267.3 |
| 3 | 2,357.3 | 3,195.4 | 5,552.7 | 37.0% | 2,054.5 | 555.3 | 472.5 | 1,582.0 |
| 4 | 2,640.2 | 3,674.7 | 6,314.9 | 36.9% | 2,327.5 | 604.4 | 535.3 | 1,792.2 |
| 5 | 2,917.4 | 4,152.4 | 7,069.8 | 36.7% | 2,595.6 | 646.4 | 597.0 | 1,998.6 |
| 6 | 3,180.0 | 4,609.2 | 7,789.2 | 36.6% | 2,848.6 | 678.8 | 655.2 | 2,193.4 |
| 7 | 3,418.5 | 5,024.0 | 8,442.5 | 36.4% | 3,075.5 | 699.5 | 707.4 | 2,368.1 |
| 8 | 3,623.6 | 5,375.7 | 8,999.3 | 36.3% | 3,265.5 | 707.1 | 751.1 | 2,514.4 |
| 9 | 3,804.8 | 5,671.4 | 9,476.1 | 36.1% | 3,424.9 | 703.9 | 787.7 | 2,637.2 |
| 10 | 3,956.9 | 5,898.2 | 9,855.2 | 36.0% | 3,547.9 | 689.9 | 816.0 | 2,731.9 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 50.2 | 50.2 | (34.8) | 83.7 | 0.0 | 950.0 | 0.914662 | 868.9 |
| 2 | 60.5 | 65.4 | (41.4) | 108.9 | 0.0 | 1,195.0 | 0.836607 | 999.7 |
| 3 | 72.2 | 83.3 | (46.4) | 138.8 | 0.0 | 1,478.5 | 0.765212 | 1,131.3 |
| 4 | 82.1 | 92.9 | (41.9) | 144.3 | 0.0 | 1,678.9 | 0.699911 | 1,175.1 |
| 5 | 91.9 | 102.0 | (41.5) | 146.4 | 0.0 | 1,883.6 | 0.640182 | 1,205.9 |
| 6 | 101.3 | 110.2 | (39.6) | 144.7 | 0.0 | 2,079.4 | 0.585550 | 1,217.6 |
| 7 | 109.8 | 117.0 | (35.9) | 138.7 | 0.0 | 2,258.1 | 0.535580 | 1,209.4 |
| 8 | 117.0 | 122.1 | (30.6) | 128.6 | 0.0 | 2,411.3 | 0.489875 | 1,181.2 |
| 9 | 123.2 | 125.9 | (26.2) | 115.1 | 0.0 | 2,545.7 | 0.448070 | 1,140.6 |
| 10 | 128.1 | 128.1 | (20.8) | 98.6 | 0.0 | 2,654.2 | 0.409833 | 1,087.8 |

| P | Operating assets | Operating liabilities | Debt | Operating equity | Balance check |
|---:|---:|---:|---:|---:|---:|
| 1 | 3,376.3 | 2,305.6 | 0.0 | 1,070.8 | 0.0 |
| 2 | 3,906.0 | 2,674.5 | 0.0 | 1,231.5 | 0.0 |
| 3 | 4,480.5 | 3,076.2 | 0.0 | 1,404.3 | 0.0 |
| 4 | 5,095.5 | 3,498.5 | 0.0 | 1,597.0 | 0.0 |
| 5 | 5,704.7 | 3,916.7 | 0.0 | 1,788.0 | 0.0 |
| 6 | 6,285.1 | 4,315.2 | 0.0 | 1,969.9 | 0.0 |
| 7 | 6,812.3 | 4,677.2 | 0.0 | 2,135.1 | 0.0 |
| 8 | 7,261.5 | 4,985.6 | 0.0 | 2,275.9 | 0.0 |
| 9 | 7,646.3 | 5,249.8 | 0.0 | 2,396.5 | 0.0 |
| 10 | 7,952.2 | 5,459.8 | 0.0 | 2,492.4 | 0.0 |

Period-11 revenue grows 3.0%; NOPAT is `$2,813.814m`; required net investment is `$367.819m`, or 13.07% of NOPAT; owner cash flow is `$2,445.995m`; terminal value is `$38,641.318m`.

PV of periods 1–10 is `$11,217.550m`; PV of the terminal value is `$15,836.473m`; enterprise value is `$27,054.023m`. Adding excess assets gives both unfloored and floored equity value of `$34,010.745m`, or **$199.19 per share**. Terminal value is 58.54% of enterprise value.

### O2 — Durable Specialist

Existing regulated-workflow and customer-captivity moats hold, but no new network moat is credited. FY2028 Commercial/R&D growth is 10%/15%, and period-10 growth in both product areas is 3.5%.

| P | Commercial | R&D & Quality | Revenue | Op. margin | Operating income | SBC included | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,763.6 | 2,304.3 | 4,067.9 | 30.5% | 1,240.7 | 549.2 | 285.4 | 955.3 |
| 2 | 1,931.1 | 2,626.9 | 4,558.0 | 32.0% | 1,458.6 | 558.4 | 335.5 | 1,123.1 |
| 3 | 2,104.9 | 2,968.4 | 5,073.3 | 33.5% | 1,699.6 | 558.1 | 390.9 | 1,308.7 |
| 4 | 2,273.3 | 3,309.7 | 5,583.1 | 33.3% | 1,858.4 | 590.2 | 427.4 | 1,430.9 |
| 5 | 2,432.4 | 3,640.7 | 6,073.2 | 33.1% | 2,008.5 | 616.0 | 462.0 | 1,546.5 |
| 6 | 2,578.4 | 3,950.2 | 6,528.6 | 32.9% | 2,145.1 | 634.2 | 493.4 | 1,651.7 |
| 7 | 2,707.3 | 4,226.7 | 6,934.0 | 32.6% | 2,263.5 | 643.9 | 520.6 | 1,742.9 |
| 8 | 2,829.1 | 4,459.2 | 7,288.3 | 32.4% | 2,363.5 | 645.5 | 543.6 | 1,819.9 |
| 9 | 2,942.3 | 4,659.8 | 7,602.1 | 32.2% | 2,449.0 | 640.8 | 563.3 | 1,885.7 |
| 10 | 3,045.3 | 4,822.9 | 7,868.2 | 32.0% | 2,517.8 | 629.5 | 579.1 | 1,938.7 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 48.8 | 40.7 | (20.6) | 48.8 | 0.0 | 935.3 | 0.914662 | 855.5 |
| 2 | 54.7 | 50.1 | (24.5) | 54.7 | 0.0 | 1,097.5 | 0.836607 | 918.1 |
| 3 | 60.9 | 60.9 | (25.8) | 60.9 | 0.0 | 1,273.5 | 0.765212 | 974.5 |
| 4 | 67.0 | 67.0 | (25.5) | 63.8 | 0.0 | 1,392.6 | 0.699911 | 974.7 |
| 5 | 72.9 | 72.9 | (24.5) | 65.9 | 0.0 | 1,505.1 | 0.640182 | 963.5 |
| 6 | 78.3 | 78.3 | (22.8) | 67.2 | 0.0 | 1,607.3 | 0.585550 | 941.2 |
| 7 | 83.2 | 83.2 | (20.3) | 67.4 | 0.0 | 1,695.8 | 0.535580 | 908.2 |
| 8 | 87.5 | 87.5 | (17.7) | 66.6 | 0.0 | 1,771.0 | 0.489875 | 867.6 |
| 9 | 91.2 | 91.2 | (15.7) | 65.2 | 0.0 | 1,836.2 | 0.448070 | 822.8 |
| 10 | 94.4 | 94.4 | (13.3) | 62.9 | 0.0 | 1,889.1 | 0.409833 | 774.2 |

| P | Operating assets | Operating liabilities | Debt | Operating equity | Balance check |
|---:|---:|---:|---:|---:|---:|
| 1 | 3,282.4 | 2,233.3 | 0.0 | 1,049.1 | 0.0 |
| 2 | 3,677.8 | 2,502.3 | 0.0 | 1,175.5 | 0.0 |
| 3 | 4,093.6 | 2,785.2 | 0.0 | 1,308.4 | 0.0 |
| 4 | 4,505.0 | 3,065.1 | 0.0 | 1,439.9 | 0.0 |
| 5 | 4,900.4 | 3,334.2 | 0.0 | 1,566.3 | 0.0 |
| 6 | 5,267.9 | 3,584.2 | 0.0 | 1,683.7 | 0.0 |
| 7 | 5,595.0 | 3,806.8 | 0.0 | 1,788.3 | 0.0 |
| 8 | 5,880.9 | 4,001.3 | 0.0 | 1,879.7 | 0.0 |
| 9 | 6,134.2 | 4,173.6 | 0.0 | 1,960.6 | 0.0 |
| 10 | 6,348.8 | 4,319.6 | 0.0 | 2,029.2 | 0.0 |

Period-11 revenue grows 2.5%; NOPAT is `$1,987.191m`; net investment is `$216.470m`, or 10.89% of NOPAT; owner cash flow is `$1,770.721m`; terminal value is `$25,925.643m`.

PV of explicit cash flow is `$9,000.323m`; PV of terminal value is `$10,625.174m`; enterprise value is `$19,625.498m`. Unfloored and floored equity value is `$26,582.220m`, or **$155.68 per share**. Terminal value is 54.14% of enterprise value.

### O3 — Commercial Fracture

FY2028 Commercial revenue falls 5% while R&D/Quality grows 14%. Commercial then falls a further 8%, 5%, and 2% before stabilizing; R&D/Quality remains the growing, moated business.

| P | Commercial | R&D & Quality | Revenue | Op. margin | Operating income | SBC included | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,564.5 | 2,287.6 | 3,852.1 | 28.0% | 1,078.6 | 539.3 | 248.1 | 830.5 |
| 2 | 1,439.4 | 2,585.0 | 4,024.3 | 26.0% | 1,046.3 | 523.2 | 240.7 | 805.7 |
| 3 | 1,367.4 | 2,895.2 | 4,262.5 | 24.0% | 1,023.0 | 511.5 | 235.3 | 787.7 |
| 4 | 1,340.0 | 3,184.7 | 4,524.7 | 24.6% | 1,111.8 | 523.6 | 255.7 | 856.1 |
| 5 | 1,340.0 | 3,439.4 | 4,779.5 | 25.1% | 1,201.7 | 532.6 | 276.4 | 925.3 |
| 6 | 1,353.4 | 3,680.2 | 5,033.6 | 25.7% | 1,294.4 | 539.3 | 297.7 | 996.7 |
| 7 | 1,380.5 | 3,901.0 | 5,281.5 | 26.3% | 1,388.3 | 543.2 | 319.3 | 1,069.0 |
| 8 | 1,415.0 | 4,096.1 | 5,511.1 | 26.9% | 1,480.1 | 543.2 | 340.4 | 1,139.7 |
| 9 | 1,457.5 | 4,259.9 | 5,717.4 | 27.4% | 1,568.2 | 539.1 | 360.7 | 1,207.5 |
| 10 | 1,501.2 | 4,387.7 | 5,888.9 | 28.0% | 1,648.9 | 530.0 | 379.2 | 1,269.6 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46.2 | 38.5 | 47.9 | 57.8 | 0.0 | 732.5 | 0.914662 | 670.0 |
| 2 | 48.3 | 40.2 | 14.1 | 60.4 | 0.0 | 739.3 | 0.836607 | 618.5 |
| 3 | 51.2 | 42.6 | 14.2 | 63.9 | 0.0 | 718.1 | 0.765212 | 549.5 |
| 4 | 54.3 | 46.5 | (3.3) | 63.3 | 0.0 | 803.8 | 0.699911 | 562.6 |
| 5 | 57.4 | 50.5 | (2.8) | 62.1 | 0.0 | 872.8 | 0.640182 | 558.7 |
| 6 | 60.4 | 54.7 | (2.4) | 60.4 | 0.0 | 944.4 | 0.585550 | 553.0 |
| 7 | 63.4 | 58.9 | (1.9) | 58.1 | 0.0 | 1,017.3 | 0.535580 | 544.8 |
| 8 | 66.1 | 63.0 | (1.1) | 55.1 | 0.0 | 1,088.9 | 0.489875 | 533.4 |
| 9 | 68.6 | 67.0 | (0.3) | 51.5 | 0.0 | 1,158.0 | 0.448070 | 518.9 |
| 10 | 70.7 | 70.7 | 0.7 | 47.1 | 0.0 | 1,221.9 | 0.409833 | 500.8 |

| P | Operating assets | Operating liabilities | Debt | Operating equity | Balance check |
|---:|---:|---:|---:|---:|---:|
| 1 | 3,108.3 | 2,057.0 | 0.0 | 1,051.2 | 0.0 |
| 2 | 3,247.2 | 2,128.9 | 0.0 | 1,118.4 | 0.0 |
| 3 | 3,439.4 | 2,233.6 | 0.0 | 1,205.9 | 0.0 |
| 4 | 3,651.0 | 2,367.7 | 0.0 | 1,283.3 | 0.0 |
| 5 | 3,856.6 | 2,497.6 | 0.0 | 1,358.9 | 0.0 |
| 6 | 4,061.6 | 2,626.8 | 0.0 | 1,434.8 | 0.0 |
| 7 | 4,261.7 | 2,752.4 | 0.0 | 1,509.2 | 0.0 |
| 8 | 4,446.9 | 2,868.1 | 0.0 | 1,578.8 | 0.0 |
| 9 | 4,613.4 | 2,971.4 | 0.0 | 1,642.0 | 0.0 |
| 10 | 4,751.8 | 3,056.3 | 0.0 | 1,695.4 | 0.0 |

Period-11 revenue grows 2.0%; NOPAT is `$1,295.041m`; net investment is `$112.858m`, or 8.71% of NOPAT; owner cash flow is `$1,182.184m`; terminal value is `$16,128.015m`.

PV of explicit cash flow is `$5,610.226m`; PV of terminal value is `$6,609.787m`; enterprise value is `$12,220.013m`. Unfloored and floored equity value is `$19,176.735m`, or **$112.31 per share**. Terminal value is 54.09% of enterprise value.

### O4 — Horizontal Breakout

The core follows O2. Aspen is modeled separately, with `$20m` FY2028 revenue and a growth path that produces `$636.7m` in period 10. This is a valuation judgment, not guidance; the weigh-stage evidence establishes only an early product and early adopters.

| P | Commercial | R&D & Quality | Aspen | Revenue | Op. margin | Operating income | SBC included | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,763.6 | 2,304.3 | 16.3 | 4,084.1 | 30.0% | 1,225.2 | 551.4 | 281.8 | 943.4 |
| 2 | 1,931.1 | 2,626.9 | 40.7 | 4,598.7 | 30.0% | 1,379.6 | 574.8 | 317.3 | 1,062.3 |
| 3 | 2,104.9 | 2,968.4 | 81.4 | 5,154.7 | 30.0% | 1,546.4 | 592.8 | 355.7 | 1,190.7 |
| 4 | 2,273.3 | 3,309.7 | 142.4 | 5,725.4 | 30.6% | 1,750.4 | 629.8 | 402.6 | 1,347.8 |
| 5 | 2,432.4 | 3,640.7 | 220.7 | 6,293.9 | 31.1% | 1,960.1 | 660.9 | 450.8 | 1,509.3 |
| 6 | 2,578.4 | 3,950.2 | 309.0 | 6,837.6 | 31.7% | 2,168.5 | 683.8 | 498.8 | 1,669.7 |
| 7 | 2,707.3 | 4,226.7 | 401.7 | 7,335.7 | 32.3% | 2,368.4 | 696.9 | 544.7 | 1,823.7 |
| 8 | 2,829.1 | 4,459.2 | 490.1 | 7,778.4 | 32.9% | 2,555.7 | 700.1 | 587.8 | 1,967.9 |
| 9 | 2,942.3 | 4,659.8 | 568.5 | 8,170.6 | 33.4% | 2,731.3 | 694.5 | 628.2 | 2,103.1 |
| 10 | 3,045.3 | 4,822.9 | 636.7 | 8,504.9 | 34.0% | 2,891.7 | 680.4 | 665.1 | 2,226.6 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 49.0 | 53.1 | (1.0) | 102.1 | 0.0 | 838.3 | 0.914662 | 766.7 |
| 2 | 59.8 | 75.9 | (23.2) | 126.5 | 0.0 | 942.9 | 0.836607 | 788.8 |
| 3 | 72.2 | 103.1 | (25.0) | 154.6 | 0.0 | 1,030.2 | 0.765212 | 788.3 |
| 4 | 81.0 | 110.4 | (29.8) | 157.0 | 0.0 | 1,191.1 | 0.699911 | 833.6 |
| 5 | 89.9 | 116.9 | (30.5) | 156.4 | 0.0 | 1,356.3 | 0.640182 | 868.3 |
| 6 | 98.7 | 122.1 | (30.1) | 152.4 | 0.0 | 1,524.0 | 0.585550 | 892.4 |
| 7 | 106.9 | 125.8 | (28.7) | 144.6 | 0.0 | 1,688.9 | 0.535580 | 904.5 |
| 8 | 114.5 | 127.8 | (26.7) | 133.3 | 0.0 | 1,848.0 | 0.489875 | 905.3 |
| 9 | 121.4 | 128.4 | (24.9) | 119.1 | 0.0 | 2,001.9 | 0.448070 | 897.0 |
| 10 | 127.6 | 127.6 | (22.6) | 102.1 | 0.0 | 2,147.1 | 0.409833 | 879.9 |

| P | Operating assets | Operating liabilities | Debt | Operating equity | Balance check |
|---:|---:|---:|---:|---:|---:|
| 1 | 3,295.5 | 2,221.8 | 0.0 | 1,073.7 | 0.0 |
| 2 | 3,710.7 | 2,501.7 | 0.0 | 1,209.0 | 0.0 |
| 3 | 4,159.3 | 2,804.1 | 0.0 | 1,355.2 | 0.0 |
| 4 | 4,619.9 | 3,118.7 | 0.0 | 1,501.1 | 0.0 |
| 5 | 5,078.5 | 3,432.9 | 0.0 | 1,645.7 | 0.0 |
| 6 | 5,517.2 | 3,734.3 | 0.0 | 1,782.9 | 0.0 |
| 7 | 5,919.2 | 4,011.6 | 0.0 | 1,907.6 | 0.0 |
| 8 | 6,276.4 | 4,259.2 | 0.0 | 2,017.2 | 0.0 |
| 9 | 6,592.9 | 4,479.8 | 0.0 | 2,113.0 | 0.0 |
| 10 | 6,862.6 | 4,669.2 | 0.0 | 2,193.4 | 0.0 |

Period-11 revenue grows 3.0%; NOPAT is `$2,293.381m`; net investment is `$299.788m`, or 13.07% of NOPAT; owner cash flow is `$1,993.593m`; terminal value is `$31,494.353m`.

PV of explicit cash flow is `$8,524.987m`; PV of terminal value is `$12,907.413m`; enterprise value is `$21,432.401m`. Unfloored and floored equity value is `$28,389.123m`, or **$166.27 per share**. Terminal value is 60.22% of enterprise value.

### O5 — Suite Commoditized

Commercial and R&D/Quality decline 12% and 8% in FY2028, followed by further losses. Revenue bottoms in periods 5–6, while restructuring and a surviving customer base restore a 15% margin and 1% growth by period 10.

| P | Commercial | R&D & Quality | Revenue | Op. margin | Operating income | SBC included | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,471.6 | 1,919.9 | 3,391.6 | 22.0% | 746.1 | 491.8 | 171.6 | 574.5 |
| 2 | 1,250.9 | 1,728.0 | 2,978.8 | 15.0% | 446.8 | 409.6 | 102.8 | 344.1 |
| 3 | 1,100.8 | 1,589.7 | 2,690.5 | 8.0% | 215.2 | 349.8 | 49.5 | 165.7 |
| 4 | 1,012.7 | 1,510.2 | 2,522.9 | 9.0% | 227.1 | 317.2 | 52.2 | 174.8 |
| 5 | 972.2 | 1,480.0 | 2,452.2 | 10.0% | 245.2 | 297.8 | 56.4 | 188.8 |
| 6 | 972.2 | 1,480.0 | 2,452.2 | 11.0% | 269.7 | 287.3 | 62.0 | 207.7 |
| 7 | 981.9 | 1,494.8 | 2,476.8 | 12.0% | 297.2 | 279.5 | 68.4 | 228.9 |
| 8 | 991.7 | 1,509.8 | 2,501.5 | 13.0% | 325.2 | 271.6 | 74.8 | 250.4 |
| 9 | 1,001.7 | 1,524.9 | 2,526.5 | 14.0% | 353.7 | 263.5 | 81.4 | 272.4 |
| 10 | 1,011.7 | 1,540.1 | 2,551.8 | 15.0% | 382.8 | 255.2 | 88.0 | 294.7 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40.7 | 27.1 | 114.9 | 67.8 | 0.0 | 405.3 | 0.914662 | 370.8 |
| 2 | 34.3 | 20.9 | 38.0 | 52.1 | 0.0 | 267.3 | 0.836607 | 223.6 |
| 3 | 29.6 | 16.1 | 29.8 | 40.4 | 0.0 | 109.0 | 0.765212 | 83.4 |
| 4 | 27.4 | 16.6 | 0.0 | 34.6 | 0.0 | 151.1 | 0.699911 | 105.7 |
| 5 | 26.3 | 17.5 | 0.0 | 30.5 | 0.0 | 167.1 | 0.640182 | 107.0 |
| 6 | 25.9 | 18.9 | 0.0 | 27.3 | 0.0 | 187.4 | 0.585550 | 109.7 |
| 7 | 25.8 | 20.5 | 0.0 | 24.4 | 0.0 | 209.7 | 0.535580 | 112.3 |
| 8 | 25.7 | 22.2 | 0.0 | 21.4 | 0.0 | 232.5 | 0.489875 | 113.9 |
| 9 | 25.6 | 23.8 | 0.0 | 18.4 | 0.0 | 255.8 | 0.448070 | 114.6 |
| 10 | 25.5 | 25.5 | 0.0 | 15.3 | 0.0 | 279.4 | 0.409833 | 114.5 |

| P | Operating assets | Operating liabilities | Debt | Operating equity | Balance check |
|---:|---:|---:|---:|---:|---:|
| 1 | 2,736.7 | 1,760.2 | 0.0 | 976.4 | 0.0 |
| 2 | 2,403.6 | 1,516.2 | 0.0 | 887.4 | 0.0 |
| 3 | 2,171.0 | 1,342.6 | 0.0 | 828.4 | 0.0 |
| 4 | 2,035.8 | 1,258.9 | 0.0 | 776.8 | 0.0 |
| 5 | 1,978.7 | 1,223.7 | 0.0 | 755.0 | 0.0 |
| 6 | 1,978.7 | 1,223.7 | 0.0 | 755.0 | 0.0 |
| 7 | 1,998.5 | 1,235.9 | 0.0 | 762.6 | 0.0 |
| 8 | 2,018.5 | 1,248.3 | 0.0 | 770.2 | 0.0 |
| 9 | 2,038.7 | 1,260.7 | 0.0 | 777.9 | 0.0 |
| 10 | 2,059.0 | 1,273.3 | 0.0 | 785.7 | 0.0 |

Period-11 revenue grows 1.0%; NOPAT is `$297.680m`; with no terminal moat, `R = r = 9.33%`; net investment is `$31.906m`, or 10.72% of NOPAT; owner cash flow is `$265.775m`; terminal value is `$3,190.572m`.

PV of explicit cash flow is `$1,455.594m`; PV of terminal value is `$1,307.601m`; enterprise value is `$2,763.195m`. Unfloored and floored equity value is `$9,719.917m`, or **$56.93 per share**. Terminal value is 47.32% of enterprise value.

## 2. Material assumptions and evidence

| Assumption | Value and outcomes | Evidence, classification, and limitation |
|---|---|---|
| Period-1 construction | All outcomes use 68/365 of FY2027 and 297/365 of FY2028. FY2027 Commercial is `$1,630.870m`; R&D/Quality is `$2,053.630m`. | **Derived.** FY2027 midpoint revenue is `$3,684.5m`, comprising approximately `$3,080m` subscription and `$604.5m` services; Commercial and R&D/Quality subscription guidance is `$1,405m` and `$1,675m`. Services are allocated 37.3648%/62.6352% using H1 product-area services. Sources: Veeva, [Q2 FY2027 prepared remarks, pp. 5–6](https://s206.q4cdn.com/200001835/files/doc_financials/2027/q2/Veeva-Q2-27-Earnings-Prepared-Remarks.pdf), and [Q2 FY2027 Form 10-Q, Note 14, pp. 18–19](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm), retrieved November 24, 2026. |
| Latest run rate | The FY2027 midpoint is retained rather than raised. | **Judgment.** At November 5, Veeva expected Q3 to meet or exceed prior guidance, but did not update full-year GAAP or segment guidance. Source: Veeva, [November 5, 2026 Form 8-K, Item 2.02 and Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000039/veev-20261105.htm), retrieved November 24, 2026. |
| O1 segment growth | FY2028 Commercial/R&D: 15%/18%. Periods 2–10: Commercial 14%, 13%, 12%, 10.5%, 9%, 7.5%, 6%, 5%, 4%; R&D/Quality 17%, 16%, 15%, 13%, 11%, 9%, 7%, 5.5%, 4%. | **Judgment implementing O1.** Evidence is product breadth, CRM migration progress, newer-product penetration, Clinical Network, Study Suite, Data Cloud, and Falcon. Veeva’s figures are management estimates, not independently measured market shares. Source: Veeva, [2026 Investor Day, pp. 9–30, 42–48, 56–57](https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf), retrieved November 24, 2026. |
| O2 segment growth | FY2028 10%/15%. Periods 2–10: Commercial 9.5%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.5%; R&D/Quality 14%, 13%, 11.5%, 10%, 8.5%, 7%, 5.5%, 4.5%, 3.5%. | **Judgment implementing O2.** It allows mature applications to slow while lower-penetration applications replace growth unevenly. The model does not mechanically adopt management’s `$6bn` 2030 run-rate objective. Same Investor Day source and locations as above. |
| O3 segment growth | FY2028 Commercial/R&D: −5%/14%. Periods 2–10: Commercial −8%, −5%, −2%, 0%, 1%, 2%, 2.5%, 3%, 3%; R&D/Quality 13%, 12%, 10%, 8%, 7%, 6%, 5%, 4%, 3%. | **Judgment implementing O3.** The loss is isolated principally to CRM and Commercial pull-through; R&D/Quality’s separate regulated workflows remain captive. Veeva disclosed 200+ Vault CRM customers live, five top-20 live, and 14 committed, which argues against a more severe central loss. Source: Investor Day, p. 18. |
| O4 Aspen | Core growth equals O2. Aspen FY2028 revenue is `$20m`; subsequent growth is 150%, 100%, 75%, 55%, 40%, 30%, 22%, 16%, and 12%. | **Judgment implementing O4; not company guidance.** Veeva describes Aspen as a next-generation horizontal CRM focused on early adopters and a “chance for greatness,” but discloses no revenue, renewal, or implementation economics. Source: Investor Day, p. 34. |
| O5 segment growth | FY2028 Commercial/R&D: −12%/−8%. Periods 2–10 Commercial: −15%, −12%, −8%, −4%, 0%, then 1% annually; R&D/Quality: −10%, −8%, −5%, −2%, 0%, then 1% annually. | **Judgment implementing O5.** The path assumes switching-cost failure across both product areas, followed by a solvent restructuring. Regulation, embedded workflows, and the existing customer base argue against assigning it more than the weigh-stage 5% probability. |
| GAAP margins | P1/P3/P10: O1 31%/37%/36%; O2 30.5%/33.5%/32%; O3 28%/24%/28%; O4 30%/30%/34%; O5 22%/8%/15%. | **Judgment.** Veeva’s FY2026 GAAP margin was 28.7%, or 29.6% excluding the `$30.627m` IQVIA settlement charge; normalized TTM was 30.8%. Veeva’s non-GAAP figures are not used as margins because they exclude SBC. Source: Veeva, Investor Day pp. 49 and 59; [Q2 10-Q non-GAAP reconciliation, p. 26](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm). Persistence is benchmarked below. |
| SBC included in costs | P1/P3/P10 revenue ratios: O1 13.5%/10%/7%; O2 13.5%/11%/8%; O3 14%/12%/9%; O4 13.5%/11.5%/8%; O5 14.5%/13%/10%. | **Judgment.** FY2026 SBC was 14.8% of revenue; H1 FY2027 SBC was `$256.062m`, about 14.1% of revenue. The decline assumes scale and a lower mature award burden, not that SBC becomes free. SBC remains inside operating expense and is not added back. Sources: Investor Day p. 59; Q2 10-Q pp. 6–7 and 15. |
| Tax | 23.0% of operating income in all periods/outcomes; no NOL is used. | **Judgment anchored to recent results.** H1 FY2027 effective tax was 23.3%; cash tax paid was `$151.543m` on `$697.060m` pretax income, or 21.7%. The U.S. statutory rate is 21%, with state, foreign, SBC, credits, and FDDEI causing differences. Source: Q2 10-Q pp. 7, 13, and 25. |
| D&A ratios | P1/P3/P10: O1 1.2%/1.3%/1.3%; O2 1.2% throughout; O3 1.2% throughout; O4 1.2%/1.4%/1.5%; O5 1.2%/1.1%/1.0%. | **Judgment from history.** TTM D&A was `$40.482m`, or 1.17% of revenue; FY2026 was `$37.972m`. Source: Veeva [FY2026 Form 10-K, statements of cash flows, p. 59](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm) and Q2 10-Q p. 7. |
| Capex ratios | P1/P3/P10: O1 1.2%/1.5%/1.3%; O2 1.0%/1.2%/1.2%; O3 1.0%/1.0%/1.2%; O4 1.3%/2.0%/1.5%; O5 0.8%/0.6%/1.0%. | **Judgment from history and outcome needs.** TTM capex was `$26.691m`, or 0.77% of revenue; FY2026 was `$29.131m`. O1/O4 require more data, network, and new-platform infrastructure. Same 10-K and 10-Q cash-flow locations. |
| Other reinvestment ratios | P1/P3/P10: O1 2.0%/2.5%/1.0%; O2 1.2%/1.2%/0.8%; O3 1.5%/1.5%/0.8%; O4 2.5%/3.0%/1.2%; O5 2.0%/1.5%/0.6%. | **Judgment.** Includes deferred commissions, acquisitions, bought intangibles, and any capitalized software not separately disclosed. TTM deferred-commission additions were `$19.959m`; H1 acquisitions were `$81.833m`, including Ostro. Veeva disclosed `$70m` net consideration for Ostro and `$25.5m` purchased intangibles. Source: Q2 10-Q pp. 7, 9, and 11. |
| Working capital | Normalized opening NWC is −4.96% of FY2027 revenue. P1/P3/P10 ratios: O1 −5.2%/−5.5%/−5.5%; O2 −5% throughout; O3 −3.5%/−2.5%/−2%; O4 −4.5%/−4.5%/−5%; O5 −2%/0%/0%. | **Derived opening ratio; forecast judgment.** The opening ratio uses January 31 receivables, unbilled receivables, prepaid assets, deferred commissions, payables, accrued liabilities, tax payable, and deferred revenue, avoiding July’s pronounced billing seasonality. O3/O5 assume deferred-revenue funding weakens and therefore consume cash. Source: Q2 10-Q balance sheet, p. 4. |
| Operating balance sheet | Operating cash 5.00% of revenue; current operating assets excluding cash 45.90%; long-term operating assets 29.79%; long-term operating liabilities 4.00%. Current operating liabilities are the amount required to produce the outcome’s NWC ratio; operating equity balances the sheet. | **Rounded derived ratios/judgment.** Based principally on January 31, 2026 balances because the annual billing date is more representative than July. Long-term operating assets include PPE, ROU assets, goodwill, intangibles, deferred tax assets, and other assets. Each period balances to zero. Source: Q2 10-Q p. 4. |
| Liability classification and financing | Operating leases of `$151.695m`, deferred revenue, payables, tax, and other liabilities are operating. No pension or funded debt is disclosed. `L = 0`; debt, interest, and net borrowing remain zero. | **Classification judgment based on sourced balances.** Leases provide premises used in operations and are therefore operating rather than financing. Lease liabilities comprise `$14.635m` current and `$137.060m` long-term. Source: Q2 10-Q pp. 4 and 14. |
| Excess assets | `$7,242.947m` cash and short-term investments less `$184.225m` minimum operating cash and `$102m` potentially trapped foreign cash = `$6,956.722m`. | Liquid assets and foreign cash are **sourced**; deductions and result are **judgments/derived**. Minimum cash is 5% of FY2027 midpoint revenue. All foreign cash is excluded even though only an undisclosed portion is designated indefinitely reinvested, making the treatment conservative. Source: Q2 10-Q pp. 4 and 27. |
| Cash movement after July | July 31 liquid assets are carried unchanged to November 24. | **Judgment and limitation.** The November update addressed revenue guidance, not cash, investments, repurchases, acquisitions, exercises, or working capital. Operating cash generated after July may be offset by repurchases or investment. The next 10-Q is required to settle the amount. |
| Diluted shares | `170.746m`, held constant. | **Inherited derived judgment from research**, as required. It starts with 161.909m shares at August 25, 2026 and includes estimated incremental options and all 3.772m unreleased RSUs. Veeva disclosed 14.922m options at a `$181.57` weighted strike. Source: Q2 10-Q cover and stock-compensation note, pp. 1 and 15–17. The estimate cannot capture post-July repurchases, grants, exercises, or forfeitures. |
| Interest and investment income | Zero in every forecast period. | **Model treatment.** Veeva has no funded debt, while interest on excess investments is removed so the corresponding assets can be added separately. Veeva states that other income principally consists of interest income and investment accretion. Source: Q2 10-Q p. 22. |
| Terminal growth | O1 3.0%; O2 2.5%; O3 2.0%; O4 3.0%; O5 1.0%. | **Judgment.** These are below the approximately 4% nominal rate implied by the Federal Reserve’s September 2026 longer-run medians of 2.0% real GDP and 2.0% PCE inflation. Source: Federal Reserve, [September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), retrieved November 24, 2026. |
| Return on new capital | O1–O4 `R = 22.95%`; O5 `R = r = 9.33%`. | **Benchmark/judgment.** O1–O4 retain a structural moat in a segment large enough to carry the company; O5 does not. The 22.95% benchmark is the January 2026 normalized ten-year ROIC for 309 U.S. system/application software companies. Source: Damodaran, [“Return on Capital by Sector,” Software (System & Application) row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), retrieved November 24, 2026. |
| Past Veeva ROIC | 89.61%. Inputs: normalized FY2026 operating income `$946.996m × (1−23%) = $729.187m` NOPAT; operating invested capital `$813.704m`. | **Derived, not used as terminal R.** Invested capital removes cash and investments above 5% of revenue and treats leases as operating. The result is distorted upward by expensed R&D, negative working capital, and a small book capital base, so the sector’s normalized 22.95% is more defensible for new investment. |
| Sensitivity convention | Discount rates are 8.33% and 10.33%; O5’s `R` moves with `r`, while moated outcomes retain the external 22.95% benchmark. The pre-fade test holds period-3 margin, capex, D&A, and NWC ratios through periods 4–10. | **Model convention.** Revenue paths and other reinvestment remain unchanged in the ratio sensitivity. With `L = 0`, the no-new-borrowing sensitivity equals base value. |

## 3. Required tables

### Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 36.0% | Adobe’s nine-month FY2026 GAAP operating margin was 35.45% (`$7.010bn / $19.776bn`), a **derived peer benchmark** from [Adobe Q3 FY2026 Form 10-Q, p. 4](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) | Structural regulated workflows, configured systems, common platform, domain know-how, plus an integrated clinical/data network becoming structural | 22.95% | Damodaran normalized ten-year system/application software ROIC |
| O2 | 32.0% | Cadence guided FY2026 GAAP margin of 31.75%–32.75%; [Cadence FY2025 results and FY2026 outlook](https://www.sec.gov/Archives/edgar/data/813672/000081367226000013/cdns02172026ex9901.htm) | Structural regulated-workflow, configured-system, common-platform, and domain-knowledge moats; no new network moat | 22.95% | Same software benchmark |
| O3 | 28.0% | Cadence FY2025 GAAP margin was 28.2%, same filing | R&D and Quality regulated workflows, captivity, and know-how remain structural and carry most period-10 NOPAT; Commercial moat fails | 22.95% | Same software benchmark |
| O4 | 34.0% | Between Cadence’s roughly 32% FY2026 guidance and Adobe’s 35.45% nine-month FY2026 margin | Existing life-sciences core moats remain structural; no terminal moat is credited specifically to Aspen | 22.95% | Same software benchmark |
| O5 | 15.0% | **Judgment**, materially below Veeva and profitable-software peers after broad commoditization | None | 9.33% | None; equals `r` |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $230.71 | $176.29 | $199.19 | $202.34 |
| O2 | $176.06 | $140.51 | $155.68 | $159.56 |
| O3 | $124.39 | $103.17 | $112.31 | $105.06 |
| O4 | $191.77 | $147.78 | $166.27 | $154.00 |
| O5 | $59.04 | $55.24 | $56.93 | $51.93 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Standard | 0.25 | $199.19 |
| O2 | Durable Specialist | 0.50 | $155.68 |
| O3 | Commercial Fracture | 0.15 | $112.31 |
| O4 | Horizontal Breakout | 0.05 | $166.27 |
| O5 | Suite Commoditized | 0.05 | $56.93 |
| **Probability-weighted finding** |  | **1.00** | **$155.64** |