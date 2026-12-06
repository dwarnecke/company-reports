# JNJ — Review

The corrected weighted fair value is **$130.01 per share**. Two small corrections were applied:

- **V1:** periods measured from the November 9, 2026 valuation date must end on November 9, not November 8. Period 1 therefore includes `55/98` of Q4 2026 plus `310/364` of fiscal 2027, rather than `309/364`.
- **V2:** Treasury has now published its November 9 row. The applicable 10-year yield is **4.88%**, not the previously used November 6 value of 4.86%; the one-month rate used to remove excess-asset income is correspondingly **4.04%**, not 4.02%.

No outcome, probability, operating mechanism or partition threshold changed.

Constants — `r = 9.2900% = 4.8800%` Treasury 10-year par yield dated 2026-11-09 `+ 4.4100%` Damodaran trailing-12-month adjusted-payout ERP dated 2026-11-01; valuation date `2026-11-09`; diluted shares `2,446.310266 million`; excess assets `$6,052 million`; `L = 37.169519% = $44,651 million debt / $120,128 million invested capital`. Schedules are USD millions except per-share amounts.

`[F]` means sourced fact, `[D]` derived amount and `[J]` judgment. Sources were re-opened on November 9, 2026 at approximately 15:00 CST.

## Source and applied-change verification

