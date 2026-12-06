Constants — `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield observed November 13, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` Damodaran implied U.S. ERP, trailing 12 months with adjusted payout, November 1, 2026 ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date November 15, 2026; diluted shares `328.498879m`; excess assets `$91.329m`; `L = $2,499.233m debt / $5,109.067m invested capital = 48.9176008%`; schedules are USD millions except ratios and per-share values.

# StandardAero Inc. — Model stage

The probability-weighted scenario value is **$16.77 per share**. Probabilities remain unchanged and sum to `1.000000000`.

Facts below are filing or company-source figures. Forecast assumptions are judgments. Every forecast and valuation figure is derived with full-precision decimal arithmetic in `03-model-dcf.ps1`; displayed schedules are rounded to one decimal.

## O1 — Platform flywheel

**Value: $20.52 per share; $17.20 with net borrowing set to zero.**

Engine Services and CRS compound rapidly through 2031 as LEAP, licensed variants and repair insourcing scale. Segment margins peak in period 5, then fade as competing capacity, improved LEAP durability and mature-platform decline erode the temporary excess economics.

### Income schedule

| P | End | Engine revenue | CRS revenue | Revenue | Normalized EBITDA | D&A | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 6,420.1 | 849.8 | 7,269.9 | 1,040.4 | 225.4 | 815.0 | 142.5 | 161.4 | 511.2 |
| 2 | 2028-11-15 | 7,030.0 | 943.3 | 7,973.3 | 1,171.0 | 243.2 | 927.8 | 146.2 | 187.6 | 594.0 |
| 3 | 2029-11-15 | 7,627.6 | 1,037.6 | 8,665.2 | 1,306.2 | 260.0 | 1,046.3 | 149.9 | 215.1 | 681.3 |
| 4 | 2030-11-15 | 8,199.6 | 1,131.0 | 9,330.7 | 1,439.6 | 275.3 | 1,164.3 | 162.0 | 240.6 | 761.8 |
| 5 | 2031-11-15 | 8,732.6 | 1,221.5 | 9,954.1 | 1,572.1 | 288.7 | 1,283.4 | 166.2 | 268.1 | 849.1 |
| 6 | 2032-11-15 | 9,212.9 | 1,307.0 | 10,519.9 | 1,595.1 | 294.6 | 1,300.6 | 170.2 | 271.3 | 859.1 |
| 7 | 2033-11-15 | 9,645.9 | 1,385.4 | 11,031.3 | 1,594.2 | 297.8 | 1,296.4 | 190.6 | 265.4 | 840.4 |
| 8 | 2034-11-15 | 10,031.8 | 1,454.7 | 11,486.4 | 1,567.3 | 304.4 | 1,262.9 | 211.0 | 252.4 | 799.4 |
| 9 | 2035-11-15 | 10,372.8 | 1,512.9 | 11,885.7 | 1,527.8 | 309.0 | 1,218.7 | 231.4 | 237.0 | 750.4 |
| 10 | 2036-11-15 | 10,684.0 | 1,565.8 | 12,249.8 | 1,472.7 | 306.2 | 1,166.5 | 251.8 | 219.5 | 695.2 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | NWC | Long operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 511.2 | 225.4 | 123.6 | 148.0 | 87.2 | 65.3 | 443.0 | 1,817.5 | 3,425.0 | 5,242.5 | 2,564.5 |
| 2 | 594.0 | 243.2 | 143.5 | 136.0 | 95.7 | 64.6 | 526.6 | 1,953.5 | 3,421.0 | 5,374.5 | 2,629.1 |
| 3 | 681.3 | 260.0 | 164.6 | 126.2 | 112.6 | 70.2 | 608.0 | 2,079.6 | 3,438.4 | 5,518.0 | 2,699.3 |
| 4 | 761.8 | 275.3 | 177.3 | 113.1 | 130.6 | 71.3 | 687.4 | 2,192.7 | 3,471.0 | 5,663.7 | 2,770.6 |
| 5 | 849.1 | 288.7 | 179.2 | 96.7 | 149.3 | 66.8 | 779.3 | 2,289.4 | 3,510.8 | 5,800.3 | 2,837.4 |
| 6 | 859.1 | 294.6 | 189.4 | 77.5 | 722.3 | 339.8 | 504.2 | 2,367.0 | 4,127.9 | 6,494.9 | 3,177.2 |
| 7 | 840.4 | 297.8 | 198.6 | 37.9 | 756.1 | 339.8 | 485.5 | 2,404.8 | 4,784.7 | 7,189.5 | 3,517.0 |
| 8 | 799.4 | 304.4 | 201.0 | 30.3 | 767.7 | 339.8 | 444.6 | 2,435.1 | 5,449.1 | 7,884.2 | 3,856.8 |
| 9 | 750.4 | 309.0 | 202.1 | 1.4 | 800.2 | 339.8 | 395.5 | 2,436.6 | 6,142.2 | 8,578.8 | 4,196.5 |
| 10 | 695.2 | 306.2 | 208.2 | 13.4 | 779.2 | 339.8 | 340.3 | 2,450.0 | 6,823.5 | 9,273.4 | 4,536.3 |

