**Constants:** `r = 9.33% = 4.92%` nominal 10-year Treasury par yield dated November 23, 2026 **[S]** plus `4.41%` November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP **[S]**, added as decimals without intermediate rounding; valuation date `2026-11-24`; diluted shares `121.828m` **[S]**; excess assets `$900.0m` **[S/J]**; `L = $12,504m / ($12,504m + $18,888m) = 39.831804%` **[D]**; units are USD millions except ratios and per-share values. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 23 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, Equity Risk Premiums, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text); [Humana, Q3 2026 Form 10-Q, balance sheet pp. 3–5 and EPS Note 9 p. 23](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), all retrieved 2026-11-24.

**Notation:** **S** = sourced; **D** = derived; **J** = judgment. All forecast schedules are **D from J assumptions**. Calculations, including the decimal-arithmetic and repeated-multiplication checks, are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261124T202004Z-d2c4/workings/03-model-dcf.ps1).

## O1 — Integrated Compounding, probability 0.25

Period 1 blends 37 days of Humana’s FY2026 guidance with 328 days of this outcome’s FY2027 assumptions. FY2026 guidance is at least $155 billion Insurance revenue, $25 billion CenterWell revenue and $160 billion consolidated revenue; Insurance operating income is approximately breakeven and CenterWell operating income is $1.3–$1.8 billion. Management also expects a particularly weak Q4 benefit ratio, so period 1 does not annualize Q3. [Humana, Q3 2026 detailed release, guidance p. 13](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm); [Humana, Q3 prepared remarks, pp. 2–6](https://humana.gcs-web.com/static-files/87a928cc-8abf-4636-9e85-370745b2ac58), retrieved 2026-11-24. **[S/D/J]**

### Revenue and earnings schedule

| P | End | Insurance revenue | CenterWell revenue | Eliminations/corporate revenue | Total revenue | Operating income | Operating margin | Interest | Tax | NI common | SBC expensed |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 157,785.8 | 27,246.6 | (20,898.6) | 164,133.7 | 3,436.0 | 2.09% | 656.3 | 708.8 | 2,070.9 | 246.2 |
| 2 | 2028-11-24 | 165,675.0 | 29,971.2 | (22,778.1) | 172,868.1 | 6,630.3 | 3.84% | 691.8 | 1,502.4 | 4,436.0 | 259.3 |
| 3 | 2029-11-24 | 174,787.2 | 32,668.6 | (24,664.8) | 182,791.0 | 8,785.9 | 4.81% | 729.9 | 2,022.1 | 6,033.9 | 274.2 |
| 4 | 2030-11-24 | 185,274.4 | 35,445.5 | (26,584.1) | 194,135.8 | 10,555.9 | 5.44% | 770.8 | 2,436.5 | 7,348.7 | 291.2 |
| 5 | 2031-11-24 | 196,390.9 | 38,103.9 | (28,387.4) | 206,107.4 | 11,815.9 | 5.73% | 817.2 | 2,716.7 | 8,282.0 | 309.2 |
| 6 | 2032-11-24 | 207,192.4 | 40,580.6 | (30,029.7) | 217,743.3 | 12,291.0 | 5.64% | 862.6 | 2,800.0 | 8,628.4 | 326.6 |
| 7 | 2033-11-24 | 217,966.4 | 42,934.3 | (31,556.7) | 229,344.0 | 12,185.1 | 5.31% | 903.3 | 2,764.0 | 8,517.8 | 344.0 |
| 8 | 2034-11-24 | 228,864.7 | 45,209.8 | (33,003.2) | 241,071.3 | 12,119.9 | 5.03% | 940.1 | 2,739.0 | 8,440.7 | 361.6 |
| 9 | 2035-11-24 | 239,850.2 | 47,470.3 | (34,416.0) | 252,904.5 | 11,990.1 | 4.74% | 972.8 | 2,699.2 | 8,318.1 | 379.4 |
| 10 | 2036-11-24 | 251,123.1 | 49,748.9 | (35,819.2) | 265,052.8 | 11,804.5 | 4.45% | 1,001.5 | 2,646.7 | 8,156.2 | 397.6 |

### Owner cash flow and balanced operating balance sheet

“Working capital” includes the regulated investment portfolio net of benefits payable and other operating current liabilities, appropriate for an insurer. Every row balances as invested capital equals debt plus common capital.

| P | NI common | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | Working capital | Net LT operating assets | Invested capital | Debt | Common capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,070.9 | 820.7 | 902.7 | 915.0 | 492.4 | 1,489.4 | 593.3 | 1,174.7 | 15,921.0 | 15,505.5 | 31,426.4 | 11,530.8 | 19,895.7 |
| 2 | 4,436.0 | 898.9 | 1,037.2 | 847.2 | 605.0 | 1,590.6 | 633.6 | 3,479.0 | 16,768.2 | 16,248.8 | 33,017.0 | 12,164.3 | 20,852.7 |
| 3 | 6,033.9 | 987.1 | 1,188.1 | 779.7 | 731.2 | 1,712.0 | 681.9 | 5,003.9 | 17,547.9 | 17,181.0 | 34,729.0 | 12,846.2 | 21,882.7 |
| 4 | 7,348.7 | 1,087.2 | 1,359.0 | 895.0 | 776.5 | 1,943.3 | 774.1 | 6,179.4 | 18,442.9 | 18,229.4 | 36,672.3 | 13,620.3 | 23,052.0 |
| 5 | 8,282.0 | 1,195.4 | 1,442.8 | 931.2 | 721.4 | 1,899.9 | 756.8 | 7,138.8 | 19,374.1 | 19,198.1 | 38,572.2 | 14,377.1 | 24,195.1 |
| 6 | 8,628.4 | 1,306.5 | 1,480.7 | 876.0 | 653.2 | 1,703.5 | 678.5 | 7,603.5 | 20,250.1 | 20,025.5 | 40,275.6 | 15,055.6 | 25,220.0 |
| 7 | 8,517.8 | 1,376.1 | 1,490.7 | 849.5 | 573.4 | 1,537.5 | 612.4 | 7,592.6 | 21,099.6 | 20,713.5 | 41,813.2 | 15,668.0 | 26,145.2 |
| 8 | 8,440.7 | 1,446.4 | 1,494.6 | 837.8 | 482.1 | 1,368.2 | 545.0 | 7,617.5 | 21,937.5 | 21,243.9 | 43,181.4 | 16,213.0 | 26,968.4 |
| 9 | 8,318.1 | 1,517.4 | 1,517.4 | 823.9 | 379.4 | 1,203.3 | 479.3 | 7,594.1 | 22,761.4 | 21,623.2 | 44,384.7 | 16,692.3 | 27,692.4 |
| 10 | 8,156.2 | 1,590.3 | 1,590.3 | 1,093.3 | 265.1 | 1,358.4 | 541.1 | 7,338.9 | 23,854.8 | 21,888.3 | 45,743.1 | 17,233.4 | 28,509.7 |

Period-11 NOPAT is $9,224.3 million. With `R=14.00%`, reinvestment is `3.50% / 14.00% = 25.00%` of NOPAT, or $2,306.1 million. Period-11 owner cash flow is $7,056.1 million and terminal value is `$7,056.1m / (9.33%−3.50%) = $121,031.5m`.

The PV of periods 1–10 is $35,370.0 million; PV of terminal value is $49,602.7 million; adding $900.0 million excess assets gives unfloored and floored equity of $85,872.7 million, or **$704.87 per share**. **[D/J]**

## O2 — Insurance Repair, probability 0.40

This outcome reaches management’s stated sustainable pre-tax margin of approximately 3% in 2028 and then fades back toward the same level as competitive pricing and government funding constrain excess returns. Management described the 2028 threshold as at least 3%; it is a target rather than guidance with a narrow forecast range. [Humana, Q3 2026 prepared remarks, pp. 2 and 6](https://humana.gcs-web.com/static-files/87a928cc-8abf-4636-9e85-370745b2ac58), retrieved 2026-11-24. **[S/J]**

### Revenue and earnings schedule

| P | End | Insurance revenue | CenterWell revenue | Eliminations/corporate revenue | Total revenue | Operating income | Operating margin | Interest | Tax | NI common | SBC expensed |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 153,607.1 | 26,347.9 | (20,449.3) | 159,505.8 | 2,510.9 | 1.57% | 683.6 | 466.0 | 1,361.3 | 239.3 |
| 2 | 2028-11-24 | 156,679.3 | 27,928.8 | (21,616.9) | 162,991.2 | 5,571.9 | 3.42% | 700.0 | 1,232.6 | 3,639.3 | 244.5 |
| 3 | 2029-11-24 | 162,163.0 | 29,464.9 | (22,805.8) | 168,822.1 | 6,533.9 | 3.87% | 710.1 | 1,461.8 | 4,362.0 | 253.2 |
| 4 | 2030-11-24 | 169,460.4 | 30,938.2 | (23,946.1) | 176,452.4 | 7,237.1 | 4.10% | 727.3 | 1,620.9 | 4,888.9 | 264.7 |
| 5 | 2031-11-24 | 177,086.1 | 32,423.2 | (25,095.5) | 184,413.7 | 7,987.2 | 4.33% | 744.1 | 1,789.0 | 5,454.0 | 276.6 |
| 6 | 2032-11-24 | 184,700.8 | 33,882.2 | (26,224.8) | 192,358.2 | 8,149.9 | 4.24% | 766.6 | 1,808.9 | 5,574.4 | 288.5 |
| 7 | 2033-11-24 | 192,273.5 | 35,339.2 | (27,352.5) | 200,260.2 | 8,032.9 | 4.01% | 789.1 | 1,774.7 | 5,469.1 | 300.4 |
| 8 | 2034-11-24 | 199,964.5 | 36,823.4 | (28,501.3) | 208,286.6 | 7,884.8 | 3.79% | 811.2 | 1,733.0 | 5,340.6 | 312.4 |
| 9 | 2035-11-24 | 207,963.0 | 38,333.2 | (29,669.9) | 216,626.3 | 7,709.7 | 3.56% | 833.1 | 1,684.8 | 5,191.8 | 324.9 |
| 10 | 2036-11-24 | 216,281.6 | 39,866.5 | (30,856.7) | 225,291.4 | 7,545.6 | 3.35% | 856.0 | 1,639.0 | 5,050.7 | 337.9 |

### Owner cash flow and balanced operating balance sheet

| P | NI common | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | Working capital | Net LT operating assets | Invested capital | Debt | Common capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,361.3 | 797.5 | 669.9 | 625.6 | 159.5 | 657.5 | 261.9 | 965.7 | 15,631.6 | 14,962.9 | 30,594.5 | 11,199.4 | 19,395.1 |
| 2 | 3,639.3 | 798.7 | 700.9 | 341.6 | 163.0 | 406.8 | 162.0 | 3,394.6 | 15,973.1 | 15,028.1 | 31,001.2 | 11,361.4 | 19,639.8 |
| 3 | 4,362.0 | 810.3 | 759.7 | 571.4 | 168.8 | 689.6 | 274.7 | 3,947.1 | 16,544.6 | 15,146.3 | 31,690.8 | 11,636.1 | 20,054.7 |
| 4 | 4,888.9 | 829.3 | 794.0 | 571.3 | 141.2 | 677.2 | 269.7 | 4,481.4 | 17,115.9 | 15,252.1 | 32,368.0 | 11,905.8 | 20,462.2 |
| 5 | 5,454.0 | 848.3 | 829.9 | 772.2 | 147.5 | 901.3 | 359.0 | 4,911.7 | 17,888.1 | 15,381.2 | 33,269.4 | 12,264.9 | 21,004.5 |
| 6 | 5,574.4 | 865.6 | 865.6 | 770.6 | 134.7 | 905.3 | 360.6 | 5,029.7 | 18,658.7 | 15,515.9 | 34,174.6 | 12,625.4 | 21,549.2 |
| 7 | 5,469.1 | 901.2 | 901.2 | 766.5 | 120.2 | 886.7 | 353.2 | 4,935.6 | 19,425.2 | 15,636.0 | 35,061.3 | 12,978.6 | 22,082.7 |
| 8 | 5,340.6 | 937.3 | 937.3 | 778.6 | 104.1 | 882.7 | 351.6 | 4,809.5 | 20,203.8 | 15,740.2 | 35,944.0 | 13,330.2 | 22,613.8 |
| 9 | 5,191.8 | 974.8 | 974.8 | 809.0 | 108.3 | 917.3 | 365.4 | 4,639.9 | 21,012.8 | 15,848.5 | 36,861.3 | 13,695.6 | 23,165.7 |
| 10 | 5,050.7 | 1,013.8 | 1,013.8 | 840.5 | 112.6 | 953.2 | 379.7 | 4,477.2 | 21,853.3 | 15,961.1 | 37,814.4 | 14,075.2 | 23,739.2 |

Period-11 NOPAT is $5,896.3 million. With `R=10.50%`, reinvestment is `33.33%` of NOPAT, or $1,965.4 million. Period-11 owner cash flow is $4,049.6 million and terminal value is $69,461.4 million.

The explicit-period PV is $24,883.1 million and PV of terminal value is $28,467.5 million. With excess assets, unfloored and floored equity are $54,250.7 million, or **$445.31 per share**. **[D/J]**

## O3 — Structural Squeeze, probability 0.30

This outcome explicitly contradicts management’s 2028 margin target. Revenue contracts through period 5, required operating capital rises, and the company does not produce positive owner cash flow until period 7. Tax losses are carried forward rather than treated as immediate refunds; they offset tax through most of period 10. **[J/D]**

### Revenue and earnings schedule

| P | End | Insurance revenue | CenterWell revenue | Eliminations/corporate revenue | Total revenue | Operating income | Operating margin | Interest | Tax | NI common | SBC expensed |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 148,035.6 | 25,449.3 | (19,101.4) | 154,383.6 | (436.0) | (0.28%) | 820.3 | — | (1,256.3) | 231.6 |
| 2 | 2028-11-24 | 143,594.5 | 25,449.3 | (19,214.2) | 149,829.6 | (376.6) | (0.25%) | 844.8 | — | (1,221.4) | 224.7 |
| 3 | 2029-11-24 | 140,722.7 | 25,703.8 | (19,663.4) | 146,763.1 | (329.6) | (0.22%) | 843.0 | — | (1,172.6) | 220.1 |
| 4 | 2030-11-24 | 139,315.4 | 26,217.9 | (20,318.9) | 145,214.5 | 254.7 | 0.18% | 846.2 | — | (591.5) | 217.8 |
| 5 | 2031-11-24 | 139,315.4 | 26,873.3 | (21,095.6) | 145,093.2 | 813.7 | 0.56% | 855.1 | — | (41.4) | 217.6 |
| 6 | 2032-11-24 | 140,708.6 | 27,679.5 | (22,005.2) | 146,382.9 | 1,204.8 | 0.82% | 869.5 | — | 335.3 | 219.6 |
| 7 | 2033-11-24 | 142,819.2 | 28,509.9 | (22,807.9) | 148,521.2 | 1,580.5 | 1.06% | 889.0 | — | 691.5 | 222.8 |
| 8 | 2034-11-24 | 145,675.6 | 29,507.8 | (23,753.8) | 151,429.6 | 1,803.6 | 1.19% | 905.9 | — | 897.7 | 227.1 |
| 9 | 2035-11-24 | 149,317.5 | 30,540.5 | (24,737.8) | 155,120.2 | 2,040.6 | 1.32% | 924.8 | — | 1,115.8 | 232.7 |
| 10 | 2036-11-24 | 153,797.0 | 31,762.2 | (25,886.2) | 159,673.0 | 2,300.1 | 1.44% | 946.6 | 27.1 | 1,326.3 | 239.5 |

### Owner cash flow and balanced operating balance sheet

| P | NI common | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | Working capital | Net LT operating assets | Invested capital | Debt | Common capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1,256.3) | 771.9 | 540.3 | 741.1 | 308.8 | 818.3 | 325.9 | (1,748.7) | 15,747.1 | 15,008.2 | 30,755.3 | 11,263.5 | 19,491.8 |
| 2 | (1,221.4) | 719.2 | 524.4 | (164.8) | 299.7 | (60.0) | (23.9) | (1,185.3) | 15,582.3 | 15,113.1 | 30,695.4 | 11,239.6 | 19,455.8 |
| 3 | (1,172.6) | 675.1 | 513.7 | (25.4) | 293.5 | 106.7 | 42.5 | (1,236.8) | 15,556.9 | 15,245.2 | 30,802.0 | 11,282.1 | 19,520.0 |
| 4 | (591.5) | 638.9 | 522.8 | 126.3 | 290.4 | 300.5 | 119.7 | (772.3) | 15,683.2 | 15,419.4 | 31,102.6 | 11,401.8 | 19,700.8 |
| 5 | (41.4) | 609.4 | 551.4 | 277.1 | 261.2 | 480.2 | 191.3 | (330.3) | 15,960.3 | 15,622.5 | 31,582.8 | 11,593.1 | 19,989.7 |
| 6 | 335.3 | 585.5 | 585.5 | 434.6 | 219.6 | 654.2 | 260.6 | (58.3) | 16,394.9 | 15,842.1 | 32,237.0 | 11,853.6 | 20,383.4 |
| 7 | 691.5 | 594.1 | 594.1 | 388.0 | 178.2 | 566.2 | 225.5 | 350.8 | 16,782.9 | 16,020.3 | 32,803.2 | 12,079.2 | 20,724.1 |
| 8 | 897.7 | 605.7 | 605.7 | 480.1 | 151.4 | 631.5 | 251.5 | 517.7 | 17,263.0 | 16,171.8 | 33,434.8 | 12,330.7 | 21,104.0 |
| 9 | 1,115.8 | 620.5 | 620.5 | 575.8 | 155.1 | 731.0 | 291.2 | 676.0 | 17,838.8 | 16,326.9 | 34,165.7 | 12,621.9 | 21,543.8 |
| 10 | 1,326.3 | 638.7 | 638.7 | 523.6 | 159.7 | 683.2 | 272.1 | 915.2 | 18,362.4 | 16,486.6 | 34,849.0 | 12,894.0 | 21,954.9 |

With no surviving moat, `R=r=9.33%`; period-11 reinvestment is 37.51% of $1,797.3 million NOPAT, or $674.2 million. Period-11 owner cash flow is $661.5 million and terminal value is $11,346.8 million.

The explicit-period PV is negative $3,204.1 million; PV of terminal value is $4,650.3 million. After $900.0 million excess assets, unfloored and floored equity are $2,346.2 million, or **$19.26 per share**. **[D/J]**

## O4 — Capital Restructuring, probability 0.05

This is valued by common-shareholder recovery, not as a going concern. No authority has quantified an actual RADV or litigation demand, so the $5.0 billion shock is an explicit middle-case judgment required to instantiate the weigh-stage outcome, not a sourced liability.

| Recovery item | Carrying/economic amount | Recovery assumption | Recovery |
|---|---:|---:|---:|
| Cash and investment securities after debt tender | 24,215.0 | 95% | 23,004.3 |
| Receivables | 2,865.0 | 90% | 2,578.5 |
| Other current assets | 11,635.0 | 70% | 8,144.5 |
| PPE | 2,070.0 | 40% | 828.0 |
| Gentiva interest | 900.0 | 80% | 720.0 |
| Other long-term assets | 3,832.0 | 50% | 1,916.0 |
| Goodwill | 10,547.0 | 0% | — |
| **Recoverable assets** |  |  | **37,191.3** |
| Operating and policyholder liabilities, post-JV adjustment |  | 100% | (24,948.0) |
| Post-tender debt |  | 100% | (10,937.5) |
| Assumed regulatory/legal shock |  | Judgment | (5,000.0) |
| Restructuring and wind-down costs |  | Judgment | (2,000.0) |
| **Unfloored common equity** |  |  | **(5,694.3)** |
| **Unfloored value per share** |  |  | **($46.74)** |
| **Floored value per share** |  |  | **$0.00** |

Asset and liability starting values come from Humana’s September 30 balance sheet, adjusted for subsequent disclosed transactions. The filing reports a $1.2 billion legacy clinic-JV net put liability expected to reverse and an estimated $255 million new option liability; the model therefore reduces operating liabilities by approximately $945 million. [Humana, Q3 2026 Form 10-Q, balance sheet pp. 3–5 and fair-value Note 5 pp. 17–19](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved 2026-11-24. **[S/D/J]**

## Material assumptions

| Assumption | Value | Outcomes | Evidence and treatment |
|---|---|---|---|
| Period-1 construction | 37/365 FY2026 plus 328/365 FY2027 | O1–O3 | FY2026 segment guidance is $155bn Insurance, $25bn CenterWell and $160bn consolidated. Period 1 is therefore not a TTM extrapolation. [Humana Q3 release, guidance p. 13](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), retrieved 2026-11-24. **[S/D]** |
| FY2027 revenue starting points | O1: Insurance $158.1bn, CenterWell $27.5bn; O2: $153.45bn/$26.5bn; O3: $147.25bn/$25.5bn | Respective outcomes | **[J]** based on the weigh-stage retention, exit and CenterWell assumptions. Management had not disclosed final 2027 enrollment or revenue guidance as of the valuation date. |
| Revenue fade | P10 consolidated growth approximately 5.0% O1, 4.0% O2 and 2.9% O3 | O1–O3 | **[J]**. Each is within two percentage points of `g=3.5%`; O1 retains above-economy growth because the integrated moat survives, while O3 merely converges from contraction. |
| CenterWell eliminations | 72.0% of segment revenue by P10 O1, 77.4% O2, 81.5% O3 | O1–O3 | CenterWell’s nine-month 2026 intersegment revenue was $15.167bn of $20.047bn. [Humana Q3 detailed schedules S-9](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), retrieved 2026-11-24. Forecast ratios are **[J]**. |
| Operating margin paths | P10: 4.45% O1, 3.35% O2, 1.44% O3 | O1–O3 | O2 translates after interest into approximately a 3.0% pre-tax margin, consistent with management’s 2028 sustainable target. O1’s peak fades toward the 4.2% consolidated margin UnitedHealth reported in 2025; O3 remains near Humana’s 1.54% TTM baseline. [UnitedHealth, 2025 Form 10-K, segment table p. 29](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm), retrieved 2026-11-24. **[S/D/J]** |
| SBC | 0.15% of revenue, always expensed and never added back | O1–O3 | TTM SBC was $231m on $154.185bn revenue, approximately 0.15%. **[D/J]** |
| D&A | O1 0.50%→0.60%; O2 0.50%→0.45%; O3 0.50%→0.40% of revenue | O1–O3 | TTM D&A was $763m, or 0.49% of revenue. FY2023–FY2025 ranged from approximately 0.64% to 0.86%. **[S/D/J]** |
| Capex | O1 0.55%→0.60%, peaking at 0.70%; O2 0.42%→0.45%; O3 0.35%→0.40% | O1–O3 | TTM capex was $592m, 0.38% of revenue; FY2023–FY2025 ranged from 0.42% to 0.94%. O1 reinvests more in integrated care. **[S/D/J]** |
| Other reinvestment | O1 0.30%→0.10%; O2 0.10%→0.05%; O3 0.20%→0.10% of revenue | O1–O3 | Acquisition spending was $1.083bn TTM but was dominated by the $908m MaxHealth acquisition and is not treated as a recurring run rate. [Humana Q3 2026 10-Q, acquisitions and investing cash flow](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved 2026-11-24. **[S/J]** |
| Working-capital ratio | O1 9.7%→9.0%; O2 9.8%→9.7%; O3 10.2%→11.5% | O1–O3 | The ratio includes required cash and investments net of benefits payable and other operating liabilities. The higher O3 ratio represents additional reserves and trapped capital. Historical cash working capital was too volatile to extrapolate directly. **[D/J]** |
| Taxes | 25.5% P1 fading to 24.5%; no tax refund on losses; NOL carried forward | O1–O3 | Humana guided to approximately 25.5% for 2026; the nine-month effective rate was 24.8%. The federal statutory rate is 21%, with state and other items above it. FY2025’s 17.4% rate included a disposition-related tax benefit. [Humana Q3 release p. 13](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm); [Humana 2025 10-K, Note 12 pp. 95–96](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), retrieved 2026-11-24. **[S/J]** |
| Debt cost | 6.00% O1, 6.25% O2, 7.50% O3, charged on opening debt | O1–O3 | Nine-month 2026 interest was $607m and increased with financing costs and higher average balances. Rates are **[J]**, with O3 incorporating a weaker credit profile. Existing debt is refinanced rather than repaid at contractual maturity. |
| Debt tender | $1,566.482m principal retired for $1,499.994m before accrued coupons and fees | O1–O4 | Tender settled November 18, before valuation. It reduces opening debt and cash and is not period-1 cash flow. [Humana, November 16, 2026 final tender results, table and settlement paragraph](https://humana.gcs-web.com/news-releases/news-release-details/humana-announces-final-results-offers-purchase-cash-certain-its), retrieved 2026-11-24. **[S/D]** |
| Net borrowing | `L × net investment`, including repayment when net investment is negative | O1–O3 | `L=39.831804%` uses reported debt divided by debt plus book equity. Humana’s reported 40.9% capitalization ratio uses a different company convention. **[D]** |
| Excess assets | $900m Gentiva interest; no excess parent cash | O1–O3 | The signed sale values Gentiva at approximately $900m and was still expected to close in Q4. No tax terms were disclosed; using gross value is a limitation. [Humana, “Agreement to Divest Minority Interest in Gentiva,” June 10, 2026, first paragraph](https://humana.gcs-web.com/static-files/2ef560fc-8ccf-4f8c-b943-07501ce422cd); [Q3 prepared remarks p. 5](https://humana.gcs-web.com/static-files/87a928cc-8abf-4636-9e85-370745b2ac58), retrieved 2026-11-24. **[S/J]** |
| Terminal growth | `g=3.50%` | O1–O3 | CBO projects 3.5% average nominal GDP growth in 2045–2054. [CBO, *Long-Term Budget Outlook: 2025 to 2055*, nominal GDP section](https://www.cbo.gov/publication/61270), retrieved 2026-11-24. **[S/J]** |
| Humana past ROIC | 5.82% TTM | All | `(TTM OI $2,381m × (1−24.8%)) / average invested capital $30,749m`. It includes goodwill and regulated investments and is therefore conservative relative to returns excluding goodwill. **[D]** |
| Terminal `R` | 14.00% O1; 10.50% O2; 9.33% O3 | Respective outcomes | UnitedHealth’s FY2024 operating income, 24.1% tax rate, debt and equity produce approximately 14.0% ending-capital ROIC. O1 uses that benchmark; O2 uses a lower **[J]** return for its narrower scale/regulatory moat; O3 has no moat and therefore `R=r`. [UnitedHealth 2025 10-K, statements pp. 41–42, segment table p. 29 and tax Note](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm), retrieved 2026-11-24. |
| Ratio sensitivity | Freeze P5 operating margin, capex, D&A and WC ratios through P10 | O1–O3 | Period 5 is the model’s pre-fade year. Revenue, taxes and other reinvestment remain on their base paths. **[J]** |
| O4 assessment and costs | $5.0bn shock plus $2.0bn restructuring costs | O4 | No filed claim quantifies this amount. Both are explicit **[J]** inputs; this is the largest limitation in O4. |

### Liability classification

- Senior and subordinated notes are financing liabilities. Interest is charged on opening debt, and post-tender opening debt is $10,937.518 million. **[S/D]**
- Operating leases are operating liabilities because the facilities and equipment are used continuously in service delivery; rent remains in operating costs, and neither the right-of-use asset nor liability is added to financing debt. Humana reported $544 million of lease liabilities at year-end 2025. [Humana 2025 10-K, Note 10, pp. 92–93](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), retrieved 2026-11-24. **[S/J]**
- Benefits payable, trade payables, unearned revenue, rebate settlements, book overdrafts and other ordinary liabilities are operating and netted against the related operating assets. **[J]**
- CMS contract deposits, securities-lending collateral and the $100 million FHLB advance are operating funding tied to corresponding assets, not general financing debt. CMS bears the GLP-1 Bridge drug-cost risk, and the FHLB advance is collateralized by marketable securities. [Humana Q3 2026 10-Q, Notes 1 and 12 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved 2026-11-24. **[S/J]**
- The legacy CenterWell JV put liability was financing-like but was extinguished before valuation. The replacement arrangement has no investor put; future clinic purchases are at Humana’s election and are modeled as other reinvestment when assumed, not debt. **[S/J]**
- Humana’s 2025 10-K and Q3 2026 10-Q disclose no material pension liability; none is separately modeled. **[S]**

### Normalization and limitations

The model excludes the volatile WCAS put/call remeasurement, impairments and identified value-creation charges from normalized future income. It does not add SBC back. Favorable reserve development is not separately removed because it has occurred repeatedly and the forecast margins are set on a normalized total basis.

Regulated investments remain operating assets because they support policy and solvency liabilities; related investment income remains in segment and consolidated revenue. The only excess asset is Gentiva. Humana said its sale should not materially affect 2026 earnings, so no material Gentiva earnings were removed.

The November tender calculation excludes accrued coupon payments and fees, which were not quantified in the final-results announcement. The $945 million post-quarter JV liability reduction is also approximate. Neither affects forecast owner cash flow, but both affect the opening balance-sheet presentation.

Terminal value contributes 57.8% of O1 equity and 52.5% of O2 equity. O3’s positive value depends entirely on terminal recovery and the Gentiva asset because explicit-period PV is negative. Final 2027 enrollment, cohort medical costs, Gentiva tax leakage and any quantified RADV demand would materially change the result.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 4.45% | UnitedHealth consolidated margin was 4.2% in 2025 and 8.1% in 2024 | Integrated-care strategic position plus local scale and Medicare know-how | 14.00% | Derived UnitedHealth FY2024 after-tax ROIC of approximately 14.0% |
| O2 | 3.35% | Produces approximately 3.0% pre-tax margin after interest, matching Humana’s stated sustainable target | Local cost and scale, regulatory infrastructure and Medicare operating know-how; no integrated-care moat | 10.50% | Judgment below UnitedHealth’s 14.0% benchmark but above `r` for the narrower surviving moat |
| O3 | 1.44% | Humana TTM operating margin was 1.54% | None | 9.33% | None; set equal to `r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $852.37 | $600.21 | $640.93 | $851.64 |
| O2 | $531.41 | $383.87 | $395.64 | $541.92 |
| O3 | $27.90 | $12.62 | $2.56 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Compounding | 0.25 | $704.87 |
| O2 | Insurance Repair | 0.40 | $445.31 |
| O3 | Structural Squeeze | 0.30 | $19.26 |
| O4 | Capital Restructuring | 0.05 | $0.00 |
| **Probability-weighted finding** |  | **1.00** | **$360.12** |