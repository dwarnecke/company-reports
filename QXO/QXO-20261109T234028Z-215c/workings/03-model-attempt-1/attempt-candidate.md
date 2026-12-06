Constants — \(r=0.0488\) Treasury nominal 10-year par yield ([U.S. Treasury, 2026-11-09 row, “10 Yr” column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) \(+0.0420\) Damodaran implied U.S. ERP, trailing 12-month adjusted payout ([Damodaran, 2026-10-01, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)) \(=0.0908\); valuation date 2026-11-09; diluted shares 1,707.991565 million; excess assets $449.6 million; \(L=\$8,959.8/\$27,625.7=0.3243284333\); schedules are USD millions except percentages and per-share dollars, with cash at each period end.

# QXO forward DCF

The probability-weighted scenario value is **$8.39 per diluted share**. No outcome ID or probability changed.

A model-stage contradiction is retained rather than used to alter the distribution: O5 produces a ten-year revenue-weighted owner-cash margin of 3.99% after borrowing, versus Weigh’s 0%–3% description. The reproduced bridge includes declining acquisition amortization, ordinary tuck-in acquisition spending, SBC as an expense with no addback, and the policy’s prescribed borrowing share. O5 remains the residual outcome at 32%.

O1 and O2 both floor at $0, but for different mechanisms. O1 extinguishes old common in a capital reset. O2 avoids a distress event but its sustained 6%–8.5% EBITDA margin cannot support the opening debt and reinvestment burden; its unfloored value is negative.

## Period 1

Period 1 is November 10, 2026 through November 9, 2027. Revenue is built from the remaining 52 days of Q4 2026, Q1–Q3 2027, and the first 40 days of Q4 2027. A 25% quarterly seasonal weight gives 14.1304%, 75%, and 10.8696% of the modeled twelve-month total, respectively.

| Outcome | Remaining Q4 2026 | Q1–Q3 2027 | First 40 days Q4 2027 | P1 revenue |
|---|---:|---:|---:|---:|
| O1 | 2,550.6 | 13,537.8 | 1,962.0 | 18,050.4 |
| O2 | 2,669.7 | 14,170.1 | 2,053.6 | 18,893.4 |
| O3 | 2,744.3 | 14,566.2 | 2,111.0 | 19,421.5 |
| O4 | 2,842.0 | 15,084.6 | 2,186.2 | 20,112.8 |
| O5 | 2,749.8 | 14,595.2 | 2,115.2 | 19,460.3 |

QXO supplied no FY2026, FY2027, or rolling-twelve-month financial guidance as of the valuation date. Its November 9 release was preliminary and said full Q3 results would follow November 12. The latest quarter annualizes to $19,580 million of revenue, $2,228 million adjusted EBITDA and $1,484 million D&A. The preliminary release did not provide capex. [QXO, “Third Quarter 2026 Preliminary Financial Information,” summary and non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1236275/000162828026071846/qxoq3-26preliminaryresults.htm).

| Metric | O1 | O2 | O3 | O4 | O5 | Guidance | Latest-quarter annualized run rate | P1 management target or contract |
|---|---:|---:|---:|---:|---:|---|---|---|
| Revenue | 18,050.4 | 18,893.4 | 19,421.5 | 20,112.8 | 19,460.3 | None | 19,580.0 | No P1 financial target |
| Adjusted EBITDA margin | 7.0% | 10.0% | 11.5% | 11.8% | 11.4% | None | 11.4% | No P1 margin target |
| Capex | 180.5 | 226.7 | 291.3 | 362.0 | 272.4 | None | Not disclosed | No signed P1 amount |
| D&A | 1,371.8 | 1,435.9 | 1,476.0 | 1,528.6 | 1,479.0 | None | 1,484.0 | No P1 target |
| Tax expense/(benefit) | 0 | 0 | 0 | 0 | 0 | None | $(108) annualized benefit | No P1 target |

Management’s observable P1 target is operational: completion of the integrated digital platform for Beacon in Q1 2027 and the rest of the business in Q3 2027. Its financial targets—mid/high-single-digit growth, more than 200 basis points of margin improvement, $300 million TopBuild synergies and approximately $4 billion current-perimeter EBITDA—are multi-year targets, not P1 guidance. [QXO Investor Q&A, questions 38–41](https://www.sec.gov/Archives/edgar/data/1236275/000110465926058189/tm2612209d6_ex99-1.htm).

O1’s 7% and O2’s 10% P1 margins are more than 10% below the Q3 run rate. O1 assumes rapid volume loss and a P3 capital event; O2 assumes integration-related service and operating-leverage erosion. Census reported September starts down 7.4% year over year, Builders FirstSource reported a 3.9% organic decline and 290-basis-point EBITDA-margin contraction, and IBP reported job volume down 1.9% and adjusted EBITDA margin falling from 18.0% to 15.9%. [Census, September 2026 New Residential Construction, lines 60–65](https://www.census.gov/construction/nrc/current/index.html), [Builders FirstSource Q3 2026, operating highlights](https://www.sec.gov/Archives/edgar/data/1316835/000119312526436795/bldr-ex99_1.htm), [IBP Q3 2026, results overview](https://www.sec.gov/Archives/edgar/data/1580905/000162828026070582/ibp-q32026earningsrelease.htm).

The model recognizes no tax benefit on P1 losses, unlike Q3’s preliminary benefit, because QXO’s 10-Q says future rates depend on the realization and valuation-allowance assessment of deferred tax assets. [QXO Q2 2026 10-Q, Income Taxes](https://www.sec.gov/Archives/edgar/data/1236275/000162828026056919/qxo-20260630.htm).

Cash generated or spent between the latest full balance-sheet information and November 9 is not separately counted as a future receipt. The opening balance sheet is the post-TopBuild transaction-adjusted pro forma; subsequent undisclosed cash flows are assumed absorbed in the $500 million operating-cash balance and opening debt. This is a limitation because no September 30 balance sheet was available.

## Partition tests

The ordered rule remains:

1. O1 upon a bankruptcy, receivership, distressed exchange, missed payment, uncured covenant, going-concern emergency financing or forced asset sale.
2. Otherwise O2 after two consecutive periods from P2 with cumulative organic underperformance of at least five percentage points and EBITDA margin below 9%, or two periods of disclosed integration failure with pre-borrowing owner cash at or below zero.
3. Otherwise O3 once post-valuation acquisitions add at least $5 billion revenue, $500 million EBITDA, or a single transaction meets the 20% size test.
4. Otherwise O4 if current-perimeter EBITDA reaches $3.5 billion by P4; pre-borrow owner cash is at least 5% in P4 and four of P5–P10; and organic growth beats the benchmark in at least two of P2–P4 and three of P5–P10.
5. O5 is the residual.

“Δ peer” below is cumulative modeled organic growth minus the benchmark. “Counts” gives early outgrowth/late outgrowth/late owner-cash passes.

# O1 — Capital Reset

Revenue contracts through P3; adjusted EBITDA margin falls from 7% to 1%. A capital event occurs at P3 and old common receives no recovery. The $449.6 million excess asset is included, but negative pre-event owner funding more than consumes it.

### Operations and income

| P | End | Roofing | Distribution | Installation | Revenue | Adj. EBITDA | Margin | SBC | Integration | D&A | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 7,719.6 | 7,053.1 | 3,277.6 | 18,050.4 | 1,263.5 | 7.0% | 252.7 | 361.0 | 1,371.8 | (722.0) | 652.3 | 0 | (1,374.3) |
| 2 | 2028-11-09 | 7,017.2 | 6,347.8 | 2,913.1 | 16,278.1 | 651.1 | 4.0% | 195.3 | 325.6 | 1,123.2 | (993.0) | 765.3 | 0 | (1,758.2) |
| 3 | 2029-11-09 | 6,236.8 | 5,586.1 | 2,500.9 | 14,323.8 | 143.2 | 1.0% | 143.2 | 286.5 | 873.8 | (1,160.2) | 962.9 | 0 | (2,123.2) |

### Owner-cash bridge and operating balance sheet

Owner cash = NI common + D&A − capex − working-capital investment − other reinvestment + net borrowing.

| P | NI common | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | NWC | Net PPE | Other invested assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1,374.3) | 1,371.8 | 180.5 | (216.6) | 0 | (456.6) | (423.0) | 2,436.8 | 1,029.4 | 22,251.5 | 26,217.8 | 8,503.2 | 17,714.6 |
| 2 | (1,758.2) | 1,123.2 | 130.2 | (483.4) | 0 | (478.8) | (760.7) | 1,953.4 | 899.2 | 21,388.8 | 24,741.4 | 8,024.3 | 16,717.0 |
| 3 | (2,123.2) | 873.8 | 85.9 | (521.0) | 0 | (424.5) | (1,238.8) | 1,432.4 | 770.3 | 20,729.9 | 23,432.6 | 7,599.9 | 15,832.7 |

Periods 4–10 are not applicable to old common after the P3 event.

### Partition tests

| P | Distress | Δ peer, cumulative | EBITDA margin | Erosion pass | Cum. acquired revenue | Acquisition pass | Current-perimeter EBITDA | Pre-borrow OCF | Outgrowth | Counts | Platform pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|
| 1 | 0 | (3.8) pp | 7.0% | 0 | 0 | 0 | 1,264 | 0.2% | 0 | 0/0/0 | 0 |
| 2 | 0 | (12.6) pp | 4.0% | 0 | 0 | 0 | 651 | (1.7)% | 0 | 0/0/0 | 0 |
| 3 | 1 | (26.6) pp | 1.0% | 1 | 0 | 0 | 143 | (5.7)% | 0 | 0/0/0 | 0 |

O1 also satisfies O2’s economic test in P3, but the ordered distress test assigns it to O1.

### Valuation

| Explicit PV | Recovery/terminal PV | Excess assets | Unfloored equity | Unfloored/share | Reported/share | Net-borrowing-zero/share |
|---:|---:|---:|---:|---:|---:|---:|
| (1,981.61) | 0 | 449.60 | (1,532.01) | $(0.90) | **$0.00** | $0.00 |

The common-recovery judgment is zero: funded debt and senior preferred claims precede common, while most pro forma assets are goodwill and finite-lived intangibles.

# O2 — Integration Erosion

Revenue bottoms near $17.6 billion and only reaches $19.7 billion by P10. Margin falls to 6%. The two-period erosion test resolves at P4. No O1 event is assumed.

### Operations and income

| P | End | Roofing | Distribution | Installation | Revenue | Adj. EBITDA | Margin | SBC | Integration | D&A | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 8,095.2 | 7,358.1 | 3,440.2 | 18,893.4 | 1,889.3 | 10.0% | 302.3 | 340.1 | 1,435.9 | (188.9) | 652.3 | 0 | (841.2) |
| 2 | 2028-11-09 | 7,767.3 | 6,988.1 | 3,266.1 | 18,021.6 | 1,531.8 | 8.5% | 252.3 | 288.3 | 1,243.5 | (252.3) | 625.4 | 0 | (877.7) |
| 3 | 2029-11-09 | 7,609.6 | 6,797.5 | 3,166.9 | 17,574.0 | 1,318.0 | 7.5% | 210.9 | 246.0 | 1,072.0 | (210.9) | 599.0 | 0 | (809.9) |
| 4 | 2030-11-09 | 7,608.9 | 6,796.8 | 3,150.5 | 17,556.2 | 1,299.2 | 7.4% | 175.6 | 210.7 | 930.5 | (17.6) | 577.2 | 0 | (594.7) |
| 5 | 2031-11-09 | 7,700.2 | 6,878.4 | 3,188.4 | 17,766.9 | 1,261.4 | 7.1% | 159.9 | 177.7 | 799.5 | 124.4 | 540.1 | 0 | (415.7) |
| 6 | 2032-11-09 | 7,831.3 | 6,995.5 | 3,242.7 | 18,069.5 | 1,228.7 | 6.8% | 144.6 | 162.6 | 668.6 | 253.0 | 525.9 | 0 | (272.9) |
| 7 | 2033-11-09 | 7,988.3 | 7,135.8 | 3,307.7 | 18,431.8 | 1,216.5 | 6.6% | 129.0 | 147.5 | 553.0 | 387.1 | 515.4 | 0 | (128.4) |
| 8 | 2034-11-09 | 8,164.6 | 7,293.3 | 3,380.7 | 18,838.6 | 1,205.7 | 6.4% | 113.0 | 131.9 | 452.1 | 508.6 | 508.3 | 0.1 | 0.2 |
| 9 | 2035-11-09 | 8,344.9 | 7,454.3 | 3,455.3 | 19,254.4 | 1,193.8 | 6.2% | 115.5 | 115.5 | 365.8 | 596.9 | 504.1 | 23.2 | 69.6 |
| 10 | 2036-11-09 | 8,529.0 | 7,618.8 | 3,531.6 | 19,679.4 | 1,180.8 | 6.0% | 118.1 | 98.4 | 314.9 | 649.4 | 502.5 | 36.7 | 110.2 |

### Owner-cash bridge and operating balance sheet

| P | NI common | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | NWC | Net PPE | Other invested assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (841.2) | 1,435.9 | 226.7 | 180.6 | 0 | (333.6) | (146.2) | 2,834.0 | 1,061.3 | 22,201.8 | 26,597.1 | 8,626.2 | 17,970.9 |
| 2 | (877.7) | 1,243.5 | 198.2 | (76.7) | 0 | (363.9) | (119.6) | 2,757.3 | 971.2 | 21,246.6 | 25,475.2 | 8,262.3 | 17,212.8 |
| 3 | (809.9) | 1,072.0 | 175.7 | (33.3) | 0 | (301.5) | (181.8) | 2,724.0 | 883.4 | 20,438.2 | 24,545.6 | 7,960.8 | 16,584.7 |
| 4 | (594.7) | 930.5 | 175.6 | (2.8) | 0 | (245.7) | (82.8) | 2,721.2 | 795.6 | 19,771.1 | 23,787.9 | 7,715.1 | 16,072.8 |
| 5 | (415.7) | 799.5 | 177.7 | (2.9) | 0 | (202.6) | 6.4 | 2,718.3 | 706.7 | 19,238.1 | 23,163.2 | 7,512.5 | 15,650.7 |
| 6 | (272.9) | 668.6 | 198.8 | 10.2 | 0 | (149.1) | 37.7 | 2,728.5 | 652.5 | 18,822.5 | 22,703.5 | 7,363.4 | 15,340.1 |
| 7 | (128.4) | 553.0 | 221.2 | 17.8 | 0 | (101.8) | 83.7 | 2,746.3 | 615.7 | 18,527.6 | 22,389.6 | 7,261.6 | 15,128.0 |
| 8 | 0.2 | 452.1 | 244.9 | 22.9 | 0 | (59.8) | 124.8 | 2,769.3 | 596.8 | 18,339.2 | 22,205.3 | 7,201.8 | 15,003.5 |
| 9 | 69.6 | 365.8 | 269.6 | 22.6 | 0 | (23.9) | 119.3 | 2,791.9 | 596.8 | 18,242.9 | 22,131.7 | 7,177.9 | 14,953.7 |
| 10 | 110.2 | 314.9 | 275.5 | 61.6 | 0 | 7.2 | 95.2 | 2,853.5 | 596.8 | 18,203.6 | 22,153.9 | 7,185.1 | 14,968.8 |

### Partition tests

| P | Δ peer, cumulative | EBITDA margin | Erosion pass | Cum. acquired revenue | Acquisition pass | Current-perimeter EBITDA | Pre-borrow OCF | Outgrowth | Counts | Platform pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|
| 1 | 0.5 pp | 10.0% | 0 | 0 | 0 | 1,889 | 1.0% | 1 | 0/0/0 | 0 |
| 2 | (3.1) pp | 8.5% | 0 | 0 | 0 | 1,532 | 1.4% | 0 | 0/0/0 | 0 |
| 3 | (7.6) pp | 7.5% | 0 | 0 | 0 | 1,318 | 0.7% | 0 | 0/0/0 | 0 |
| 4 | (10.7) pp | 7.4% | 1 | 0 | 0 | 1,299 | 0.9% | 0 | 0/0/0 | 0 |
| 5 | (12.5) pp | 7.1% | 1 | 0 | 0 | 1,261 | 1.2% | 0 | 0/0/0 | 0 |
| 6 | (13.8) pp | 6.8% | 1 | 0 | 0 | 1,229 | 1.0% | 0 | 0/0/0 | 0 |
| 7 | (14.3) pp | 6.6% | 1 | 0 | 0 | 1,216 | 1.0% | 0 | 0/0/0 | 0 |
| 8 | (14.6) pp | 6.4% | 1 | 0 | 0 | 1,206 | 1.0% | 0 | 0/0/0 | 0 |
| 9 | (14.4) pp | 6.2% | 1 | 0 | 0 | 1,194 | 0.7% | 1 | 0/1/0 | 0 |
| 10 | (14.2) pp | 6.0% | 1 | 0 | 0 | 1,181 | 0.4% | 1 | 0/2/0 | 0 |

### Valuation

O2’s terminal owner cash is $(107.4) million. The resulting terminal value is $(1,416.6) million and its discounted terminal value is $(594.0) million.

| Explicit PV | Terminal PV | Excess assets | Unfloored equity | Unfloored/share | Reported/share | Net-borrowing-zero/share |
|---:|---:|---:|---:|---:|---:|---:|
| (204.30) | (594.03) | 449.60 | (348.73) | $(0.20) | **$0.00** | $0.00 |

# O3 — Acquisition Expansion

The current perimeter improves, but the outcome is decided by $11.0 billion of cumulative acquired revenue, crossing the $5 billion test in P5. Acquisition cash investment equals acquired revenue in the representative path.

### Operations and income

| P | End | Roofing | Distribution | Installation | Revenue | Adj. EBITDA | Margin | SBC | Integration | D&A | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 8,304.5 | 7,549.5 | 3,567.5 | 19,421.5 | 2,233.5 | 11.5% | 310.7 | 349.6 | 1,476.0 | 97.1 | 652.3 | 0 | (555.2) |
| 2 | 2028-11-09 | 8,805.3 | 8,289.4 | 3,857.1 | 20,951.8 | 2,514.2 | 12.0% | 293.3 | 293.3 | 1,508.5 | 419.0 | 625.6 | 0 | (206.5) |
| 3 | 2029-11-09 | 9,541.1 | 9,559.3 | 4,372.5 | 23,473.0 | 3,004.5 | 12.8% | 281.7 | 281.7 | 1,619.6 | 821.6 | 624.7 | 49.2 | 147.6 |
| 4 | 2030-11-09 | 10,396.1 | 11,003.8 | 4,953.9 | 26,353.8 | 3,557.8 | 13.5% | 263.5 | 263.5 | 1,713.0 | 1,317.7 | 642.8 | 168.7 | 506.2 |
| 5 | 2031-11-09 | 11,258.5 | 12,407.1 | 5,524.7 | 29,190.3 | 4,086.6 | 14.0% | 262.7 | 262.7 | 1,751.4 | 1,809.8 | 640.1 | 292.4 | 877.3 |
| 6 | 2032-11-09 | 12,109.3 | 13,741.7 | 6,073.1 | 31,924.1 | 4,565.1 | 14.3% | 255.4 | 255.4 | 1,787.7 | 2,266.6 | 654.8 | 402.9 | 1,208.8 |
| 7 | 2033-11-09 | 12,923.3 | 14,984.9 | 6,577.0 | 34,485.1 | 5,000.3 | 14.5% | 241.4 | 241.4 | 1,724.3 | 2,793.3 | 664.6 | 532.2 | 1,596.5 |
| 8 | 2034-11-09 | 13,695.3 | 16,140.2 | 7,042.7 | 36,878.2 | 5,384.2 | 14.6% | 221.3 | 221.3 | 1,659.5 | 3,282.2 | 671.5 | 652.7 | 1,958.0 |
| 9 | 2035-11-09 | 14,406.6 | 17,182.7 | 7,451.3 | 39,040.5 | 5,739.0 | 14.7% | 234.2 | 195.2 | 1,561.6 | 3,747.9 | 675.4 | 768.1 | 2,304.4 |
| 10 | 2036-11-09 | 14,996.0 | 18,011.7 | 7,791.5 | 40,799.2 | 6,038.3 | 14.8% | 244.8 | 163.2 | 1,428.0 | 4,202.3 | 678.7 | 880.9 | 2,642.7 |

### Owner-cash bridge and operating balance sheet

| P | NI common | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | NWC | Net PPE | Other invested assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (555.2) | 1,476.0 | 291.3 | 162.7 | 0 | (331.5) | 135.4 | 2,816.1 | 1,117.0 | 22,170.6 | 26,603.7 | 8,628.3 | 17,975.4 |
| 2 | (206.5) | 1,508.5 | 314.3 | 159.0 | 1,000.0 | (11.4) | (182.7) | 2,975.1 | 1,075.1 | 22,018.3 | 26,568.5 | 8,616.9 | 17,951.6 |
| 3 | 147.6 | 1,619.6 | 375.6 | 311.1 | 1,700.0 | 248.8 | (370.6) | 3,286.2 | 1,051.6 | 22,497.7 | 27,335.5 | 8,865.7 | 18,469.8 |
| 4 | 506.2 | 1,713.0 | 421.7 | 350.6 | 1,800.0 | 278.7 | (74.4) | 3,636.8 | 1,025.2 | 23,032.7 | 28,194.8 | 9,144.4 | 19,050.4 |
| 5 | 877.3 | 1,751.4 | 467.0 | 333.1 | 1,600.0 | 210.4 | 439.0 | 3,969.9 | 1,025.2 | 23,348.3 | 28,843.4 | 9,354.7 | 19,488.7 |
| 6 | 1,208.8 | 1,787.7 | 510.8 | 307.9 | 1,400.0 | 139.8 | 917.6 | 4,277.8 | 1,025.2 | 23,471.4 | 29,274.4 | 9,494.5 | 19,779.9 |
| 7 | 1,596.5 | 1,724.3 | 551.8 | 274.2 | 1,200.0 | 97.9 | 1,392.6 | 4,552.0 | 1,059.7 | 23,464.4 | 29,576.1 | 9,592.4 | 19,983.8 |
| 8 | 1,958.0 | 1,659.5 | 590.1 | 242.1 | 1,000.0 | 56.0 | 1,841.4 | 4,794.2 | 1,096.6 | 23,358.0 | 29,748.8 | 9,648.4 | 20,100.4 |
| 9 | 2,304.4 | 1,561.6 | 624.6 | 281.1 | 800.0 | 46.7 | 2,207.0 | 5,075.3 | 1,135.6 | 23,182.0 | 29,892.9 | 9,695.1 | 20,197.8 |
| 10 | 2,642.7 | 1,428.0 | 652.8 | 228.6 | 500.0 | (15.1) | 2,674.2 | 5,303.9 | 1,176.4 | 22,866.0 | 29,846.4 | 9,680.0 | 20,166.3 |

### Partition tests

| P | Δ peer, cumulative | EBITDA margin | Cum. acquired revenue | Acquisition pass | Current-perimeter EBITDA | Pre-borrow OCF | Outgrowth | Counts | Platform pass |
|---|---:|---:|---:|---:|---:|---:|---:|---|---:|
| 1 | 3.2 pp | 11.5% | 0 | 0 | 2,233 | 2.4% | 1 | 0/0/0 | 0 |
| 2 | 6.9 pp | 12.0% | 1,000 | 0 | 2,394 | (0.8)% | 1 | 1/0/0 | 0 |
| 3 | 8.8 pp | 12.8% | 2,700 | 0 | 2,654 | (2.6)% | 1 | 2/0/0 | 0 |
| 4 | 10.4 pp | 13.5% | 4,500 | 0 | 2,927 | (1.3)% | 1 | 3/0/0 | 0 |
| 5 | 12.1 pp | 14.0% | 6,100 | 1 | 3,178 | 0.8% | 1 | 3/1/0 | 0 |
| 6 | 13.7 pp | 14.3% | 7,500 | 1 | 3,394 | 2.4% | 1 | 3/2/0 | 0 |
| 7 | 15.4 pp | 14.5% | 8,700 | 1 | 3,589 | 3.8% | 1 | 3/3/0 | 0 |
| 8 | 17.0 pp | 14.6% | 9,700 | 1 | 3,759 | 4.8% | 1 | 3/4/0 | 0 |
| 9 | 18.7 pp | 14.7% | 10,500 | 1 | 3,925 | 5.5% | 1 | 3/5/1 | 0 |
| 10 | 19.9 pp | 14.8% | 11,000 | 1 | 4,079 | 6.6% | 1 | 3/6/2 | 0 |

O3 does not satisfy O4’s P4 current-perimeter EBITDA or P4 cash test. In any event, the acquisition test has priority.

### Valuation

| Explicit PV | Terminal PV | Excess assets | Equity value | Per share | Net-borrowing-zero | P7 ratios held | r − 100 bp | r + 100 bp |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 4,268.89 | 13,518.68 | 449.60 | 18,237.17 | **$10.68** | $10.02 | $8.62 | $13.20 | $8.85 |

# O4 — Platform Breakthrough

There are no qualifying acquisitions. Current-perimeter EBITDA reaches $3.66 billion in P4, and the remaining platform tests pass by P10. Revenue reaches $32.2 billion and adjusted EBITDA $5.12 billion in P10.

### Operations and income

| P | End | Roofing | Distribution | Installation | Revenue | Adj. EBITDA | Margin | SBC | Integration | D&A | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 8,558.1 | 7,858.9 | 3,695.9 | 20,112.8 | 2,373.3 | 11.8% | 321.8 | 321.8 | 1,528.6 | 201.1 | 652.3 | 0 | (451.1) |
| 2 | 2028-11-09 | 9,079.1 | 8,377.5 | 3,920.9 | 21,377.5 | 2,736.3 | 12.8% | 299.3 | 235.2 | 1,475.0 | 726.8 | 626.0 | 25.2 | 75.6 |
| 3 | 2029-11-09 | 9,678.3 | 8,973.4 | 4,199.7 | 22,851.4 | 3,244.9 | 14.2% | 274.2 | 182.8 | 1,393.9 | 1,393.9 | 602.0 | 198.0 | 594.0 |
| 4 | 2030-11-09 | 10,317.1 | 9,611.6 | 4,498.4 | 24,427.1 | 3,664.1 | 15.0% | 244.3 | 146.6 | 1,294.6 | 1,978.6 | 580.9 | 349.4 | 1,048.3 |
| 5 | 2031-11-09 | 10,945.1 | 10,246.0 | 4,795.3 | 25,986.5 | 4,001.9 | 15.4% | 233.9 | 103.9 | 1,143.4 | 2,520.7 | 543.3 | 494.3 | 1,483.0 |
| 6 | 2032-11-09 | 11,555.3 | 10,869.7 | 5,087.2 | 27,512.3 | 4,291.9 | 15.6% | 220.1 | 82.5 | 1,018.0 | 2,971.3 | 528.9 | 610.6 | 1,831.9 |
| 7 | 2033-11-09 | 12,128.5 | 11,464.5 | 5,365.6 | 28,958.6 | 4,575.5 | 15.8% | 202.7 | 57.9 | 868.8 | 3,446.1 | 519.3 | 731.7 | 2,195.1 |
| 8 | 2034-11-09 | 12,655.6 | 11,986.2 | 5,609.8 | 30,251.6 | 4,810.0 | 15.9% | 181.5 | 30.3 | 726.0 | 3,872.2 | 513.3 | 839.7 | 2,519.2 |
| 9 | 2035-11-09 | 13,089.2 | 12,421.4 | 5,813.5 | 31,324.1 | 4,980.5 | 15.9% | 187.9 | 0 | 595.2 | 4,197.4 | 510.5 | 921.7 | 2,765.2 |
| 10 | 2036-11-09 | 13,457.8 | 12,771.2 | 5,977.2 | 32,206.2 | 5,120.8 | 15.9% | 193.2 | 0 | 515.3 | 4,412.2 | 511.2 | 975.3 | 2,925.8 |

### Owner-cash bridge and operating balance sheet

| P | NI common | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | NWC | Net PPE | Other invested assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (451.1) | 1,528.6 | 362.0 | 162.4 | 0 | (325.7) | 227.3 | 2,815.8 | 1,175.9 | 22,129.8 | 26,621.6 | 8,634.1 | 17,987.4 |
| 2 | 75.6 | 1,475.0 | 384.8 | 70.2 | 0 | (330.8) | 764.9 | 2,886.0 | 1,218.7 | 20,996.8 | 25,601.5 | 8,303.3 | 17,298.2 |
| 3 | 594.0 | 1,393.9 | 411.3 | 84.7 | 0 | (291.2) | 1,200.6 | 2,970.7 | 1,287.2 | 19,945.7 | 24,703.6 | 8,012.1 | 16,691.5 |
| 4 | 1,048.3 | 1,294.6 | 439.7 | 82.7 | 0 | (250.5) | 1,570.1 | 3,053.4 | 1,360.5 | 19,017.4 | 23,931.3 | 7,761.6 | 16,169.7 |
| 5 | 1,483.0 | 1,143.4 | 441.8 | 65.0 | 0 | (206.5) | 1,913.2 | 3,118.4 | 1,438.5 | 18,237.8 | 23,294.7 | 7,555.1 | 15,739.6 |
| 6 | 1,831.9 | 1,018.0 | 467.7 | 128.1 | 0 | (136.9) | 2,117.1 | 3,246.5 | 1,521.0 | 17,605.1 | 22,872.5 | 7,418.2 | 15,454.3 |
| 7 | 2,195.1 | 868.8 | 492.3 | 112.7 | 0 | (85.5) | 2,373.3 | 3,359.2 | 1,607.9 | 17,141.7 | 22,608.8 | 7,332.7 | 15,276.1 |
| 8 | 2,519.2 | 726.0 | 484.0 | 119.7 | 0 | (39.7) | 2,601.8 | 3,478.9 | 1,668.4 | 16,839.2 | 22,486.5 | 7,293.0 | 15,193.5 |
| 9 | 2,765.2 | 595.2 | 501.2 | 123.3 | 0 | 9.5 | 2,745.3 | 3,602.3 | 1,731.0 | 16,682.6 | 22,515.9 | 7,302.5 | 15,213.3 |
| 10 | 2,925.8 | 515.3 | 515.3 | 101.4 | 0 | 32.9 | 2,857.3 | 3,703.7 | 1,795.4 | 16,618.2 | 22,617.3 | 7,335.4 | 15,281.9 |

### Partition tests

| P | Δ peer, cumulative | Current-perimeter EBITDA | Pre-borrow OCF | Outgrowth | Counts | Platform pass |
|---|---:|---:|---:|---:|---|---:|
| 1 | 6.7 pp | 2,373 | 2.7% | 1 | 0/0/0 | 0 |
| 2 | 14.0 pp | 2,736 | 5.1% | 1 | 1/0/0 | 0 |
| 3 | 18.9 pp | 3,245 | 6.5% | 1 | 2/0/0 | 0 |
| 4 | 22.8 pp | 3,664 | 7.5% | 1 | 3/0/0 | 0 |
| 5 | 26.2 pp | 4,002 | 8.2% | 1 | 3/1/1 | 0 |
| 6 | 29.1 pp | 4,292 | 8.2% | 1 | 3/2/2 | 0 |
| 7 | 31.8 pp | 4,575 | 8.5% | 1 | 3/3/3 | 0 |
| 8 | 33.8 pp | 4,810 | 8.7% | 1 | 3/4/4 | 0 |
| 9 | 35.3 pp | 4,981 | 8.7% | 1 | 3/5/5 | 0 |
| 10 | 36.1 pp | 5,121 | 8.8% | 1 | 3/6/6 | 1 |

### Valuation

| Explicit PV | Terminal PV | Excess assets | Equity value | Per share | Net-borrowing-zero | P7 ratios held | r − 100 bp | r + 100 bp |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10,424.62 | 16,726.75 | 449.60 | 27,600.97 | **$16.16** | $16.18 | $15.04 | $19.39 | $13.79 |

# O5 — Durable Distribution

This path includes $2.95 billion of ordinary acquired revenue, below O3’s $5 billion threshold. It improves service and margins but does not reach O4’s P4 EBITDA or cash tests. P10 revenue is $29.8 billion and margin is 13%.

### Operations and income

| P | End | Roofing | Distribution | Installation | Revenue | Adj. EBITDA | Margin | SBC | Integration | D&A | EBIT | Interest | Tax | NI common |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 8,304.5 | 7,588.2 | 3,567.5 | 19,460.3 | 2,218.5 | 11.4% | 311.4 | 330.8 | 1,479.0 | 97.3 | 652.3 | 0 | (555.0) |
| 2 | 2028-11-09 | 8,533.1 | 7,801.1 | 3,652.5 | 19,986.6 | 2,338.4 | 11.7% | 279.8 | 259.8 | 1,379.1 | 419.7 | 625.2 | 0 | (205.5) |
| 3 | 2029-11-09 | 8,883.0 | 8,201.6 | 3,841.2 | 20,925.9 | 2,511.1 | 12.0% | 251.1 | 209.3 | 1,276.5 | 774.3 | 605.6 | 42.2 | 126.5 |
| 4 | 2030-11-09 | 9,302.1 | 8,683.7 | 4,066.3 | 22,052.1 | 2,712.4 | 12.3% | 220.5 | 176.4 | 1,168.8 | 1,146.7 | 591.2 | 138.9 | 416.6 |
| 5 | 2031-11-09 | 9,796.9 | 9,254.5 | 4,331.3 | 23,382.7 | 2,922.8 | 12.5% | 210.4 | 140.3 | 1,028.8 | 1,543.3 | 561.3 | 245.5 | 736.5 |
| 6 | 2032-11-09 | 10,312.7 | 9,848.4 | 4,608.4 | 24,769.5 | 3,145.7 | 12.7% | 198.2 | 123.8 | 916.5 | 1,907.2 | 556.9 | 337.6 | 1,012.7 |
| 7 | 2033-11-09 | 10,818.8 | 10,446.1 | 4,879.3 | 26,144.2 | 3,346.5 | 12.8% | 183.0 | 104.6 | 784.3 | 2,274.5 | 555.6 | 429.7 | 1,289.2 |
| 8 | 2034-11-09 | 11,310.2 | 11,018.0 | 5,136.4 | 27,464.7 | 3,542.9 | 12.9% | 164.8 | 82.4 | 659.2 | 2,636.6 | 558.0 | 519.6 | 1,558.9 |
| 9 | 2035-11-09 | 11,772.9 | 11,560.7 | 5,372.5 | 28,706.2 | 3,731.8 | 13.0% | 172.2 | 57.4 | 545.4 | 2,956.7 | 562.3 | 598.6 | 1,795.8 |
| 10 | 2036-11-09 | 12,202.5 | 12,043.5 | 5,585.7 | 29,831.6 | 3,878.1 | 13.0% | 179.0 | 29.8 | 477.3 | 3,192.0 | 568.8 | 655.8 | 1,967.4 |

### Owner-cash bridge and operating balance sheet

| P | NI common | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | NWC | Net PPE | Other invested assets | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (555.0) | 1,479.0 | 272.4 | 168.3 | 0 | (336.7) | 146.5 | 2,821.7 | 1,097.4 | 22,168.3 | 26,587.5 | 8,623.1 | 17,964.4 |
| 2 | (205.5) | 1,379.1 | 279.8 | 16.4 | 250.0 | (270.1) | 357.3 | 2,838.1 | 1,057.4 | 21,359.1 | 25,754.6 | 8,352.9 | 17,401.7 |
| 3 | 126.5 | 1,276.5 | 293.0 | 70.6 | 300.0 | (198.8) | 540.6 | 2,908.7 | 1,036.5 | 20,696.5 | 25,141.7 | 8,154.2 | 16,987.5 |
| 4 | 416.6 | 1,168.8 | 308.7 | 90.4 | 350.0 | (136.1) | 700.2 | 2,999.1 | 1,014.5 | 20,208.5 | 24,722.0 | 8,018.1 | 16,704.0 |
| 5 | 736.5 | 1,028.8 | 327.4 | 110.8 | 400.0 | (61.8) | 865.3 | 3,109.9 | 1,014.5 | 19,907.0 | 24,531.4 | 7,956.2 | 16,575.2 |
| 6 | 1,012.7 | 916.5 | 346.8 | 110.1 | 400.0 | (19.3) | 1,053.0 | 3,220.0 | 1,014.5 | 19,737.3 | 24,471.8 | 7,936.9 | 16,534.9 |
| 7 | 1,289.2 | 784.3 | 366.0 | 126.4 | 400.0 | 35.1 | 1,216.2 | 3,346.5 | 1,014.5 | 19,719.0 | 24,579.9 | 7,972.0 | 16,608.0 |
| 8 | 1,558.9 | 659.2 | 384.5 | 114.1 | 350.0 | 61.4 | 1,430.9 | 3,460.5 | 1,014.5 | 19,794.3 | 24,769.4 | 8,033.4 | 16,736.0 |
| 9 | 1,795.8 | 545.4 | 401.9 | 127.7 | 300.0 | 92.2 | 1,603.8 | 3,588.3 | 1,014.5 | 19,950.8 | 25,053.6 | 8,125.6 | 16,928.0 |
| 10 | 1,967.4 | 477.3 | 417.6 | 140.7 | 200.0 | 91.1 | 1,777.5 | 3,729.0 | 1,014.5 | 20,091.2 | 25,334.6 | 8,216.7 | 17,117.9 |

### Partition tests

| P | Δ peer, cumulative | Cum. acquired revenue | Acquisition pass | Current-perimeter EBITDA | Pre-borrow OCF | Outgrowth | Counts | Platform pass |
|---|---:|---:|---:|---:|---:|---:|---|---:|
| 1 | 3.4 pp | 0 | 0 | 2,218 | 2.5% | 1 | 0/0/0 | 0 |
| 2 | 5.8 pp | 250 | 0 | 2,309 | 3.1% | 1 | 1/0/0 | 0 |
| 3 | 7.0 pp | 550 | 0 | 2,444 | 3.5% | 1 | 2/0/0 | 0 |
| 4 | 7.7 pp | 900 | 0 | 2,598 | 3.8% | 1 | 3/0/0 | 0 |
| 5 | 8.9 pp | 1,300 | 0 | 2,752 | 4.0% | 1 | 3/1/0 | 0 |
| 6 | 10.2 pp | 1,700 | 0 | 2,914 | 4.3% | 1 | 3/2/0 | 0 |
| 7 | 11.6 pp | 2,100 | 0 | 3,053 | 4.5% | 1 | 3/3/0 | 0 |
| 8 | 12.8 pp | 2,450 | 0 | 3,191 | 5.0% | 1 | 3/4/0 | 0 |
| 9 | 14.2 pp | 2,750 | 0 | 3,326 | 5.3% | 1 | 3/5/1 | 0 |
| 10 | 15.5 pp | 2,950 | 0 | 3,433 | 5.7% | 1 | 3/6/2 | 0 |

O5 beats the growth benchmark but fails O4’s P4 EBITDA and P4 cash tests and remains below the O3 acquisition threshold. It is therefore the residual.

### Valuation

| Explicit PV | Terminal PV | Excess assets | Equity value | Per share | Net-borrowing-zero | P7 ratios held | r − 100 bp | r + 100 bp |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5,385.92 | 9,755.04 | 449.60 | 15,590.56 | **$9.13** | $9.02 | $7.69 | $10.90 | $7.80 |

# Assumption register

All arrays run from P1 through P10. “Fact” means directly sourced; “derived” means reproduced from sourced inputs; “judgment” means the evidence does not establish a unique value.

### Revenue-driver inputs

Each pair is price/organic-volume growth in percent.

| Outcome/segment | P1→P10 price/volume pairs | Classification and evidence |
|---|---|---|
| O1 roofing | 1/−8; 1/−10; 1/−12; then event | Judgment tied to the distress mechanism |
| O1 distribution | 0/−8; 0/−10; 0/−12; then event | Judgment |
| O1 installation | 1/−10; 1/−12; 1/−15; then event | Judgment |
| O2 roofing | 1.5/−4; 1/−5; 1/−3; 1/−1; 1.2/0; 1.5/0.2; 1.7/0.3; 1.8/0.4; 1.8/0.4; 1.8/0.4 | Judgment anchored to current construction weakness |
| O2 distribution | 0.5/−4.5; 0.5/−5.5; 0.8/−3.5; 1/−1; 1.2/0; 1.5/0.2; 1.7/0.3; 1.8/0.4; 1.8/0.4; 1.8/0.4 | Judgment |
| O2 installation | 1.5/−6; 1/−6; 1/−4; 1/−1.5; 1.2/0; 1.5/0.2; 1.7/0.3; 1.8/0.4; 1.8/0.4; 1.8/0.4 | Judgment |
| O3 roofing | 2/−2; 2/1; 2/1.5; 2.2/2; 2.2/2.2; 2.2/2.2; 2.2/2; 2.2/1.8; 2.2/1.5; 2/1.2 | Judgment |
| O3 distribution | 1/−2.5; 1.5/1; 2/2; 2.2/2.5; 2.2/2.5; 2.2/2.3; 2.2/2; 2.2/1.8; 2.2/1.5; 2/1.2 | Judgment |
| O3 installation | 2/−3; 2/0.5; 2.5/2; 2.5/2.5; 2.5/2.5; 2.5/2.3; 2.3/2; 2.2/1.8; 2/1.5; 2/1.2 | Judgment |
| O4 roofing | 2.5/0.5; 2.5/3.5; 2.5/4; 2.5/4; 2.5/3.5; 2.5/3; 2.4/2.5; 2.3/2; 2.2/1.2; 2/0.8 | Judgment; represents the platform mechanism |
| O4 distribution | 2/0.5; 2.5/4; 2.5/4.5; 2.5/4.5; 2.5/4; 2.5/3.5; 2.4/3; 2.3/2.2; 2.2/1.4; 2/0.8 | Judgment |
| O4 installation | 2.5/0; 2.5/3.5; 2.5/4.5; 2.5/4.5; 2.5/4; 2.5/3.5; 2.4/3; 2.3/2.2; 2.2/1.4; 2/0.8 | Judgment |
| O5 roofing | 2/−2; 2/0; 2.2/1; 2.2/1.5; 2.2/2; 2.2/2; 2.1/1.8; 2.1/1.6; 2/1.4; 2/1.2 | Judgment |
| O5 distribution | 1/−2; 1.5/−0.5; 2/1; 2/1.5; 2/2; 2/2; 2/1.8; 2/1.6; 2/1.4; 2/1.2 | Judgment |
| O5 installation | 2/−3; 2/−1; 2.5/1; 2.5/1.5; 2.5/2; 2.5/2; 2.3/1.8; 2.2/1.6; 2/1.4; 2/1.2 | Judgment |

The starting segment revenues—roofing $8,307.8 million, distribution $7,666.4 million and installation $3,605.7 million—are derived by:

- using Beacon’s 2024 roofing/complementary mix;
- adding Kodiak’s $2,337.8 million 2025 revenue and TopBuild’s $2,226.2 million external specialty-distribution revenue;
- using TopBuild’s $3,182.9 million installation revenue; and
- scaling the resulting $17,283.7 million 2025 pro forma mix to Q3’s $19,580 million annualized run rate.

Primary evidence: [QXO pro forma combined income statement, net sales table](https://www.sec.gov/Archives/edgar/data/1236275/000110465926062862/tm2612209d8_ex99-5.htm), [Beacon 2024 10-K, product revenue table](https://www.sec.gov/Archives/edgar/data/1124941/000112494125000021/becn-20241231.htm), and [TopBuild 2025 10-K, segment table](https://www.sec.gov/Archives/edgar/data/1633931/000110465926020481/bld-20251231x10k.htm).

### Margin, reinvestment and financing inputs

| Assumption | P1→P10 values | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Adjusted EBITDA margin | O1: 7, 4, 1%; O2: 10, 8.5, 7.5, 7.4, 7.1, 6.8, 6.6, 6.4, 6.2, 6%; O3: 11.5, 12, 12.8, 13.5, 14, 14.3, 14.5, 14.6, 14.7, 14.8%; O4: 11.8, 12.8, 14.2, 15, 15.4, 15.6, 15.8, 15.9, 15.9, 15.9%; O5: 11.4, 11.7, 12, 12.3, 12.5, 12.7, 12.8, 12.9, 13, 13% | Outcome-specific | Q3 actual 11.4%; QXO’s more-than-200-basis-point target and $4 billion 2030 target are topics, not adopted forecasts. Judgment within the Weigh paths. |
| SBC/revenue | 1.6, 1.4, 1.2, 1.0, 0.9, 0.8, 0.7, 0.6, 0.6, 0.6% for O2–O5; O1 1.4, 1.2, 1.0% | All | Q3 SBC was $79 million, or 1.61% of revenue. It remains an expense and is never added back. |
| Integration/revenue | O2: 1.8→0.5%; O3: 1.8→0.4%; O4: 1.6→0%; O5: 1.7→0.1%; O1: 2% through event | All | Q3 restructuring, transaction and transformation costs were $77 million. Inventory fair-value expense is excluded as noncash. Fade is judgment. |
| Depreciation/revenue | Generally 1.7% P1, fading to 1.4%–1.5% | All | Q3 depreciation was $83 million, 1.70% of revenue. |
| Amortization/revenue | 5.9, 5.3, 4.6, 3.8, 3.0, 2.3, 1.6, 1.0, 0.5, 0.2% except O3: 5.9, 5.5, 5.2, 4.8, 4.4, 4.0, 3.5, 3.0, 2.5, 2.0% | All | Q3 amortization was $288 million, 5.88% of revenue; the fade reflects finite-lived acquisition intangibles. O3 remains higher because of continuing acquisitions. |
| Capex/revenue | O1 1.0→0.6%; O2 1.2→1.4%; O3 1.5→1.6%; O4 1.8→1.6%; O5 1.4% | All | Beacon’s recent capex was roughly 1.1%–1.35% of revenue; TopBuild roughly 1.1%–1.3%. O4 includes additional platform investment. |
| NWC/revenue | O2 15.0→14.5%; O3 14.5→13.0%; O4 14.0→11.5%; O5 14.5→12.5%; O1 releases NWC | All | Opening NWC is $2,653.4 million, 15.35% of pro forma 2025 revenue. Efficiency fades are judgments. |
| Tax | 25% of positive pretax income; no loss benefit | All | Between QXO’s volatile interim rates and TopBuild’s 25.8% 2025 effective rate. Conservative judgment on loss realization. |
| Interest | 7.28% P1; 7.25% P2–P4; 7.0% P5–P10. O1 rises to 9% and 12% before the event. | All | P1 exactly reproduces Q3 annualized $652 million interest on $8,959.8 million debt. Notes carry 6.5%–6.875%; term debt was 5.64%. Refinancing at 7% is judgment. [QXO 10-Q, Note 9 Debt](https://www.sec.gov/Archives/edgar/data/1236275/000162828026056919/qxo-20260630.htm). |
| Acquisition revenue additions | O3: 0, 1,000, 1,700, 1,800, 1,600, 1,400, 1,200, 1,000, 800, 500; O5: 0, 250, 300, 350, 400, 400, 400, 350, 300, 200 | O3, O5 | Judgment. Management expects continuing tuck-ins and describes up to $1.5 billion incremental EBITDA by 2030 from internally funded acquisitions. [Investor Q&A, questions 39 and 44–46](https://www.sec.gov/Archives/edgar/data/1236275/000110465926058189/tm2612209d6_ex99-1.htm). |
| Acquisition investment | $1 of other reinvestment per $1 acquired annual revenue | O3, O5 | High-uncertainty judgment; not a sourced transaction multiple. |
| Borrowing share \(L\) | 32.43284333% of net investment each period | All operating paths | Derived from opening debt/invested capital. Applied unchanged because the filings do not establish a different lender-provided share by outcome. |
| Terminal growth | O2 1.5%; O3 2.5%; O4 2.5%; O5 2.0% | As shown | Judgment. P10 growth is 2.21%, 4.50%, 2.82%, and 3.92%, respectively—within about two points of \(g\). |
| Benchmark organic growth | −4, −1, 2, 3, 3, 3, 2.5, 2.5, 2, 2% | Partition tests | Judgment anchored to current Census and peer weakness, followed by normalization. |
| Minimum operating cash | $500 million | All | Judgment based on current scale. It remains in invested capital; only $449.6 million is excess. |
| Shares | 1,707.991565 million, fixed | All | Derived ceiling: 1,037.490709 common + 42 pre-funded warrants + 219.010074 convertible preferred + 34.848450 mandatory convertible + 129.032258 Series C + 219.010074 investor warrants + 24.3 awards + 2.3 replacement RSUs. QXO’s 10-Q reported 1,037.490709 million common shares on August 7 and the potential securities in its EPS note. [QXO Q2 10-Q, cover and Note 7 EPS](https://www.sec.gov/Archives/edgar/data/1236275/000162828026056919/qxo-20260630.htm). |

Because the denominator assumes full conversion, forecast common income uses the corresponding if-converted numerator: preferred dividends are not also deducted. Preferred liquidation values are not separately deducted. This avoids counting the same claims twice. Warrant exercise proceeds are not credited, making the ceiling conservative.

The opening invested-capital calculation is:

\[
\$34,865.5\text{ total assets}
-\$449.6\text{ excess cash}
-\$6,790.2\text{ non-debt operating liabilities}
=\$27,625.7.
\]

The operating liabilities comprise accounts payable, accrued liabilities, operating and finance lease liabilities, deferred taxes and other liabilities. The $500 million operating cash balance remains inside invested capital. The source is QXO’s unaudited post-TopBuild pro forma balance sheet, which reported $34,865.5 million assets, $949.6 million cash, $8,959.8 million carrying debt, $15,312.7 million goodwill and $10,904.5 million intangibles. [QXO, Unaudited Pro Forma Combined Financial Information, balance-sheet table and Notes 3–7](https://www.sec.gov/Archives/edgar/data/1236275/000110465926062862/tm2612209d8_ex99-5.htm).

Management says tuck-ins can be funded from expected free cash flow, while the policy requires \(L\) unless lender evidence supports another share. The central schedules therefore use 32.43% borrowing mechanically; the zero-net-borrowing values show the internally funded alternative.

## Terminal economics

Terminal other reinvestment is the balancing investment required to fund terminal invested-capital growth after capex, D&A and working capital. O3 and O5 are capped at a return on new capital equal to \(r\); their outcome-dependent scale and purchasing claims do not support permanent excess returns.

| Outcome | Terminal revenue | EBITDA margin | D&A | Capex | NWC | ΔWC | Other reinvestment | Net investment | Net borrowing | Owner cash | Reinvestment rate | \(g/\)rate | Balance-sheet RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O2 | 19,974.6 | 6.0% | 319.6 | 279.6 | 2,896.3 | 42.8 | 329.5 | 332.3 | 107.8 | (107.4) | 67.22% | 2.23% | 2.20% |
| O3 | 41,819.2 | 14.8% | 1,463.7 | 669.1 | 5,436.5 | 132.6 | 1,551.4 | 889.5 | 288.5 | 2,121.3 | 27.53% | 9.08% | 8.86% |
| O4 | 33,011.3 | 15.9% | 528.2 | 528.2 | 3,796.3 | 92.6 | 472.8 | 565.4 | 183.4 | 2,624.8 | 16.67% | 15.00% | 14.63% |
| O5 | 30,428.3 | 13.0% | 486.9 | 426.0 | 3,803.5 | 74.6 | 524.1 | 537.9 | 174.4 | 1,647.1 | 22.03% | 9.08% | 8.90% |

O4’s 15% terminal RONIC is the only return above \(r\). It rests solely on the structural moat identified in Research: installed local distribution and installation network density. The benefit is lower route, branch and crew unit cost plus retained local demand; the barrier is the installed network and accumulated local route density; it ends if national peers duplicate that density, customers substitute away from distribution, or technology removes the local service advantage. No technology or management capability claim is independently capitalized as a moat.

The P7-ratios-held sensitivity keeps P7 price, volume, margin, SBC, integration, D&A, capex and NWC ratios through P10, while retaining each outcome’s acquisition dollars and terminal \(g\). Its weighted value is $7.24 versus $8.39 in the base schedule.

Weighted sensitivities are:

| Sensitivity | Weighted per-share value |
|---|---:|
| Base | **$8.39** |
| \(r-100\) bp | $10.15 |
| \(r+100\) bp | $7.10 |
| Net borrowing set to zero | $8.20 |
| P7 ratios held through P10 | $7.24 |

## Evidence, limitations and reproducibility

All web sources were retrieved November 9, 2026 at approximately 18:33 CST.

Material primary evidence includes:

- U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 9 row and 10-year column.
- Aswath Damodaran, *Equity Risk Premiums*, October 1, 2026 adjusted-payout ERP.
- QXO, *Third Quarter 2026 Preliminary Financial Information*, summary and adjusted-EBITDA reconciliation.
- QXO, Q2 2026 Form 10-Q, Notes 7–9 and cash-flow statement.
- QXO, *Unaudited Pro Forma Combined Financial Information*, combined balance sheet and income statement.
- QXO, *Investor Q&A*, questions 13–24 and 38–46.
- Beacon 2024 Form 10-K, product-revenue and capex tables.
- TopBuild 2025 Form 10-K, segment, margin and acquisition tables.

The principal unresolved limitation is the absence, on the valuation date, of QXO’s full Q3 balance sheet and cash-flow statement. The preliminary release may change. Purchase accounting for TopBuild and Kodiak was also explicitly preliminary, so opening goodwill, intangibles, deferred taxes and therefore invested capital may be revised.

The calculation script tests decimal arithmetic, reconciles segment revenue to the $19,580 million run rate, verifies \(r=0.0908\), and verifies probabilities sum exactly to 1.00: [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/QXO/QXO-20261109T234028Z-215c/workings/03-model-dcf.ps1).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital Reset | 8% | $0.00 |
| O2 | Integration Erosion | 18% | $0.00 |
| O3 | Acquisition Expansion | 24% | $10.68 |
| O4 | Platform Breakthrough | 18% | $16.16 |
| O5 | Durable Distribution | 32% | $9.13 |
| — | Probability-weighted scenario value | 100% | **$8.39** |