Period-1 bridge: `511.2 + 225.4 − 123.6 − 148.0 − 87.2 + 65.3 = 443.0`.

## O2 — Diversified conversion

**Value: $17.68 per share; $15.21 with net borrowing set to zero.**

Commercial, military, helicopter and business-aviation programs offset one another. LEAP grows without dominating the economics, CRS margins partially normalize, and working-capital intensity improves gradually.

### Income schedule

| P | End | Engine revenue | CRS revenue | Revenue | Normalized EBITDA | D&A | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 6,242.1 | 823.1 | 7,065.2 | 971.3 | 219.0 | 752.3 | 142.5 | 146.4 | 463.5 |
| 2 | 2028-11-15 | 6,679.0 | 888.9 | 7,567.9 | 1,059.9 | 230.8 | 829.0 | 146.1 | 163.9 | 519.0 |
| 3 | 2029-11-15 | 7,113.2 | 955.6 | 8,068.8 | 1,148.9 | 242.1 | 906.8 | 148.1 | 182.1 | 576.6 |
| 4 | 2030-11-15 | 7,540.0 | 1,022.5 | 8,562.4 | 1,238.2 | 252.6 | 985.6 | 158.2 | 198.6 | 628.8 |
| 5 | 2031-11-15 | 7,954.7 | 1,083.8 | 9,038.5 | 1,317.4 | 262.1 | 1,055.2 | 160.7 | 214.7 | 679.8 |
| 6 | 2032-11-15 | 8,352.4 | 1,143.4 | 9,495.8 | 1,325.7 | 270.6 | 1,055.1 | 163.3 | 214.0 | 677.7 |
| 7 | 2033-11-15 | 8,728.2 | 1,200.6 | 9,928.8 | 1,316.3 | 278.0 | 1,038.3 | 175.5 | 207.1 | 655.7 |
| 8 | 2034-11-15 | 9,077.4 | 1,254.6 | 10,332.0 | 1,297.0 | 284.1 | 1,012.9 | 187.7 | 198.1 | 627.2 |
| 9 | 2035-11-15 | 9,395.1 | 1,304.8 | 10,699.9 | 1,277.2 | 288.9 | 988.3 | 199.9 | 189.2 | 599.2 |
| 10 | 2036-11-15 | 9,676.9 | 1,347.9 | 11,024.8 | 1,247.7 | 286.6 | 961.0 | 212.1 | 179.8 | 569.2 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | NWC | Long operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 463.5 | 219.0 | 113.0 | 167.4 | 70.7 | 64.6 | 396.0 | 1,836.9 | 3,404.2 | 5,241.2 | 2,563.9 |
| 2 | 519.0 | 230.8 | 124.9 | 92.9 | 83.2 | 34.3 | 483.2 | 1,929.8 | 3,381.5 | 5,311.3 | 2,598.2 |
| 3 | 576.6 | 242.1 | 137.2 | 87.4 | 96.8 | 38.8 | 536.1 | 2,017.2 | 3,373.5 | 5,390.6 | 2,637.0 |
| 4 | 628.8 | 252.6 | 145.6 | 80.6 | 111.3 | 41.5 | 585.4 | 2,097.8 | 3,377.7 | 5,475.5 | 2,678.5 |
| 5 | 679.8 | 262.1 | 153.7 | 71.4 | 126.5 | 43.8 | 634.1 | 2,169.2 | 3,395.8 | 5,565.0 | 2,722.3 |
| 6 | 677.7 | 270.6 | 161.4 | 71.8 | 452.4 | 203.0 | 465.7 | 2,241.0 | 3,739.0 | 5,980.0 | 2,925.3 |
| 7 | 655.7 | 278.0 | 168.8 | 62.5 | 461.7 | 203.0 | 443.7 | 2,303.5 | 4,091.5 | 6,395.0 | 3,128.3 |
| 8 | 627.2 | 284.1 | 175.6 | 52.2 | 471.3 | 203.0 | 415.2 | 2,355.7 | 4,454.3 | 6,810.0 | 3,331.3 |
| 9 | 599.2 | 288.9 | 181.9 | 41.1 | 480.9 | 203.0 | 387.2 | 2,396.8 | 4,828.2 | 7,225.0 | 3,534.3 |
| 10 | 569.2 | 286.6 | 187.4 | 28.7 | 485.5 | 203.0 | 357.2 | 2,425.5 | 5,214.5 | 7,640.0 | 3,737.3 |

Period-1 bridge: `463.5 + 219.0 − 113.0 − 167.4 − 70.7 + 64.6 = 396.0`.

## O3 — Reinvestment treadmill

**Value: $16.10 per share; $13.42 with net borrowing set to zero.**

Revenue grows faster than in O2, but contract assets, licenses, repair capabilities and acquisition-like investment absorb more cash. NWC remains around 27%–28% of revenue and debt grows with the prescribed financing share.

### Income schedule

