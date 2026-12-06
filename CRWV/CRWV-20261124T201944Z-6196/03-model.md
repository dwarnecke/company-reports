**Constants —** `r = 9.33% = 4.92%` nominal 10-year Treasury par yield on November 23, 2026 ([U.S. Treasury, daily curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` implied U.S. ERP on November 1, 2026, trailing 12 months with adjusted payout ([Damodaran](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)); valuation date November 24, 2026; diluted shares `614.125724m`; excess assets `$2,684m`; `L = 97.2556%`; terminal `g = 3.50%`; units are USD millions except per-share amounts and rates. Sources retrieved November 24, 2026.

`[S]` means sourced, `[D]` derived, and `[J]` judgment. Displayed schedules are rounded, but [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261124T201944Z-6196/workings/03-model-dcf.ps1>) retains decimal precision. Its control calculation discounts $100 for one period at 10% to $90.909090909091. Discount factors are built by repeated division.

All revenue is CoreWeave’s single reportable segment. “Cash opex” excludes D&A and SBC; both are shown separately. Operating income is after SBC, and SBC is never added back to owner cash flow. Other nonoperating income and preferred distributions are zero. Net income shown is normalized net income to common using modeled cash taxes.

## Outcome A — Durable Platform

Period 1 combines 37/92 of implied Q4 2026 revenue with 328/365 of a `$26,000m` FY2027 revenue assumption. The result exceeds the guided year-end ARR because this outcome assumes timely capacity delivery, renewals and software/workflow captivity.

### Income schedule

| P | Period end | Revenue | Growth | Cash opex | D&A | SBC | EBIT margin | EBIT | Interest | Pretax | Cash tax | Net income to common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 25,309.3 | — | 9,870.6 | 11,389.2 | 1,012.4 | 12.0% | 3,037.1 | 3,326.5 | (289.4) | 0.0 | (289.4) |
| 2 | 2028-11-24 | 32,902.1 | 30.0% | 13,325.3 | 13,160.8 | 1,151.6 | 16.0% | 5,264.3 | 3,924.9 | 1,339.5 | 63.5 | 1,276.0 |
| 3 | 2029-11-24 | 40,140.5 | 22.0% | 17,260.4 | 14,049.2 | 1,204.2 | 19.0% | 7,626.7 | 4,709.7 | 2,917.0 | 268.4 | 2,648.6 |
| 4 | 2030-11-24 | 46,563.0 | 16.0% | 21,069.8 | 14,434.5 | 1,280.5 | 21.0% | 9,778.2 | 5,427.8 | 4,350.4 | 882.4 | 3,468.0 |
| 5 | 2031-11-24 | 52,150.6 | 12.0% | 24,771.5 | 14,602.2 | 1,303.8 | 22.0% | 11,473.1 | 6,185.9 | 5,287.3 | 1,374.7 | 3,912.6 |
| 6 | 2032-11-24 | 56,844.1 | 9.0% | 28,280.0 | 14,211.0 | 1,279.0 | 23.0% | 13,074.2 | 6,831.3 | 6,242.9 | 1,623.1 | 4,619.7 |
| 7 | 2033-11-24 | 60,823.2 | 7.0% | 32,236.3 | 13,381.1 | 1,216.5 | 23.0% | 13,989.3 | 7,358.1 | 6,631.3 | 1,724.1 | 4,907.1 |
| 8 | 2034-11-24 | 64,472.6 | 6.0% | 35,459.9 | 12,894.5 | 1,289.5 | 23.0% | 14,828.7 | 7,827.7 | 7,001.0 | 1,820.3 | 5,180.8 |
| 9 | 2035-11-24 | 67,696.3 | 5.0% | 38,586.9 | 12,862.3 | 1,353.9 | 22.0% | 14,893.2 | 8,161.6 | 6,731.5 | 1,750.2 | 4,981.3 |
| 10 | 2036-11-24 | 70,742.6 | 4.5% | 41,030.7 | 12,733.7 | 1,414.9 | 22.0% | 15,563.4 | 8,378.9 | 7,184.5 | 1,868.0 | 5,316.5 |

### Owner cash-flow schedule

| P | Capex | WC investment/(release) | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24,043.8 | (4,878.4) | 1,012.4 | 8,547.4 | (530.6) | 0.9147 | (485.3) |
| 2 | 24,676.6 | (1,138.9) | 1,151.6 | 11,212.0 | 959.6 | 0.8366 | 802.8 |
| 3 | 24,084.3 | (690.9) | 1,204.2 | 10,258.9 | 2,359.2 | 0.7652 | 1,805.3 |
| 4 | 23,281.5 | 1,123.9 | 1,164.1 | 10,829.4 | 3,162.4 | 0.6999 | 2,213.4 |
| 5 | 21,903.3 | 1,136.1 | 1,043.0 | 9,220.1 | 3,652.4 | 0.6402 | 2,338.2 |
| 6 | 19,895.5 | 1,058.7 | 994.8 | 7,525.5 | 4,407.4 | 0.5855 | 2,580.7 |
| 7 | 18,247.0 | 1,119.8 | 912.3 | 6,708.7 | 4,717.8 | 0.5356 | 2,526.8 |
| 8 | 16,762.9 | 231.1 | 805.9 | 4,770.8 | 5,046.1 | 0.4899 | 2,472.0 |
| 9 | 15,570.1 | (193.4) | 677.0 | 3,103.8 | 4,893.8 | 0.4481 | 2,192.7 |
| 10 | 14,148.5 | (84.6) | 707.4 | 1,981.7 | 5,260.6 | 0.4098 | 2,156.0 |

### Condensed operating balance sheet

Operating liabilities, including customer deposits and operating leases, are netted against the related operating assets. The owner-capital line is the balancing financing claim; the balance check is zero in every period.

| P | Net working capital | Net PPE | Other operating capital | Net operating assets | Financing debt | Owner operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (20,247.4) | 69,432.6 | 8,466.4 | 57,651.6 | 56,069.4 | 1,582.2 |
| 2 | (21,386.4) | 80,948.4 | 9,617.9 | 69,180.0 | 67,281.4 | 1,898.6 |
| 3 | (22,077.3) | 90,983.5 | 10,822.2 | 79,728.4 | 77,540.3 | 2,188.1 |
| 4 | (20,953.4) | 99,830.5 | 11,986.2 | 90,863.4 | 88,369.7 | 2,493.7 |
| 5 | (19,817.2) | 107,131.6 | 13,029.2 | 100,343.6 | 97,589.8 | 2,753.8 |
| 6 | (18,758.6) | 112,816.0 | 14,024.0 | 108,081.4 | 105,115.2 | 2,966.2 |
| 7 | (17,638.7) | 117,681.8 | 14,936.4 | 114,979.5 | 111,824.0 | 3,155.5 |
| 8 | (17,407.6) | 121,550.2 | 15,742.3 | 119,884.9 | 116,594.7 | 3,290.1 |
| 9 | (17,601.0) | 124,258.1 | 16,419.2 | 123,076.3 | 119,698.6 | 3,377.7 |
| 10 | (17,685.6) | 125,672.9 | 17,126.7 | 125,113.9 | 121,680.3 | 3,433.6 |

### Terminal value and result

| Item | Amount |
|---|---:|
| Period-11 revenue | 73,218.6 |
| Period-11 EBIT / NOPAT | 16,108.1 / 12,081.1 |
| Period-11 interest / net income | 8,517.6 / 5,692.9 |
| `R` / NOPAT reinvested | 15.00% / 23.33% |
| Period-11 net investment / net borrowing | 2,818.9 / 2,741.6 |
| Period-11 owner cash flow | 5,615.5 |
| Terminal value / present value | 96,320.6 / 39,475.3 |
| PV of periods 1–10 | 18,602.5 |
| Excess assets | 2,684.0 |
| Equity value | 60,761.8 |
| Unfloored / floored value per share | **$98.94 / $98.94** |

The terminal value assumes the research-stage scale, know-how and software-workflow moats become structural. The result is highly dependent on contract-backed funding remaining available: debt reaches `$121,680m` by period 10 even though net capex fades sharply.

## Outcome B — Contracted Operator

Period 1 combines the same FY2026 stub with 328/365 of a `$22,000m` FY2027 assumption. Revenue grows modestly beyond the guided exit ARR, but customers ultimately capture the scarcity rent and no moat survives past period 10.

### Income schedule

| P | Period end | Revenue | Growth | Cash opex | D&A | SBC | EBIT margin | EBIT | Interest | Pretax | Cash tax | Net income to common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 21,714.8 | — | 9,120.2 | 9,988.8 | 868.6 | 8.0% | 1,737.2 | 3,754.2 | (2,017.1) | 0.0 | (2,017.1) |
| 2 | 2028-11-24 | 26,057.7 | 20.0% | 11,856.3 | 10,683.7 | 912.0 | 10.0% | 2,605.8 | 4,117.6 | (1,511.8) | 0.0 | (1,511.8) |
| 3 | 2029-11-24 | 30,227.0 | 16.0% | 14,811.2 | 10,881.7 | 906.8 | 12.0% | 3,627.2 | 4,483.9 | (856.7) | 0.0 | (856.7) |
| 4 | 2030-11-24 | 33,854.2 | 12.0% | 17,265.6 | 11,171.9 | 1,015.6 | 13.0% | 4,401.0 | 4,814.3 | (413.2) | 0.0 | (413.2) |
| 5 | 2031-11-24 | 36,901.1 | 9.0% | 19,649.8 | 11,070.3 | 1,014.8 | 14.0% | 5,166.2 | 5,101.9 | 64.3 | 2.7 | 61.6 |
| 6 | 2032-11-24 | 39,484.2 | 7.0% | 21,913.7 | 11,055.6 | 987.1 | 14.0% | 5,527.8 | 5,381.5 | 146.3 | 6.1 | 140.1 |
| 7 | 2033-11-24 | 41,853.2 | 6.0% | 24,065.6 | 10,881.8 | 1,046.3 | 14.0% | 5,859.4 | 5,619.3 | 240.2 | 10.1 | 230.1 |
| 8 | 2034-11-24 | 43,945.9 | 5.0% | 26,147.8 | 10,547.0 | 1,098.6 | 14.0% | 6,152.4 | 5,820.0 | 332.5 | 14.0 | 318.5 |
| 9 | 2035-11-24 | 45,923.4 | 4.5% | 27,783.7 | 10,562.4 | 1,148.1 | 14.0% | 6,429.3 | 5,973.5 | 455.8 | 19.1 | 436.6 |
| 10 | 2036-11-24 | 47,760.4 | 4.0% | 29,372.6 | 10,507.3 | 1,194.0 | 14.0% | 6,686.5 | 6,104.9 | 581.5 | 24.4 | 557.1 |

### Owner cash-flow schedule

| P | Capex | WC investment/(release) | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15,200.3 | (917.1) | 434.3 | 4,599.0 | (2,146.8) | 0.9147 | (1,963.6) |
| 2 | 14,331.8 | 651.4 | 469.0 | 4,637.7 | (1,642.7) | 0.8366 | (1,374.3) |
| 3 | 13,602.1 | 1,125.7 | 453.4 | 4,181.5 | (974.7) | 0.7652 | (745.8) |
| 4 | 12,864.6 | 1,644.3 | 406.3 | 3,640.6 | (516.0) | 0.6999 | (361.1) |
| 5 | 12,546.4 | 1,794.3 | 369.0 | 3,539.4 | (38.3) | 0.6402 | (24.5) |
| 6 | 12,240.1 | 1,594.1 | 315.9 | 3,009.6 | 55.2 | 0.5855 | 32.3 |
| 7 | 12,137.4 | 1,105.6 | 251.1 | 2,540.6 | 158.4 | 0.5356 | 84.8 |
| 8 | 11,865.4 | 460.4 | 219.7 | 1,943.6 | 263.6 | 0.4899 | 129.2 |
| 9 | 11,480.9 | 562.5 | 229.6 | 1,663.6 | 389.7 | 0.4481 | 174.6 |
| 10 | 11,462.5 | 183.7 | 238.8 | 1,339.9 | 519.3 | 0.4098 | 212.8 |

### Condensed operating balance sheet

| P | Net working capital | Net PPE | Other operating capital | Net operating assets | Financing debt | Owner operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (16,286.1) | 61,989.5 | 7,888.3 | 53,591.8 | 52,121.0 | 1,470.8 |
| 2 | (15,634.6) | 65,637.6 | 8,357.3 | 58,360.3 | 56,758.7 | 1,601.6 |
| 3 | (14,508.9) | 68,358.1 | 8,810.7 | 62,659.9 | 60,940.2 | 1,719.6 |
| 4 | (12,864.6) | 70,050.8 | 9,217.0 | 66,403.2 | 64,580.8 | 1,822.4 |
| 5 | (11,070.3) | 71,526.8 | 9,586.0 | 70,042.5 | 68,120.2 | 1,922.3 |
| 6 | (9,476.2) | 72,711.3 | 9,901.9 | 73,137.0 | 71,129.8 | 2,007.2 |
| 7 | (8,370.6) | 73,966.9 | 10,153.0 | 75,749.3 | 73,670.4 | 2,078.9 |
| 8 | (7,910.3) | 75,285.3 | 10,372.7 | 77,747.8 | 75,614.1 | 2,133.7 |
| 9 | (7,347.7) | 76,203.8 | 10,602.3 | 79,458.4 | 77,277.7 | 2,180.7 |
| 10 | (7,164.1) | 77,159.0 | 10,841.1 | 80,836.1 | 78,617.6 | 2,218.5 |

### Terminal value and result

| Item | Amount |
|---|---:|
| Period-11 revenue | 49,432.0 |
| Period-11 EBIT / NOPAT | 6,920.5 / 5,190.4 |
| Period-11 interest / net income | 6,210.8 / 532.3 |
| `R` / NOPAT reinvested | 9.33% / 37.51% |
| Period-11 net investment / net borrowing | 1,947.1 / 1,893.6 |
| Period-11 owner cash flow | 478.8 |
| Terminal value / present value | 8,213.2 / 3,366.0 |
| PV of periods 1–10 | (3,835.6) |
| Excess assets | 2,684.0 |
| Equity value | 2,214.4 |
| Unfloored / floored value per share | **$3.61 / $3.61** |

This business remains a going concern, but almost all operating value belongs to lenders. Its continuing NOL pools are `$7,642m` federal and `$3,883m` state at period 10. The small equity value disappears if new borrowing is unavailable or deployment ratios fail to fade.

## Outcome C — Capacity Reset

Period 1 uses a `$17,000m` FY2027 assumption, below guided exit ARR, because delivery and renewal economics break before management can resize the fixed-cost base. Capex drops far below recent deployment rates, and declining net PPE produces debt repayment after period 1.

### Income schedule

| P | Period end | Revenue | Growth | Cash opex | D&A | SBC | EBIT margin | EBIT | Interest | Pretax | Cash tax | Net income to common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 17,221.6 | — | 8,610.8 | 8,610.8 | 861.1 | (5.0%) | (861.1) | 5,227.4 | (6,088.5) | 0.0 | (6,088.5) |
| 2 | 2028-11-24 | 18,082.7 | 5.0% | 9,312.6 | 8,318.0 | 813.7 | (2.0%) | (361.7) | 5,406.9 | (5,768.6) | 0.0 | (5,768.6) |
| 3 | 2029-11-24 | 18,082.7 | 0.0% | 9,403.0 | 7,594.7 | 723.3 | 2.0% | 361.7 | 5,337.4 | (4,975.7) | 0.0 | (4,975.7) |
| 4 | 2030-11-24 | 17,178.6 | (5.0%) | 9,276.4 | 6,527.9 | 687.1 | 4.0% | 687.1 | 5,171.0 | (4,483.9) | 0.0 | (4,483.9) |
| 5 | 2031-11-24 | 17,178.6 | 0.0% | 9,705.9 | 6,012.5 | 601.2 | 5.0% | 858.9 | 5,003.4 | (4,144.4) | 0.0 | (4,144.4) |
| 6 | 2032-11-24 | 17,693.9 | 3.0% | 10,439.4 | 5,662.1 | 530.8 | 6.0% | 1,061.6 | 4,770.0 | (3,708.3) | 0.0 | (3,708.3) |
| 7 | 2033-11-24 | 18,401.7 | 4.0% | 11,225.0 | 5,520.5 | 552.1 | 6.0% | 1,104.1 | 4,488.0 | (3,383.9) | 0.0 | (3,383.9) |
| 8 | 2034-11-24 | 19,137.8 | 4.0% | 12,056.8 | 5,358.6 | 574.1 | 6.0% | 1,148.3 | 4,197.6 | (3,049.4) | 0.0 | (3,049.4) |
| 9 | 2035-11-24 | 19,807.6 | 3.5% | 12,676.8 | 5,348.0 | 594.2 | 6.0% | 1,188.5 | 3,917.7 | (2,729.2) | 0.0 | (2,729.2) |
| 10 | 2036-11-24 | 20,401.8 | 3.0% | 13,261.2 | 5,304.5 | 612.1 | 6.0% | 1,224.1 | 3,670.1 | (2,446.0) | 0.0 | (2,446.0) |

### Owner cash-flow schedule

| P | Capex | WC investment | Other reinvestment | Net borrowing/(repayment) | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,027.6 | 4,174.9 | 86.1 | 1,631.8 | (6,134.5) | 0.9147 | (5,611.0) |
| 2 | 4,520.7 | 3,056.8 | 90.4 | (632.3) | (5,750.7) | 0.8366 | (4,811.1) |
| 3 | 3,254.9 | 2,712.4 | 72.3 | (1,512.4) | (4,933.0) | 0.7652 | (3,774.8) |
| 4 | 2,061.4 | 2,848.0 | 51.5 | (1,523.9) | (4,440.9) | 0.6999 | (3,108.2) |
| 5 | 2,061.4 | 1,717.9 | 51.5 | (2,121.8) | (4,084.6) | 0.6402 | (2,614.9) |
| 6 | 2,123.3 | 858.9 | 44.2 | (2,563.3) | (3,636.0) | 0.5855 | (2,129.1) |
| 7 | 2,392.2 | 368.0 | 46.0 | (2,639.8) | (3,309.4) | 0.5356 | (1,772.5) |
| 8 | 2,679.3 | 14.7 | 47.8 | (2,544.9) | (2,977.6) | 0.4899 | (1,458.6) |
| 9 | 2,971.1 | 13.4 | 49.5 | (2,250.5) | (2,665.7) | 0.4481 | (1,194.4) |
| 10 | 3,060.3 | 11.9 | 51.0 | (2,121.4) | (2,386.2) | 0.4098 | (977.9) |

### Condensed operating balance sheet

| P | Net working capital | Net PPE | Other operating capital | Net operating assets | Financing debt | Owner operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (11,194.1) | 54,194.8 | 7,540.1 | 50,540.8 | 49,153.8 | 1,387.0 |
| 2 | (8,137.2) | 50,397.4 | 7,630.5 | 49,890.7 | 48,521.5 | 1,369.2 |
| 3 | (5,424.8) | 46,057.5 | 7,702.9 | 48,335.6 | 47,009.1 | 1,326.5 |
| 4 | (2,576.8) | 41,591.1 | 7,754.4 | 46,768.7 | 45,485.2 | 1,283.5 |
| 5 | (858.9) | 37,640.0 | 7,805.9 | 44,587.0 | 43,363.4 | 1,223.7 |
| 6 | 0.0 | 34,101.3 | 7,850.2 | 41,951.4 | 40,800.1 | 1,151.3 |
| 7 | 368.0 | 30,973.0 | 7,896.2 | 39,237.2 | 38,160.3 | 1,076.8 |
| 8 | 382.8 | 28,293.7 | 7,944.0 | 36,620.4 | 35,615.4 | 1,005.0 |
| 9 | 396.2 | 25,916.8 | 7,993.5 | 34,306.4 | 33,364.9 | 941.5 |
| 10 | 408.0 | 23,672.6 | 8,044.5 | 32,125.1 | 31,243.5 | 881.6 |

### Terminal value and result

| Item | Amount |
|---|---:|
| Period-11 revenue | 21,115.9 |
| Period-11 EBIT / NOPAT | 1,267.0 / 950.2 |
| Period-11 interest / net income | 3,436.8 / (1,627.4) |
| `R` / NOPAT reinvested | 9.33% / 37.51% |
| Period-11 net investment / net borrowing | 356.5 / 346.7 |
| Period-11 owner cash flow | (1,637.2) |
| Terminal value / present value | (28,081.6) / (11,508.8) |
| PV of periods 1–10 | (27,452.5) |
| Excess assets | 2,684.0 |
| Unfloored equity value | (36,277.3) |
| Unfloored / floored value per share | **$(59.07) / $0.00** |

The operating company survives and delevers, but its 6% terminal operating margin cannot cover refinancing costs on the remaining debt. Owners would have to contribute capital throughout the forecast while the share count remains fixed under the stage rule. Federal and state NOL pools grow to `$45,078m` and `$41,683m`, respectively.

## Outcome D — Creditor Restructuring

This is a recovery valuation, not a going-concern DCF.

| Latest balance-sheet claim | Carrying amount | Recovery treatment |
|---|---:|---|
| Unrestricted cash and securities | 4,184 | Subject to operating needs and creditor control; not added separately |
| Restricted cash | 2,282 | Collateral/operating restrictions prevent treatment as common-shareholder cash |
| Accounts receivable | 4,280 | Project and customer-contract lenders have collateral claims |
| Net PPE | 56,778 | Hardware and incomplete-site value is technology-, customer- and timing-dependent |
| Operating-lease ROU assets | 18,922 | Cannot be valued independently of corresponding lease obligations |
| Other assets | 5,315 | Includes prepaid, goodwill, intangibles and other assets |
| Total assets | 91,481 | Book value, not liquidation value |
| Carrying debt plus finance leases | 47,522 | Financing claim senior to common |
| Operating-lease liabilities | 18,697 | Operating claim, subject to restructuring |
| Other liabilities | 21,237 | Includes AP, accruals, deferred revenue and other obligations |
| Book equity | 4,025 | Thin residual before asset haircuts and restructuring cost |
| Common recovery | **0** | **Judgment: secured collateral, leases, execution costs and modest asset impairment exhaust the residual** |

The zero value is unchanged by discount-rate or operating-ratio sensitivities. It does not assert that the platform stops operating; it assumes any surviving enterprise belongs to creditors or a buyer.

## Material assumptions

| Assumption | Value | Outcomes | Classification and evidence |
|---|---:|---|---|
| Period-1 construction | 37/92 of implied Q4 2026 plus 328/365 of FY2027 | A–C | `[D]` FY2026 guidance midpoint is `$13,150m`; nine-month revenue is `$8,314m`, leaving `$4,836m` implied Q4 revenue. `[J]` FY2027 revenue is `$26,000m / $22,000m / $17,000m` for A/B/C. Management’s exit ARR is `$20–21bn`, backlog `$132.5bn`, and FY2026 revenue guidance `$13.0–13.3bn`. [S3–S4] |
| Revenue path | A: P2 30% fading to 4.5%; B: 20% to 4.0%; C: 5%, 0%, −5%, then recovery to 3.0% | A–C | `[J]` Converts the weigh-stage contract-renewal causes into middle-case paths. P10 growth lies within one percentage point of `g`. No analyst estimate or stock-price input is used. |
| Operating margin | A: 12% to 22%; B: 8% to 14%; C: −5% to 6% | A–C | `[J]` Q3 2026 GAAP margin was 5.65% `[D: 207/3,661]`. Management illustrates stabilized contribution margin in the mid-20s, but contribution margin precedes corporate costs. Google Cloud’s Q3 2026 segment margin was 36.21%, DigitalOcean’s FY2025 margin 17.42%, and Equinix’s 20.05%. [S4–S8] |
| SBC | A: 4.0% to 2.0%; B: 4.0% to 2.5%; C: 5.0% to 3.0% of revenue | A–C | `[J]` TTM SBC was `$635m`, 6.4% of revenue. The model allows scale but retains SBC as an operating expense and never adds it back. [S3] |
| D&A | A: 45% to 18%; B: 46% to 22%; C: 50% to 26% of revenue | A–C | `[J]` TTM D&A was `$5,250m`, approximately 53% of revenue. Ratios decline as revenue catches up to the 2025–2026 buildout; C remains burdened by prior investment. [S3] |
| Cash capex | A: 95% to 20%; B: 70% to 24%; C: 35% to 15% of revenue | A–C | `[J]` TTM cash capex was `$27,618m`; management’s FY2026 capex guidance is `$37–39bn`, although its guidance definition includes additions and finance leases rather than matching the cash-flow measure exactly. The sharp reduction from the Q3 run rate assumes current build-ahead capacity enters service; C explicitly cancels discretionary expansion. [S3–S4] |
| Other reinvestment | A: 4.0% to 1.0%; B: 2.0% to 0.5%; C: 0.5% to 0.25% of revenue | A–C | `[J]` Covers acquisitions and strategic/JV investments. Capitalized internal software remains within capex because no separate amount is disclosed, preventing double counting. TTM cash acquisitions were `$52m` and strategic/JV cash investments `$1,098m`. [S3] |
| Working capital | Opening `$(15,369)m`; P10 NWC/revenue −25%, −15%, +2% for A/B/C | A–C | Opening value `[D]` equals AR plus prepaid assets less AP, accruals, deferred revenue and other current operating liabilities. Customer deposits are operating funding and therefore netted here, not treated as borrowing. Management expected about `$9bn` of customer prepayments/deposits after Q3, but that forecast is not treated as valuation-date cash. [S3–S4] |
| Financing debt | Opening `$47,522m` | A–C | `[D]` `$46,873m` carrying debt plus `$649m` finance leases. Operating leases remain operating because data-center rent is integral to service delivery; finance leases and convertible principal are financing claims. [S3] |
| Refinancing rate | A 7.0%; B 7.9%; C 11.0% | A–C | `[J]` Interest is charged on opening annual debt. Existing maturities are refinanced. Instrument-level effective rates and balances produce a current weighted 7.9029% `[D]`; disclosed instruments range from roughly 2% converts to 15% secured debt. A assumes stronger contract-backed terms, B the current blend, and C stressed but still available finance. [S3, S5] |
| Debt share `L` | 97.2556% | A–C | `[D]` Debt `$47,522m ÷` operating invested capital `$48,863m`. Invested capital equals debt plus `$4,025m` book equity less `$2,684m` excess assets. Each period borrows `L × net investment`; negative net investment causes proportional debt repayment. |
| Owner capital | Negative owner cash flow funded at `r`; shares fixed | A–C | Required modeling convention. Owner contributions or distributions make book owner capital roll by `net investment − net borrowing`; no new shares are issued. This is stricter than the weigh-stage possibility that C could issue dilutive equity. |
| Tax | 21% federal, 5% state judgment; 80% federal NOL-use ceiling; terminal 25% | A–C | The federal statutory rate is 21%; CoreWeave disclosed `$4.3bn` federal and `$905m` state NOLs at FY2025. `[J]` A 5% state rate is used after state NOLs. The IRS generally limits post-2017 NOL deductions to 80% of taxable income. The model conservatively omits estimated 2026 additions to the opening NOL pool and does not assume tax credits; Section 382 could further restrict use. [S6, S11] |
| Diluted shares | `614.125724m` | A–D | `[D/J]` October 30 basic shares were `556.125724m`; the model adds all 23m options, 31m RSUs/RSAs and 4m warrants. It retains `$10.788bn` convertible principal in debt and excludes the related 100m potential conversion shares, avoiding double counting. Using the full option count without treasury-stock proceeds is conservative. Settlement elections, capped calls and date mismatch remain limitations. [S3] |
| Excess assets | `$2,684m` | A–C | `[D/J]` `$4,122m` cash plus `$62m` securities less a `$1,500m` minimum operating reserve. Restricted cash of `$2,282m` remains in operating capital. No post-September 30 actual cash balance was disclosed, so forecast prepayments are captured in working capital. The company says its cash is held for working-capital purposes; consequently, the `$1,500m` reserve and excess classification are material judgments. [S3] |
| Opening operating balance sheet | NWC `$(15,369)m`; net PPE `$56,778m`; other operating capital `$7,454m` | A–C | `[D]` Other operating capital reconciles restricted cash, minimum cash, net operating-lease assets/liabilities, intangibles, goodwill, other assets and operating liabilities. Net operating assets equal debt plus book equity less excess assets. |
| Terminal growth `g` | 3.50% | A–C | `[J]` Below CBO’s latest extended-baseline average nominal GDP growth of about 3.8% and consistent with mature nominal economic growth. It is not an assumption that CoreWeave retains above-economy growth forever. [S10] |
| Return on new capital `R` | A 15.00%; B/C 9.33% | A–C | A’s structural moat permits `R > r`; 15% is approximately Damodaran’s 14.92% normalized nonfinancial-company ROIC benchmark and well below the 37.44% Computer Services benchmark. B and C have no post-period-10 moat, so `R = r`. [S9] |
| Historical ROIC | −0.2106% | A–C | `[D]` TTM NOPAT `$(76)m ÷` average operating invested capital `$36,082m`. Negative current ROIC contrasts with both `r` and A’s terminal `R`; the forecast therefore depends on assets still in ramp reaching mature utilization. |
| Period-11 reinvestment | A 23.33%; B/C 37.51% of NOPAT | A–C | `[D] g/R`. Period-11 owner cash flow equals net income minus net investment plus `L × net investment`. |
| Restructuring recovery | Zero | D | `[J]` Book equity is only `$4,025m` against technology-sensitive PPE, lease assets, secured debt, restricted cash and substantial operating claims. No sufficiently reliable collateral appraisal supports a positive common recovery. [S3] |

### Source record

- **S1 — U.S. Department of the Treasury**, [“Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), table header “10 Yr” and November 23, 2026 row showing 4.92%. Retrieved November 24, 2026.

- **S2 — Aswath Damodaran, NYU Stern**, [Damodaran Online home page](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026,” trailing 12 months with adjusted payout, 4.41%. Retrieved November 24, 2026.

- **S3 — U.S. Securities and Exchange Commission / CoreWeave, Inc.**, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), filed November 12, 2026: cover for October 30 share counts; balance sheets pp. 5–6; cash flows pp. 9–10; leases Note 8 pp. 25–27; debt Note 10 pp. 30–35; equity awards and EPS Notes 12–13 pp. 40–43; MD&A and liquidity pp. 46–52. Retrieved November 24, 2026.

- **S4 — CoreWeave, Inc.**, [“CoreWeave Reports Strong Third Quarter 2026 Results”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/), November 10, 2026: financial highlights, backlog, operating highlights and “Business Outlook.” Retrieved November 24, 2026.

- **S5 — U.S. Securities and Exchange Commission / CoreWeave, Inc.**, [September 2026 convertible-note investor presentation](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm), slides 11, 27 and 29 covering asset-level finance, weighted debt cost and illustrative contribution-margin stabilization. Management illustrations are not audited cohort results. Retrieved November 24, 2026.

- **S6 — U.S. Securities and Exchange Commission / CoreWeave, Inc.**, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Risk Factors p. 49 for federal and state NOL carryforwards and Section 382 limitations; Note 12, “Income Taxes,” pp. 125–128 for the 21% federal rate, valuation allowance and cash taxes. Retrieved November 24, 2026.

- **S7 — U.S. Securities and Exchange Commission / Alphabet Inc.**, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), Note 15, segment table p. 42: Q3 Google Cloud revenue `$30,709m` and operating income `$11,121m`. Retrieved November 24, 2026.

- **S8 — U.S. Securities and Exchange Commission**, DigitalOcean Holdings, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1582961/000158296126000019/docn-20251231.htm), Part II, Item 7, “Results of Operations”: revenue `$901.427m`, operating income `$156.989m`; Equinix, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1101239/000110123926000032/eqix-20251231.htm), Part II, Item 8, consolidated statements of operations: revenue `$9,217m`, operating income `$1,848m`. Retrieved November 24, 2026.

- **S9 — Aswath Damodaran, NYU Stern**, [“Return on Capital by Sector (US)”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), January 2026 data, rows “Computer Services” and “Total Market (without financials),” normalized ROIC columns. Retrieved November 24, 2026.

- **S10 — Congressional Budget Office**, [“Projections of Deficits and Debt Under Alternative Scenarios for Interest Rates and the Budget”](https://www.cbo.gov/publication/62758), extended-baseline description reporting average annual nominal GDP growth of 3.8%; September 2026. Retrieved November 24, 2026.

- **S11 — Internal Revenue Service**, [2025 Instructions for Form 1120](https://www.irs.gov/instructions/i1120), “Net Operating Loss Deduction,” including the post-2017 80% taxable-income limitation and Section 382 warning. Retrieved November 24, 2026.

The rate sensitivities below are floored at zero. A retains its fixed 15% `R`; B and C set `R` equal to the sensitivity discount rate. “Without new borrowing” prohibits positive borrowing but retains repayment generated by negative net investment. The pre-fade test freezes operating margin, capex/revenue, D&A/revenue and NWC/revenue at period 3 from period 4 onward.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` (`r` without a moat) | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| A | 22.0% | CoreWeave illustrative stabilized contribution margin in mid-20s; Google Cloud Q3 2026 operating margin 36.21% is an upper-bound platform comparison | Structural scale/operating know-how plus demonstrated software-workflow captivity | 15.00% | Damodaran normalized ROIC: 14.92% for nonfinancial market and 37.44% for Computer Services |
| B | 14.0% | DigitalOcean FY2025 17.42%; Equinix FY2025 20.05%; discount reflects narrower product and heavier financing burden | None | 9.33% | None—set to `r` |
| C | 6.0% | CoreWeave Q3 2026 GAAP operating margin 5.65%; terminal level is a labeled survival-case judgment | None | 9.33% | None—set to `r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $121.59 | $83.01 | $47.70 | $39.26 |
| B | $5.24 | $2.49 | $0.00 | $0.00 |
| C | $0.00 | $0.00 | $0.00 | $0.00 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Platform | 0.25 | $98.94 |
| B | Contracted Operator | 0.40 | $3.61 |
| C | Capacity Reset | 0.25 | $0.00 |
| D | Creditor Restructuring | 0.10 | $0.00 |
| **Probability-weighted** | **Model-stage fair value** | **1.00** | **$26.18** |