- **Rate:** Treasury’s November 9 row reports 4.04% at one month and 4.88% at ten years `[F]`; Damodaran reports a 4.41% November 1 trailing-12-month adjusted-payout ERP `[F]`. Therefore `r = 0.0488 + 0.0441 = 0.0929` `[D]`. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 9, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, *Equity Risk Premiums*, November 1, 2026 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- **R1 interest correction:** JNJ reported `$634 million` interest income and `$770 million` interest expense for 9M 2026, while management guided to `$150–$200 million` full-year net interest expense `[F]`. Removing income on separately valued excess assets at 4.04% gives `$6,052 × 4.04% = $244.5008 million`; normalized P1 net interest is therefore `$175 + $244.5008 = $419.5008 million` `[D/J]`. [JNJ Q3 2026 Form 10-Q, Consolidated Statements of Earnings, p. 3](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm); [JNJ, *Q3 2026 CEO and CFO Prepared Remarks*, Full-Year 2026 Guidance](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks).
- **R2 talc schedule:** The latest talc reserve was approximately `$9.0 billion` present value and approximately half current `[F]`. JNJ previously disclosed `$11.6 billion` present value and `$13.5 billion` nominal `[F]`. The adopted `$4.5 billion` P1 plus `$0.75 billion` P2–P9 schedule—`$10.5 billion` nominal—is a disclosed estimate `[J]`, not a company payment forecast. [JNJ Q3 2026 Form 10-Q, Note 11, pp. 30–31](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm); [JNJ 2025 Form 10-K, Note 11, pp. 95–96](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm).
- **R3 O3 consistency:** Re-solving the late Innovative Medicine margin reduction at the final rates gives **0.632977 percentage points** `[D]`; O3’s P7–P10 owner-cash margin is exactly 15.000000%, so its path still passes O3.
- **R4 moat classification:** JNJ describes ATTUNE growth as benefiting from VELYS “pull through,” but does not identify exclusive channel access `[F]`. Retaining the earlier classification as switching costs rather than distribution control remains supported and has no valuation effect. [JNJ 2025 Form 10-K, MedTech MD&A, p. 26](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm).
- **C1 opioid payments:** JNJ disclosed approximately `$0.9 billion` remaining `[F]`, and the Janssen agreement provides for annual later-year payments `[F]`. The even `$180 million` P1–P5 allocation remains a timing judgment `[J]`; the `$900 million` total is sourced. [JNJ Q3 2026 Form 10-Q, Liquidity and Capital Resources, p. 51](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm); [Janssen Settlement Agreement, §V.D.3 and Exhibit M](https://nationalopioidsettlement.com/wp-content/uploads/2022/07/Janssen-agreement-03302022-FINAL2-Exhibit-G-as-of-7.20.22.pdf).

The TTM operating baseline was not touched by Refute, Compare or these review corrections. The combined reserved-liability cash schedule remains `$4.680 billion` in P1, `$0.930 billion` in P2–P5, `$0.750 billion` in P6–P9 and zero in P10. It is included in working-capital investment below.

## Independent recomputation

The independent old-timing rebuild reproduced every Compare value to six decimal places:

| Outcome | Compare value | Independent recomputation | Difference |
|---|---:|---:|---:|
| O1 | $179.012563 | $179.012563 | $0.000000 |
| O2 | $112.600688 | $112.600688 | $0.000000 |
| O3 | $68.669823 | $68.669823 | $0.000000 |
| O4 | $91.812140 | $91.812140 | $0.000000 |
| O5 | $0.000000 | $0.000000 | $0.000000 |

The decimal arithmetic check `100 / 1.10 = 90.90909090909090909090909091` passed. Maximum debt and invested-capital roll-forward discrepancies were below `$0.000000000000000000000005 million`, attributable only to decimal representation.

The owner-cash bridge in every period is:

`net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

## Changed schedules

### O1 — Portfolio Renewal

| P | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 107,921.60 | 23,398.48 | 8,633.73 | 6,259.45 | 5,195.20 | 5,396.08 | 3,054.22 | 18,235.70 | 1.09290000 | 16,685.61 |
| 2 | 2028-11-09 | 117,562.04 | 26,248.00 | 9,287.40 | 6,701.04 | 1,508.43 | 4,702.48 | 1,347.23 | 23,970.68 | 1.19443041 | 20,068.71 |
| 3 | 2029-11-09 | 128,098.63 | 29,747.23 | 9,991.69 | 7,173.52 | 1,562.20 | 4,483.45 | 1,199.64 | 27,719.39 | 1.30539300 | 21,234.52 |
| 4 | 2030-11-09 | 138,763.09 | 33,428.98 | 10,684.76 | 7,631.97 | 1,569.87 | 4,162.89 | 996.13 | 31,745.14 | 1.42666400 | 22,251.31 |
| 5 | 2031-11-09 | 149,009.20 | 37,136.28 | 11,324.70 | 8,046.50 | 1,544.77 | 4,097.75 | 878.81 | 35,650.77 | 1.55920109 | 22,864.77 |
| 6 | 2032-11-09 | 158,660.50 | 39,722.49 | 11,899.54 | 8,409.01 | 1,329.08 | 3,966.51 | 670.93 | 38,588.36 | 1.70405087 | 22,645.07 |
| 7 | 2033-11-09 | 167,620.14 | 40,901.38 | 12,571.51 | 8,716.25 | 1,287.58 | 3,771.45 | 447.43 | 40,145.04 | 1.86235720 | 21,556.04 |
| 8 | 2034-11-09 | 175,750.51 | 41,710.32 | 13,005.54 | 8,963.28 | 1,237.82 | 3,515.01 | 264.12 | 41,263.86 | 2.03537018 | 20,273.39 |
| 9 | 2035-11-09 | 182,651.45 | 42,130.32 | 13,516.21 | 9,132.57 | 1,164.06 | 3,653.03 | 161.11 | 41,857.98 | 2.22445607 | 18,817.18 |
| 10 | 2036-11-09 | 188,977.78 | 42,319.41 | 13,984.36 | 9,448.89 | 379.58 | 3,779.56 | (139.88) | 42,555.86 | 2.43110804 | 17,504.72 |

### O2 — Managed Transition

| P | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 105,611.93 | 21,347.96 | 8,448.95 | 5,808.66 | 5,056.62 | 4,752.54 | 2,664.63 | 16,843.74 | 1.09290000 | 15,411.97 |
| 2 | 2028-11-09 | 111,247.05 | 23,008.66 | 8,788.52 | 6,007.34 | 1,268.11 | 3,893.65 | 884.85 | 21,512.93 | 1.19443041 | 18,011.04 |
| 3 | 2029-11-09 | 116,463.36 | 24,243.27 | 9,084.14 | 6,172.56 | 1,242.98 | 3,493.90 | 678.45 | 23,096.42 | 1.30539300 | 17,693.08 |
| 4 | 2030-11-09 | 120,196.21 | 24,476.76 | 9,255.11 | 6,250.20 | 1,153.97 | 3,004.91 | 428.93 | 23,751.71 | 1.42666400 | 16,648.43 |
| 5 | 2031-11-09 | 120,104.79 | 23,098.40 | 9,127.96 | 6,125.34 | 924.51 | 2,702.36 | 232.03 | 22,706.18 | 1.55920109 | 14,562.70 |
| 6 | 2032-11-09 | 119,326.81 | 22,163.91 | 8,949.51 | 5,966.34 | 703.32 | 2,386.54 | 39.66 | 22,096.88 | 1.70405087 | 12,967.27 |
| 7 | 2033-11-09 | 121,677.28 | 22,801.87 | 9,004.12 | 5,962.19 | 891.03 | 2,190.19 | 14.60 | 22,777.18 | 1.86235720 | 12,230.30 |
| 8 | 2034-11-09 | 124,681.97 | 23,496.65 | 9,226.47 | 6,109.42 | 930.28 | 2,119.59 | (24.97) | 23,538.85 | 2.03537018 | 11,564.90 |
| 9 | 2035-11-09 | 128,152.65 | 24,097.89 | 9,355.14 | 6,151.33 | 958.24 | 2,050.44 | (72.53) | 24,220.49 | 2.22445607 | 10,888.28 |
| 10 | 2036-11-09 | 131,935.63 | 24,684.63 | 9,631.30 | 6,332.91 | 226.98 | 1,979.03 | (406.03) | 25,370.98 | 2.43110804 | 10,435.97 |

### O3 — Erosion Dominates

| P | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 103,136.19 | 18,912.58 | 8,250.89 | 4,950.54 | 4,908.07 | 3,609.77 | 1,939.31 | 15,634.42 | 1.09290000 | 14,305.44 |
| 2 | 2028-11-09 | 104,872.63 | 18,249.73 | 8,284.94 | 4,929.01 | 1,034.19 | 2,621.82 | 111.54 | 18,061.19 | 1.19443041 | 15,121.17 |
| 3 | 2029-11-09 | 104,089.79 | 16,744.27 | 8,119.00 | 4,788.13 | 883.03 | 2,081.80 | (136.06) | 16,974.26 | 1.30539300 | 13,003.18 |
| 4 | 2030-11-09 | 100,335.54 | 14,188.00 | 7,725.84 | 4,515.10 | 704.75 | 1,505.03 | (372.05) | 14,816.91 | 1.42666400 | 10,385.70 |
| 5 | 2031-11-09 | 96,469.02 | 12,477.54 | 7,235.18 | 4,244.64 | 698.01 | 1,205.86 | (403.91) | 13,160.30 | 1.55920109 | 8,440.41 |
| 6 | 2032-11-09 | 94,404.93 | 12,172.59 | 6,985.97 | 4,059.41 | 626.15 | 944.05 | (504.15) | 13,024.79 | 1.70405087 | 7,643.43 |
| 7 | 2033-11-09 | 93,785.67 | 12,352.93 | 6,846.35 | 3,939.00 | 712.84 | 750.29 | (536.81) | 13,260.35 | 1.86235720 | 7,120.20 |
| 8 | 2034-11-09 | 94,521.59 | 12,919.75 | 6,805.55 | 3,875.39 | 794.16 | 661.65 | (548.01) | 13,846.10 | 2.03537018 | 6,802.74 |
| 9 | 2035-11-09 | 95,842.13 | 13,732.65 | 6,804.79 | 3,833.69 | 829.23 | 575.05 | (582.38) | 14,717.09 | 2.22445607 | 6,616.04 |
| 10 | 2036-11-09 | 97,758.97 | 14,038.19 | 6,843.13 | 3,910.36 | 115.01 | 488.79 | (865.66) | 15,501.49 | 2.43110804 | 6,376.31 |

### O4 — Liability Constraint

| P | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 104,750.06 | 15,506.94 | 8,380.00 | 5,237.50 | 5,004.90 | 3,142.50 | 1,860.30 | 12,362.33 | 1.09290000 | 11,311.50 |
| 2 | 2028-11-09 | 109,291.75 | 14,997.65 | 8,634.05 | 5,246.00 | 1,202.50 | 2,185.84 | 0.11 | 14,997.47 | 1.19443041 | 12,556.17 |
| 3 | 2029-11-09 | 113,323.56 | 16,564.17 | 8,839.24 | 5,212.88 | 1,171.91 | 1,699.85 | (280.48) | 17,038.28 | 1.30539300 | 13,052.22 |
| 4 | 2030-11-09 | 115,874.18 | 18,063.80 | 8,922.31 | 5,098.46 | 1,083.04 | 1,158.74 | (588.05) | 19,057.82 | 1.42666400 | 13,358.31 |
| 5 | 2031-11-09 | 114,680.92 | 17,362.09 | 8,715.75 | 4,931.28 | 858.40 | 917.45 | (746.59) | 18,624.11 | 1.55920109 | 11,944.65 |
| 6 | 2032-11-09 | 114,173.82 | 19,230.02 | 8,563.04 | 4,795.30 | 719.57 | 799.22 | (835.92) | 20,643.04 | 1.70405087 | 12,114.10 |
| 7 | 2033-11-09 | 115,165.58 | 19,365.64 | 8,522.25 | 4,721.79 | 809.51 | 690.99 | (854.89) | 20,810.72 | 1.86235720 | 11,174.40 |
| 8 | 2034-11-09 | 117,265.69 | 20,017.16 | 8,560.40 | 4,690.63 | 876.01 | 703.59 | (851.24) | 21,456.09 | 2.03537018 | 10,541.61 |
| 9 | 2035-11-09 | 119,773.32 | 20,782.38 | 8,623.68 | 4,790.93 | 900.46 | 598.87 | (867.32) | 22,248.48 | 2.22445607 | 10,001.76 |
| 10 | 2036-11-09 | 122,709.48 | 21,338.64 | 8,712.37 | 4,908.38 | 176.17 | 613.55 | (1,120.39) | 23,232.53 | 2.43110804 | 9,556.35 |

### O5 — Financial Distress

Only the still-to-come P1 pre-event receipt is valued; post-event operations and excess assets are unavailable to common.

| P | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 91,448.59 | (20,045.23) | 7,315.89 | 2,286.21 | 4,206.82 | 0.00 | (305.85) | (19,528.22) | 1.09290000 | (17,868.26) |

The unfloored O5 value is `−$7.304168` per share; the common-equity floor produces **$0.00**.

## Terminal and valuation checks

| ID | Terminal revenue | Net income | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | Reinvestment rate | RONIC | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 194,647.11 | 43,619.66 | 14,403.89 | 9,732.36 | 340.16 | 18,275.11 | 13,943.74 | 5,182.82 | 34,858.74 | 32.2928% | 9.2900% | 554,193.02 |
| O2 | 135,893.70 | 25,460.75 | 9,920.24 | 6,522.90 | 237.48 | 12,273.19 | 9,113.34 | 3,387.38 | 19,734.79 | 35.8809% | 8.3610% | 313,748.72 |
| O3 | 99,714.15 | 14,359.31 | 6,979.99 | 3,988.57 | 117.31 | 7,049.95 | 4,175.84 | 1,552.14 | 11,735.61 | 28.7047% | 6.9675% | 160,982.30 |
| O4 | 125,777.21 | 21,922.03 | 8,930.18 | 5,031.09 | 184.06 | 11,527.64 | 7,812.61 | 2,903.91 | 17,013.33 | 35.8809% | 6.9675% | 250,564.55 |

| ID | Explicit PV | Terminal PV | Excess assets | Equity value | Per-share value |
|---|---:|---:|---:|---:|---:|
| O1 | 203,901.32 | 227,959.03 | 6,052.00 | 437,912.34 | $179.009322 |
| O2 | 140,413.92 | 129,055.85 | 6,052.00 | 275,521.78 | $112.627487 |
| O3 | 95,814.62 | 66,217.66 | 6,052.00 | 168,084.29 | $68.709310 |
| O4 | 115,611.07 | 103,065.99 | 6,052.00 | 224,729.06 | $91.864495 |
| O5 | (17,868.26) | 0.00 | 0.00 | (17,868.26) | **$0.000000 floored** |

## Partition and state checks

The ordered partition remains:

1. O5 if distress occurs.
2. Otherwise O4 if incremental liabilities beyond valuation-date reserves satisfy the capital-constraint test.
3. Otherwise O1 if all renewal, MedTech-platform and owner-cash tests pass.
4. Otherwise O3 if all sustained erosion tests pass.
5. Every residual future is O2.

| Forecast | Assigned | P5 incremental liability | P7–P10 MedTech margin | P7–P10 owner-cash margin | Key result |
|---|---|---:|---:|---:|---|
| O1 | O1 | 0 | 17.9858% | 23.216127% | Passes all O1 tests |
| O2 | O2 | 0 | 15.4246% | 18.931997% | Fails O1 and O3; residual |
| O3 | O3 | 0 | 11.0168% | 15.000000% | Passes O3 |
| O4 | O4 | 25,000 | 14.2213% | 18.468921% | O4 takes precedence |
| O5 | O5 | 30,000 | 6.9336% | 10.068452% | O5 takes precedence |

O5 and O4 precedence removes their potential overlap with operating outcomes. O1 and O3 require opposing replacement and owner-cash conditions. O2 receives the complete residual. The paths therefore remain mutually exclusive and jointly exhaustive.

The final JSON parses successfully, contains five unique IDs, uses numeric probabilities and fair values, matches the rounded table, and sums to probability `1.000`. Weighting the rounded JSON values gives `$130.01390`, which rounds to `$130.01`; weighting the unrounded model values gives `$130.0127678412`, also `$130.01`.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O1 | 36.0% → 36.0% | $179.01 → $179.52 |
| V1 | O2 | 46.0% → 46.0% | $112.60 → $112.92 |
| V1 | O3 | 10.0% → 10.0% | $68.67 → $68.86 |
| V1 | O4 | 7.5% → 7.5% | $91.81 → $92.09 |
| V1 | O5 | 0.5% → 0.5% | $0.00 → $0.00 |
| V2 | O1 | 36.0% → 36.0% | $179.52 → $179.01 |
| V2 | O2 | 46.0% → 46.0% | $112.92 → $112.63 |
| V2 | O3 | 10.0% → 10.0% | $68.86 → $68.71 |
| V2 | O4 | 7.5% → 7.5% | $92.09 → $91.86 |
| V2 | O5 | 0.5% → 0.5% | $0.00 → $0.00 |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Portfolio Renewal | 36.0% | **$179.01** |
| O2 | Managed Transition | 46.0% | **$112.63** |
| O3 | Erosion Dominates | 10.0% | **$68.71** |
| O4 | Liability Constraint | 7.5% | **$91.86** |
| O5 | Financial Distress | 0.5% | **$0.00** |

**Weighted fair value: $130.01 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The schedules ended on November 8, one day before each anniversary of the November 9 valuation date. Corrected P1 from `55/98 Q4 + 309/364 FY2027` to `55/98 + 310/364` and changed every period end to November 9. | Confirmed | Yes | O1 `+$0.50`; O2 `+$0.32`; O3 `+$0.19`; O4 `+$0.28`; O5 `$0.00`; weighted `+$0.37`, exact model effects |
| V2 | Assumption | Treasury’s newly available November 9 row reports 4.88% at ten years and 4.04% at one month, replacing the November 6 values of 4.86% and 4.02%. Updated `r` from 9.27% to 9.29% and normalized P1 net interest from `$418.2904m` to `$419.5008m`. | Confirmed | Yes | O1 `−$0.51`; O2 `−$0.29`; O3 `−$0.15`; O4 `−$0.23`; O5 `$0.00`; weighted `−$0.35`, exact model effects |

```json
[
  {
    "id": "O1",
    "name": "Portfolio Renewal",
    "description": "New protected medicines replace legacy erosion, at least two MedTech platforms scale, and the Orthopaedics separation is completed without a capital constraint.",
    "probability": 0.36,
    "fair_value": 179.01
  },
  {
    "id": "O2",
    "name": "Managed Transition",
    "description": "Product successes and failures offset, legacy erosion is substantially but incompletely replaced, and MedTech grows near procedure demand without major margin expansion.",
    "probability": 0.46,
    "fair_value": 112.63
  },
  {
    "id": "O3",
    "name": "Erosion Dominates",
    "description": "Patent and price erosion overwhelms new-product revenue while MedTech competition prevents recovery, but the company remains solvent.",
    "probability": 0.10,
    "fair_value": 68.71
  },
  {
    "id": "O4",
    "name": "Liability Constraint",
    "description": "Operations remain viable, but incremental legal, regulatory, or product liabilities force financing or capital-allocation constraints.",
    "probability": 0.075,
    "fair_value": 91.86
  },
  {
    "id": "O5",
    "name": "Financial Distress",
    "description": "A compound operating and liability shock causes default, coercive exchange, restructuring, bankruptcy, or liquidation.",
    "probability": 0.005,
    "fair_value": 0.00
  }
]
```