| P | End | Engine revenue | CRS revenue | Revenue | Normalized EBITDA | D&A | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 6,343.8 | 836.4 | 7,180.3 | 943.5 | 222.6 | 720.9 | 142.5 | 138.8 | 439.6 |
| 2 | 2028-11-15 | 6,883.0 | 911.7 | 7,794.8 | 1,041.1 | 240.1 | 801.1 | 153.0 | 155.5 | 492.5 |
| 3 | 2029-11-15 | 7,433.7 | 989.2 | 8,422.9 | 1,142.3 | 256.9 | 885.4 | 159.7 | 174.2 | 551.6 |
| 4 | 2030-11-15 | 7,954.0 | 1,063.4 | 9,017.4 | 1,231.4 | 270.5 | 960.9 | 175.6 | 188.5 | 596.8 |
| 5 | 2031-11-15 | 8,431.3 | 1,132.5 | 9,563.8 | 1,306.6 | 282.1 | 1,024.5 | 183.2 | 201.9 | 639.4 |
| 6 | 2032-11-15 | 8,895.0 | 1,198.2 | 10,093.2 | 1,314.8 | 292.7 | 1,022.1 | 190.7 | 199.5 | 631.9 |
| 7 | 2033-11-15 | 9,339.8 | 1,260.5 | 10,600.3 | 1,313.3 | 302.1 | 1,011.2 | 198.3 | 195.1 | 617.8 |
| 8 | 2034-11-15 | 9,760.0 | 1,319.8 | 11,079.8 | 1,302.2 | 310.2 | 991.9 | 206.2 | 188.6 | 597.1 |
| 9 | 2035-11-15 | 10,150.4 | 1,372.6 | 11,523.0 | 1,280.6 | 316.9 | 963.7 | 214.0 | 179.9 | 569.8 |
| 10 | 2036-11-15 | 10,475.3 | 1,419.2 | 11,894.5 | 1,253.1 | 321.2 | 932.0 | 221.8 | 170.4 | 539.7 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | NWC | Long operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 439.6 | 222.6 | 129.2 | 341.0 | 129.2 | 184.3 | 247.1 | 2,010.5 | 3,475.5 | 5,485.9 | 2,683.6 |
| 2 | 492.5 | 240.1 | 144.2 | 187.7 | 148.1 | 117.3 | 370.0 | 2,198.1 | 3,527.7 | 5,725.8 | 2,800.9 |
| 3 | 551.6 | 256.9 | 160.0 | 185.6 | 168.5 | 125.8 | 420.2 | 2,383.7 | 3,599.3 | 5,983.0 | 2,926.7 |
| 4 | 596.8 | 270.5 | 171.3 | 168.3 | 189.4 | 126.4 | 464.8 | 2,551.9 | 3,689.4 | 6,241.4 | 3,053.1 |
| 5 | 639.4 | 282.1 | 181.7 | 145.1 | 210.4 | 124.8 | 509.1 | 2,697.0 | 3,799.4 | 6,496.4 | 3,177.9 |
| 6 | 631.9 | 292.7 | 191.8 | 129.1 | 232.1 | 127.3 | 498.9 | 2,826.1 | 3,930.6 | 6,756.7 | 3,305.2 |
| 7 | 617.8 | 302.1 | 196.1 | 120.8 | 254.4 | 131.7 | 480.3 | 2,946.9 | 4,079.0 | 7,025.9 | 3,436.9 |
| 8 | 597.1 | 310.2 | 199.4 | 100.1 | 277.0 | 130.3 | 461.1 | 3,046.9 | 4,245.2 | 7,292.2 | 3,567.2 |
| 9 | 569.8 | 316.9 | 207.4 | 87.3 | 288.1 | 130.1 | 433.9 | 3,134.3 | 4,423.9 | 7,558.1 | 3,697.2 |
| 10 | 539.7 | 321.2 | 214.1 | 77.3 | 297.4 | 130.9 | 403.0 | 3,211.5 | 4,614.2 | 7,825.7 | 3,828.1 |

Period-1 bridge: `439.6 + 222.6 − 129.2 − 341.0 − 129.2 + 184.3 = 247.1`.

## O4 — OEM squeeze

**Value: $6.33 per share; $6.37 with net borrowing set to zero.**

OEM pricing, competing capacity, durability improvements and weaker authorizations reduce revenue and segment margins. NWC and fixed assets unwind, producing debt repayments under the fixed `L` rule. The zero-borrow value is slightly higher because it omits those modeled repayments and their later interest effects.

### Income schedule

| P | End | Engine revenue | CRS revenue | Revenue | Normalized EBITDA | D&A | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 5,784.3 | 742.8 | 6,527.1 | 700.9 | 208.9 | 492.0 | 142.5 | 83.9 | 265.7 |
| 2 | 2028-11-15 | 5,668.6 | 713.1 | 6,381.7 | 663.4 | 204.2 | 459.2 | 142.5 | 76.0 | 240.7 |
| 3 | 2029-11-15 | 5,611.9 | 698.9 | 6,310.8 | 635.1 | 201.9 | 433.1 | 138.9 | 70.6 | 223.6 |
| 4 | 2030-11-15 | 5,611.9 | 698.9 | 6,310.8 | 607.9 | 200.7 | 407.2 | 142.7 | 63.5 | 201.0 |
| 5 | 2031-11-15 | 5,668.0 | 705.9 | 6,373.9 | 597.8 | 200.8 | 397.0 | 139.9 | 61.7 | 195.4 |
| 6 | 2032-11-15 | 5,753.1 | 716.4 | 6,469.5 | 575.3 | 201.8 | 373.4 | 137.8 | 56.5 | 179.1 |
| 7 | 2033-11-15 | 5,868.1 | 730.8 | 6,598.9 | 554.7 | 204.6 | 350.1 | 135.9 | 51.4 | 162.8 |
| 8 | 2034-11-15 | 5,985.5 | 746.8 | 6,732.3 | 533.3 | 205.3 | 327.9 | 134.6 | 46.4 | 146.9 |
| 9 | 2035-11-15 | 6,105.2 | 763.3 | 6,868.5 | 518.2 | 206.1 | 312.1 | 133.4 | 42.9 | 135.9 |
| 10 | 2036-11-15 | 6,209.0 | 777.0 | 6,986.0 | 500.7 | 209.6 | 291.1 | 132.4 | 38.1 | 120.7 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | NWC | Long operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 265.7 | 208.9 | 84.9 | 92.8 | 32.6 | 0.7 | 264.9 | 1,762.3 | 3,348.2 | 5,110.5 | 2,499.9 |
| 2 | 240.7 | 204.2 | 83.0 | (39.3) | 31.9 | (62.9) | 306.4 | 1,723.1 | 3,258.8 | 4,981.9 | 2,437.0 |
| 3 | 223.6 | 201.9 | 82.0 | (31.8) | 31.6 | (58.8) | 285.0 | 1,691.3 | 3,170.5 | 4,861.8 | 2,378.3 |
| 4 | 201.0 | 200.7 | 85.2 | (18.9) | 37.9 | (47.2) | 250.3 | 1,672.4 | 3,092.9 | 4,765.2 | 2,331.0 |
| 5 | 195.4 | 200.8 | 89.2 | 4.0 | 38.2 | (33.9) | 230.9 | 1,676.3 | 3,019.6 | 4,695.9 | 2,297.1 |
| 6 | 179.1 | 201.8 | 90.6 | 5.7 | 38.8 | (32.6) | 213.2 | 1,682.1 | 2,947.1 | 4,629.2 | 2,264.5 |
| 7 | 162.8 | 204.6 | 95.7 | 20.4 | 46.2 | (20.7) | 184.4 | 1,702.5 | 2,884.4 | 4,586.9 | 2,243.8 |
| 8 | 146.9 | 205.3 | 101.0 | 14.2 | 47.1 | (21.0) | 168.9 | 1,716.7 | 2,827.2 | 4,543.9 | 2,222.8 |
| 9 | 135.9 | 206.1 | 103.0 | 14.1 | 54.9 | (16.6) | 153.2 | 1,730.9 | 2,779.1 | 4,510.0 | 2,206.2 |
| 10 | 120.7 | 209.6 | 104.8 | 15.6 | 55.9 | (16.3) | 137.6 | 1,746.5 | 2,730.2 | 4,476.7 | 2,189.9 |

Period-1 bridge: `265.7 + 208.9 − 84.9 − 92.8 − 32.6 + 0.7 = 264.9`.

## O5 — Debt restructuring

**Reported value: $0; zero-borrow value: $0. Unfloored equity value: $(75.5)m.**

This path ends at the October 2029 revolver refinancing window. Financing is unavailable, no new borrowing occurs, and common recovery is a **zero-recovery judgment**. Negative owner flows are funded at `r`, with no share issuance. A partial working-capital release is retained for creditors and operating wind-down rather than treated as a common distribution.

| P | End | Revenue | EBITDA | D&A | EBIT | Interest | Tax | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 6,168.0 | 431.8 | 203.5 | 228.2 | 142.5 | — | 85.8 | 49.3 | 220.0 | 30.0 | — | (10.0) | 2,499.2 |
| 2 | 2028-11-15 | 5,242.8 | 131.1 | 178.3 | (47.2) | 142.5 | — | (189.6) | 31.5 | — | 10.0 | — | (52.8) | 2,499.2 |
| 3 | 2029-11-15 | 4,456.4 | (89.1) | 156.0 | (245.1) | 142.5 | — | (387.6) | 17.8 | (100.0) | — | — | (149.4) | 2,499.2 |

Present value of pre-event owner cash is `$(166.8)m`; common recovery is zero; adding `$91.329m` of excess assets gives `$(75.5)m` unfloored equity. The common-equity floor therefore binds.

## Valuation and sensitivities

| ID | PV explicit cash | PV terminal/recovery | Excess assets | Equity value | Per share | Per share, no net borrowing | `r − 100bp` | `r + 100bp` | Period-5 ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3,348.5 | 3,299.5 | 91.3 | 6,739.4 | **20.52** | 17.20 | 23.73 | 18.10 | 22.62 |
| O2 | 2,996.7 | 2,718.3 | 91.3 | 5,806.4 | **17.68** | 15.21 | 20.36 | 15.65 | 19.39 |
| O3 | 2,615.1 | 2,583.2 | 91.3 | 5,289.6 | **16.10** | 13.42 | 18.66 | 14.17 | 18.38 |
| O4 | 1,458.2 | 531.4 | 91.3 | 2,080.9 | **6.33** | 6.37 | 6.91 | 5.87 | 8.35 |
| O5 | (166.8) | — | 91.3 | — | **0.00** | 0.00 | 0.00 | 0.00 | 0.00 |
| **Probability-weighted** | — | — | — | — | **16.77** | **14.29** | **19.33** | **14.83** | **18.70** |

The rate sensitivities alter only the discount rate and terminal denominator. The operating schedules do not change. “Period-5 ratios held” retains period-5 margins, capex, D&A, NWC and base reinvestment through period 10 while revenue growth still fades and terminal return discipline remains in force.

## Terminal economics

| ID | Terminal revenue | EBITDA margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | NOPAT | Owner cash | Ending invested capital | Reinvestment rate | `g / reinvestment` | Balance-sheet ROIC | `g` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 12,556.1 | 12.02% | 313.9 | 213.5 | 61.2 | 276.8 | 237.6 | 116.2 | 908.7 | 580.5 | 9,511.1 | 26.15% | 9.56% | 9.55% | 2.50% |
| O2 | 11,300.4 | 11.32% | 293.8 | 192.1 | 60.6 | 236.8 | 195.8 | 95.8 | 748.6 | 478.2 | 7,835.7 | 26.15% | 9.56% | 9.55% | 2.50% |
| O3 | 12,191.8 | 10.54% | 329.2 | 219.5 | 80.3 | 219.3 | 189.9 | 92.9 | 726.0 | 454.5 | 8,015.5 | 26.15% | 9.56% | 9.06% | 2.50% |
| O4 | 7,090.8 | 7.17% | 212.7 | 106.4 | 26.2 | 115.4 | 35.2 | 17.2 | 224.6 | 106.7 | 4,511.9 | 15.69% | 9.56% | 4.98% | 1.50% |

No outcome assumes a terminal return on new capital above `r`. Periods 6–10 therefore include enough license, capacity, repair-development or acquisition-like reinvestment to make terminal new-capital return no greater than 9.56%. O1 and O2 converge to approximately the hurdle; O3 and O4 carry lower balance-sheet returns.

The fade reflects:

- CFM’s HPT durability kit is intended to extend intervals and potentially double LEAP time on wing in severe environments. ([CFM International, “Continuous improvement,” HPT section](https://www.cfmaeroengines.com/leap/continuous-improvement), retrieved 2026-11-15 02:32 CST.)
- GE expects low CFM56 retirements and roughly 2,400 shop visits in 2026–2027, but its longer-range evidence still indicates eventual mature-platform decline. ([GE Aerospace, September 2026 investor update](https://www.geaerospace.com/news/investor-relations/ir-updates/rendering-open-fan-technology-installed-aircraft), CFM56 discussion, retrieved 2026-11-15 02:32 CST.)
- StandardAero identifies strong demand and LEAP/CRS investment but also continued M&A and repair-development requirements. ([StandardAero, November 2026 investor presentation](https://d1io3yog0oux5.cloudfront.net/_3bcc489a8b12291a3ba96f7f1ee554cf/standardaero/db/929/9643/pdf/SARO_-_Nov_2026_Investor_Presentation.pdf), pp. 10–11, retrieved 2026-11-15 02:30 CST.)

## Assumption register

### Outcome operating paths

All listed margins are segment Adjusted EBITDA margins before corporate cost, SBC and normalized recurring adjustments.

| ID | Engine growth | CRS growth | Engine margin, P1–P10 | CRS margin, P1–P10 | Corporate cost / D&A / capex / ending NWC, P1–P5–P10 (% revenue) | Base other reinvestment, P1–P5–P10 | Evidence and uncertainty |
|---|---|---|---|---|---|---|---|
| O1 | FY27 10.5%; P2–P10: 9.5, 8.5, 7.5, 6.5, 5.5, 4.7, 4.0, 3.4, 3.0% | FY27 12.0%; then 11, 10, 9, 8, 7, 6, 5, 4, 3.5% | 15.0, 15.3, 15.6, 15.9, 16.2, 15.7, 15.1, 14.4, 13.7, 13.0% | 27.5, 28.2, 29.0, 29.5, 30.0, 28.2, 26.5, 24.7, 23.0, 21.0% | 1.65–1.60–1.50 / 3.10–2.90–2.50 / 1.70–1.80–1.70 / 25.0–23.0–20.0% | 1.2–1.5–3.0% | Judgment supported by current LEAP profitability, demand, completed workscopes and CRS opportunity; uncertainty is unit economics, competing capacity and durability. |
| O2 | FY27 7.0%; then 7, 6.5, 6, 5.5, 5, 4.5, 4, 3.5, 3% | FY27 8.0%; then 8, 7.5, 7, 6, 5.5, 5, 4.5, 4, 3.3% | 14.5, 14.7, 14.9, 15.1, 15.2, 14.7, 14.1, 13.5, 13.0, 12.5% | 26.5, 27.0, 27.3, 27.5, 27.5, 26.0, 24.5, 23.0, 21.5, 20.0% | 1.65–1.60–1.60 / 3.10–2.90–2.60 / 1.60–1.70–1.70 / 26.0–24.0–22.0% | 1.0–1.4–2.5% | Judgment centered on current 7%–8% segment growth, end-market diversification and normal competitive fade. |
| O3 | FY27 9.0%; then 8.5, 8, 7, 6, 5.5, 5, 4.5, 4, 3.2% | FY27 10.0%; then 9, 8.5, 7.5, 6.5, 5.8, 5.2, 4.7, 4, 3.4% | 14.0, 14.2, 14.4, 14.5, 14.5, 14.0, 13.5, 13.0, 12.5, 12.0% | 25.5, 25.8, 26.0, 26.0, 26.0, 24.5, 23.0, 21.5, 20.0, 19.0% | 1.70–1.70–1.80 / 3.10–2.95–2.70 / 1.80–1.90–1.80 / 28.0–28.2–27.0% | 1.8–2.2–2.5% | Judgment anchored to current contract-asset growth, the $180.6m license payment and acquisition strategy. Timing and recurrence of future licenses remain undisclosed. |
| O4 | FY27 (2.0)%; then (2), (1), 0, 1, 1.5, 2, 2, 2, 1.7% | FY27 (4.0)%; then (4), (2), 0, 1, 1.5, 2, 2.2, 2.2, 1.8% | 12.0, 11.7, 11.4, 11.0, 10.8, 10.4, 10.0, 9.6, 9.3, 9.0% | 22.0, 21.5, 21.0, 20.5, 20.0, 19.0, 18.0, 17.0, 16.0, 15.0% | 1.90–1.94–2.00 / 3.20–3.15–3.00 / 1.30–1.40–1.50 / 27.0–26.3–25.0% | 0.5–0.6–0.8% | Judgment reflecting OEM/licensor bargaining power, added MRO capacity, mature-platform decline and execution weakness. |
| O5 | Revenue declines to 6,168, 5,242.8 and 4,456.4; no going-concern terminal | Same consolidated path | EBITDA margins 7.0%, 2.5%, and (2.0)% | Not separately modeled | D&A 3.3%, 3.4%, 3.5%; capex 0.8%, 0.6%, 0.4% | $30m, $10m, zero | Judgment tied to refinancing failure by October 2029. No common recovery is supported by the modeled debt shortfall. |

The primary current operating evidence is the September 2026 filing: Q3 Engine revenue was `$1,368.757m` at a 15.0% segment margin; CRS was `$188.692m` at 25.8%. Nine-month growth was 7.1% and 8.0%, respectively. ([SEC/StandardAero, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), Note 19 and MD&A “Segment Result,” pp. 27–33 and 38–39, retrieved 2026-11-15 02:18–02:35 CST.)

### Common model assumptions

| Assumption | Definition, units and period | Value and outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Normalized EBITDA costs | Costs excluded from segment Adjusted EBITDA but retained in owner earnings | SBC 0.30% and recurring integration/other expense 0.20% of revenue, all operating outcomes | TTM SBC/revenue was 0.297%; Q3 adjusted-EBITDA reconciliation included `$6.0m` SBC and `$4.1m` other adjustments. [Q3 10-Q, MD&A reconciliation, pp. 34–35](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm) | Future SBC and acquisition activity are not guided. |
| Tax | Cash/GAAP tax on positive pretax income | 24% O1–O4; zero benefit recognized in O5 | TTM effective rate was 24.194%; Q3 was 23.027%. Q3 filing MD&A, income taxes | Geography and deductibility can change. |
| Interest | Opening debt × annual rate | 5.7% P1–P3; 6.0% P4–terminal | Weighted rate was 5.7% for 9M26; revolver was SOFR +1.5%. [Q3 10-Q, Note 8, pp. 15–16](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm) | The 6.0% refinancing rate is a judgment; actual 2029/2031 markets are unknown. |
| Financing share | Debt divided by operating invested capital | 48.9176008%, O1–O4; zero new borrowing in O5 | Debt `$2,499.233m`; invested capital `$5,109.067m`. Revolver availability was `$465.8m`; term and revolver mature in 2031 and 2029. Q3 10-Q, Note 8 and Liquidity | Future lenders could provide a different share. Current evidence does not support an outcome-specific increase. |
| Net borrowing | `L × (capex − D&A + WC investment + other reinvestment)` | Applied each period and terminal year | Required financing policy | This is not management guidance. |
| Working capital | Operating current assets less operating current liabilities, including contract assets and customer funding | Opening `$1,669.515m`; outcome ratios above | Contract assets were `$1,335.587m`; contract liabilities `$375.485m`. [Q3 10-Q, Balance Sheet and Note 3, pp. 5 and 12](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm) | Billing milestones and cost-to-cost estimates make this the largest near-term cash uncertainty. |
| D&A | Revenue × scenario ratio | 2.5%–3.5% paths | TTM was 3.06%; estimated 2027 amortization alone was `$148.092m`. Q3 10-Q, Note 6, pp. 13–14 | Acquisitions and new licenses can raise amortization. |
| Capex | PP&E investment only | 1.3%–1.9% for going concerns | Historical ratio ranged 0.99%–1.97%; 2026 guide was `$100m–$110m`. [StandardAero Q3 presentation](https://d1io3yog0oux5.cloudfront.net/_3bcc489a8b12291a3ba96f7f1ee554cf/standardaero/db/952/9639/presentation/SARO_Q3_2026_Earnings_Presentation.pdf), outlook and appendix | Excludes licenses, which are other reinvestment. |
| Other reinvestment | Licenses, authorization rights, repair development and acquisition-like capacity required by each path | Base ratios in the outcome register; P6–P10 increased where necessary to support terminal capital | 9M26 intangible purchases were `$180.595m` and acquisitions `$33.142m`. [Q3 10-Q, Cash Flows, p. 9](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm) | Contract terms and future license cadence are undisclosed. |
| Shares | Constant diluted count | 328.498879m, every outcome | Latest cover count plus recent dilution, as derived in research | No buyback accretion; announced ASR is deliberately excluded. |
| Terminal growth | Nominal perpetual growth from P10 | 2.5% O1–O3; 1.5% O4 | Judgment below `r` and within roughly two points of P10 segment growth | No explicit company long-term growth guidance. |
| Terminal return | New-capital and balance-sheet return | New-capital return capped at `r`; balance return no higher than 9.55% | Historical point-end ROIC was approximately 9.23%, below `r` | Capital accounting and acquisition intangibles make historical ROIC approximate. |

Customer deposits and contract liabilities remain operating liabilities netted in NWC; they are not classified as debt. Acquisitions and dividends are not separate forecast lines. Necessary acquisitions, licenses and capacity appear in other reinvestment.

## Period 1 construction and comparison

Period 1 covers November 16, 2026 through November 15, 2027. It equals 46/92 of the guided fourth quarter plus 319/365 of FY2027:

- Q4 midpoint revenue: Engine `5,820 − 4,220.985 = 1,599.015`; CRS `765 − 563.014 = 201.986`.
- Example O1 Engine revenue: `0.5 × 1,599.015 + (319/365) × 5,820 × 1.105 = 6,420.113`.
- Example O1 CRS revenue: `0.5 × 201.986 + (319/365) × 765 × 1.12 = 849.813`.

Company guidance is FY2026, not a forecast for this rolling period. “Adjusted-equivalent” margin adds back only the model’s 0.50% recurring-cost deduction so it can be compared with company Adjusted EBITDA.

| Outcome | Line | Model P1 | Company guidance | Latest-quarter annualized run rate | Management target or signed-contract evidence |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 7,269.9 | 6,585 midpoint | 6,229.8 | No quantified FY27 total; strong backlog/new wins and LEAP leadership objective |
| O1 | EBITDA margin | 14.31% normalized; 14.81% adjusted-equivalent | 13.86% adjusted | 14.44% adjusted | New license contribution estimated by management at about `$25m` in 2027 |
| O1 | Capex | 123.6 | 105 midpoint | 122.8 | Winnipeg expansion complete; continued LEAP and repair development |
| O1 | D&A | 225.4 | No guidance | 214.8 | No P1 target |
| O1 | Tax rate | 24.0% | 21.5% adjusted midpoint | 23.03% GAAP | No P1 target |
| O2 | Revenue | 7,065.2 | 6,585 | 6,229.8 | Same unquantified demand visibility |
| O2 | EBITDA margin | 13.75%; 14.25% adjusted-equivalent | 13.86% | 14.44% | License contribution included without assuming flywheel economics |
| O2 | Capex | 113.0 | 105 | 122.8 | No P1 target |
| O2 | D&A | 219.0 | No guidance | 214.8 | No P1 target |
| O2 | Tax rate | 24.0% | 21.5% | 23.03% | No P1 target |
| O3 | Revenue | 7,180.3 | 6,585 | 6,229.8 | Growth remains strong, but contracts and licenses consume cash |
| O3 | EBITDA margin | 13.14%; 13.64% adjusted-equivalent | 13.86% | 14.44% | No quantified P1 target |
| O3 | Capex | 129.2 | 105 | 122.8 | Higher capacity/repair investment is part of this outcome |
| O3 | D&A | 222.6 | No guidance | 214.8 | No P1 target |
| O3 | Tax rate | 24.0% | 21.5% | 23.03% | No P1 target |
| O4 | Revenue | 6,527.1 | 6,585 | 6,229.8 | Contract wins do not prevent OEM/licensor erosion |
| O4 | EBITDA margin | 10.74%; 11.24% adjusted-equivalent | 13.86% | 14.44% | No downside target |
| O4 | Capex | 84.9 | 105 | 122.8 | Retrenchment and lower growth |
| O4 | D&A | 208.9 | No guidance | 214.8 | No P1 target |
| O4 | Tax rate | 24.0% | 21.5% | 23.03% | No P1 target |
| O5 | Revenue | 6,168.0 | 6,585 | 6,229.8 | Refinancing-distress mechanism overrides existing demand evidence |
| O5 | EBITDA margin | 7.00% | 13.86% | 14.44% | No distress target |
| O5 | Capex | 49.3 | 105 | 122.8 | Liquidity preservation |
| O5 | D&A | 203.5 | No guidance | 214.8 | No P1 target |
| O5 | Tax rate | 0% benefit recognized | 21.5% | 23.03% | Loss benefit realization is uncertain |

Guidance and run-rate facts come from StandardAero’s [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000019/saro-ex99_1.htm), “Full Year 2026 Guidance,” segment tables and cash-flow reconciliation, retrieved 2026-11-15 02:18–02:35 CST.

### Required deviation explanations

- O1–O3 revenue is 7.3%–10.4% above the FY2026 guidance midpoint and 13.4%–16.7% above the Q3 annualized run rate because period 1 contains almost eleven months of FY2027, not FY2026. The outcome growth rates are supported by present demand, LEAP/CFM56 ramp evidence and current segment growth, but remain judgments.
- O5 revenue is 6.3% below guidance because it assumes the operating impairment that precipitates refinancing failure.
- O4 and O5 margins are more than 10% below the latest-quarter rate because OEM pressure and distress are their defining mechanisms.
- O1 and O3 capex is more than 10% above guidance midpoint because their growth mechanisms require capacity and repair-development spending. O4 and O5 capex is more than 10% below the run rate because both paths retrench.
- The 24% modeled tax rate is more than 10% above the 21.5% adjusted-guidance midpoint, but is close to the 23.03% Q3 GAAP and 24.194% TTM rates. Adjusted tax guidance is therefore not substituted for the owner-earnings rate.

## Treatment of post-balance-sheet cash

The latest balance sheet is September 30, 2026, while valuation is November 15. Cash receipts and expenditures from October 1 through November 15 are already past and are not counted as future period-1 cash flows. Because no complete November 15 balance sheet exists, opening NWC, debt and excess cash remain at September 30 amounts.

The approximately `$10m` Q4 repurchase disclosed in the November presentation is reflected indirectly in the October 30 cover-page share count, but its exact settlement timing and associated cash roll-forward were not disclosed. No separate cash adjustment is made; this is a small known mismatch between the latest balance sheet and valuation-date share evidence.

## Source register

- **S1 — Rate fact:** U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13, 2026 row, 10-year column: 5.15%. Retrieved 2026-11-15 02:17 CST.
- **S2 — Rate fact:** Aswath Damodaran, [Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Implied ERP on November 1, 2026,” trailing 12 month with adjusted payout: 4.41%. Retrieved 2026-11-15 02:17 CST.
- **S3 — Filing facts:** SEC/StandardAero, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), Balance Sheet p. 5; Cash Flows p. 9; Notes 3, 6, 8 and 19; MD&A Segment Results and Liquidity pp. 38–41. Retrieved 2026-11-15 02:18–02:35 CST.
- **S4 — Guidance facts:** SEC/StandardAero, [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000019/saro-ex99_1.htm), “Full Year 2026 Guidance,” segment tables, non-GAAP reconciliation and cash-flow reconciliation. Retrieved 2026-11-15 02:18–02:35 CST.
- **S5 — Historical facts:** SEC/StandardAero, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm), MD&A pp. 53–68; financial statements pp. 75–79; segment, debt and intangible notes. Retrieved 2026-11-15 02:20–02:35 CST.
- **S6 — Management topics:** StandardAero, [November 2026 investor presentation](https://d1io3yog0oux5.cloudfront.net/_3bcc489a8b12291a3ba96f7f1ee554cf/standardaero/db/929/9643/pdf/SARO_-_Nov_2026_Investor_Presentation.pdf), strategic priorities pp. 10–11 and adjusted-EBITDA reconciliation pp. 13–14. Retrieved 2026-11-15 02:30 CST.
- **S7 — Industry evidence:** CFM International, [“Continuous improvement”](https://www.cfmaeroengines.com/leap/continuous-improvement), HPT and reverse-bleed-system sections. Retrieved 2026-11-15 02:32 CST.
- **S8 — Industry evidence:** GE Aerospace, [September 2026 investor update](https://www.geaerospace.com/news/investor-relations/ir-updates/rendering-open-fan-technology-installed-aircraft), CFM56 retirement and shop-visit discussion. Retrieved 2026-11-15 02:32 CST.
- **S9 — Management call:** StandardAero, [Q3 2026 official IR archive](https://ir.standardaero.com/), earnings webcast prepared remarks and analyst Q&A on licenses, 2027 demand visibility, LEAP, CRS and working capital. Retrieved 2026-11-15 02:30–02:35 CST.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — First full DCF with owner earnings retaining SBC and recurring adjustments | O1 | 28% → 28% | Not previously valued → **$20.52** |
| M2 — First full DCF with diversified segment and capital roll-forward | O2 | 40% → 40% | Not previously valued → **$17.68** |
| M3 — First full DCF including contract-asset, license and capacity reinvestment | O3 | 21% → 21% | Not previously valued → **$16.10** |
| M4 — First full DCF with operating impairment separated from default | O4 | 9% → 9% | Not previously valued → **$6.33** |
| M5 — Refinancing mechanism valued through pre-event funding and zero common recovery | O5 | 2% → 2% | Not previously valued → **$0.00** |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 28% | **$20.52** |
| O2 | Diversified conversion | 40% | **$17.68** |
| O3 | Reinvestment treadmill | 21% | **$16.10** |
| O4 | OEM squeeze | 9% | **$6.33** |
| O5 | Debt restructuring | 2% | **$0.00** |
| **Total** | **Probability-weighted scenario value** | **100%** | **$16.77** |