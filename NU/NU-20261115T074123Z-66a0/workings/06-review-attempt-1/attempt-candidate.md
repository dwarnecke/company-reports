# NU — Review

## Review conclusion

The corrected model passes the final review. Independent recomputation reproduced all five outcomes changed by Refute, including timing, discounting, terminal value, financing adjustments, and per-share value. Compare made no outcome or valuation change requiring another DCF schedule.

No arithmetic, transcription, formula, outcome-table, change-log, or JSON error requires correction. Accordingly, this stage adds no ledger findings and makes no changes to probabilities or fair values.

All schedules are in USD millions except per-share amounts. Period 1 covers November 16, 2026 through November 15, 2027; subsequent periods end each November 15.

The executable review is [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/NU/NU-20261115T074123Z-66a0/workings/06-review-final.ps1).

## Constants and touched baseline

| Input | Reviewed value | Review result |
|---|---:|---|
| Equity hurdle, `r` | 9.56% | Reproduced |
| Terminal growth, `g` | 3.50% | Reproduced |
| Diluted shares | 4,884.941315 million | Reproduced |
| TTM revenue | $20,987.405 million | Unchanged |
| Opening operating invested capital | $14,342.624 million | Reproduced |
| Explicit debt after R1 | $0 | Reproduced |
| Financing share, `L` | 0% | Reproduced |
| Excess assets | $0 | Unchanged |
| Terminal discount factor | 0.401309799 | Reproduced |

## Applied-finding source audit

- **R1—funding reclassification:** confirmed. The September 30, 2026 interim filing reports $4,980.122 million of borrowings, comprising $3,081.238 million of Nu Financeira financial bills and a $1,898.884 million margin facility secured by government and sovereign securities. It also says Nu Holdings does not guarantee those obligations and reports no restrictive covenants. This supports the operating-funding treatment and `L = 0`. [Nu Holdings, Q3 2026 interim financial statements, Note 17, pp. F-51–F-52](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm), previously retrieved November 15, 2026.
- **R2—customer-activity definitions:** confirmed. The model’s disclosed MAU expansion of 4.8–10.0% and 9.5–16.3% across O1–O4 exactly reproduces the correction from 30-day activity to the 90-day active-customer definition, with the required ten-percentage-point primary-banking threshold.
- **R3—terminal competitive returns:** confirmed. Nu’s 2025 Form 20-F says competitors can develop similar technology independently, duplicate services, or design around intellectual property, and identifies open-finance rules as an erosion channel. The O5 terminal fade to `RONIC = r` therefore remains supported. [Nu Holdings, 2025 Form 20-F, “Intellectual Property” and “Competition”](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm), previously retrieved November 15, 2026.
- **R4—terminal interest convention:** confirmed. At `L = 0`, O1–O4 terminal net income now equals terminal NOPAT exactly.
- **C1—consensus diagnostic:** confirmed as a diagnostic with no DCF effect. Reapplying the recorded outside snapshot gives 2026 revenue of $22,512.539 million and net income of $4,244.326 million. The nine-month filed net income input is $3,023.091 million. The outside page was unavailable during this re-open attempt, but its exact retrieved snapshot remains recorded in the Compare report and calculation script; C1 did not alter an outcome, probability, or value. [Nu Holdings, Q3 2026 interim financial statements, income statement and EPS tables](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm), previously retrieved November 15, 2026.

## Recomputed changed schedules

### O1 — Global platform

| Period end | Revenue | Net income | D&A | Capex | Other reinvestment | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 25,604.634 | 4,992.904 | 179.232 | 640.116 | 1,536.278 | 2,995.742 | 2,734.339 |
| 2028-11-15 | 30,725.561 | 6,145.112 | 215.079 | 768.139 | 1,843.534 | 3,748.518 | 3,122.882 |
| 2029-11-15 | 36,256.162 | 7,432.513 | 253.793 | 906.404 | 2,175.370 | 4,604.533 | 3,501.301 |
| 2030-11-15 | 42,782.271 | 8,984.277 | 299.476 | 1,069.557 | 2,566.936 | 5,647.260 | 3,919.491 |
| 2031-11-15 | 50,483.080 | 10,853.862 | 353.382 | 1,262.077 | 3,028.985 | 6,916.182 | 4,381.333 |
| 2032-11-15 | 57,045.880 | 12,550.094 | 399.321 | 1,312.055 | 3,137.523 | 8,499.836 | 4,914.716 |
| 2033-11-15 | 63,320.927 | 14,057.246 | 430.582 | 1,329.739 | 3,166.046 | 9,992.042 | 5,273.393 |
| 2034-11-15 | 69,019.810 | 15,391.418 | 462.433 | 1,311.376 | 3,105.891 | 11,436.583 | 5,509.093 |
| 2035-11-15 | 73,851.197 | 16,542.668 | 487.418 | 1,329.322 | 2,954.048 | 12,746.717 | 5,604.413 |
| 2036-11-15 | 77,691.459 | 17,480.578 | 504.994 | 1,398.446 | 2,719.201 | 13,867.926 | 5,565.334 |

Terminal revenue is $80,410.660 million; terminal net income/NOPAT is $18,092.399 million; terminal owner cash flow is $14,353.303 million. Explicit present value is $44,526.295 million and terminal present value is $95,051.503 million, producing equity value of $139,577.799 million and **$28.573075844 per share**. This reproduces the earlier $28.57.

### O2 — Regional leader

| Period end | Revenue | Net income | D&A | Capex | Other reinvestment | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 24,555.264 | 4,911.053 | 171.887 | 540.216 | 1,227.763 | 3,314.961 | 3,025.703 |
| 2028-11-15 | 28,484.106 | 5,839.242 | 199.389 | 626.650 | 1,424.205 | 3,987.775 | 3,322.206 |
| 2029-11-15 | 32,756.722 | 6,813.398 | 229.297 | 720.648 | 1,637.836 | 4,684.211 | 3,561.889 |
| 2030-11-15 | 37,342.663 | 7,841.959 | 261.399 | 821.539 | 1,867.133 | 5,414.686 | 3,758.073 |
| 2031-11-15 | 42,570.636 | 9,024.975 | 297.994 | 936.554 | 1,915.679 | 6,470.737 | 4,099.148 |
| 2032-11-15 | 47,253.406 | 10,112.229 | 321.323 | 945.068 | 1,890.136 | 7,598.348 | 4,393.463 |
| 2033-11-15 | 51,506.212 | 11,073.836 | 345.092 | 978.618 | 1,802.717 | 8,637.592 | 4,558.569 |
| 2034-11-15 | 55,111.647 | 11,904.116 | 363.737 | 992.010 | 1,653.349 | 9,622.494 | 4,635.232 |
| 2035-11-15 | 58,142.788 | 12,558.842 | 377.928 | 988.427 | 1,627.998 | 10,320.345 | 4,537.598 |
| 2036-11-15 | 60,933.642 | 13,161.667 | 396.069 | 1,035.872 | 1,523.341 | 10,998.522 | 4,413.815 |

Terminal revenue is $63,066.319 million and terminal owner cash flow is $11,383.471 million. Explicit present value is $40,305.696 million and terminal present value is $75,384.460 million, producing equity value of $115,690.156 million and **$23.683018679 per share**. This reproduces the earlier $23.68.

### O3 — Brazil franchise

| Period end | Revenue | Net income | D&A | Capex | Other reinvestment | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 23,505.894 | 4,466.120 | 164.541 | 423.106 | 705.177 | 3,502.378 | 3,196.767 |
| 2028-11-15 | 26,091.542 | 5,009.576 | 182.641 | 469.648 | 782.746 | 3,939.823 | 3,282.257 |
| 2029-11-15 | 28,700.696 | 5,539.234 | 200.905 | 516.613 | 861.021 | 4,362.506 | 3,317.263 |
| 2030-11-15 | 31,283.759 | 6,069.049 | 218.986 | 563.108 | 938.513 | 4,786.415 | 3,322.020 |
| 2031-11-15 | 33,786.459 | 6,554.573 | 236.505 | 608.156 | 1,013.594 | 5,169.328 | 3,274.719 |
| 2032-11-15 | 36,151.512 | 6,977.242 | 245.830 | 614.576 | 1,012.242 | 5,596.254 | 3,235.827 |
| 2033-11-15 | 38,320.602 | 7,357.556 | 256.748 | 613.130 | 958.015 | 6,043.159 | 3,189.333 |
| 2034-11-15 | 40,428.235 | 7,721.793 | 266.826 | 606.424 | 929.849 | 6,452.346 | 3,108.147 |
| 2035-11-15 | 42,449.647 | 8,065.433 | 275.923 | 636.745 | 891.443 | 6,813.168 | 2,995.580 |
| 2036-11-15 | 44,444.781 | 8,444.508 | 288.891 | 666.672 | 888.896 | 7,177.832 | 2,880.534 |

Terminal revenue is $46,000.348 million and terminal owner cash flow is $7,429.056 million. Explicit present value is $31,802.447 million and terminal present value is $49,197.245 million, producing equity value of $80,999.692 million and **$16.581507768 per share**. This reproduces the earlier $16.58.

### O4 — Regulated utility

| Period end | Revenue | Net income | D&A | Capex | Other reinvestment | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 21,197.279 | 847.891 | 148.381 | 317.959 | 105.986 | 572.327 | 522.386 |
| 2028-11-15 | 21,197.279 | 635.918 | 148.381 | 317.959 | 52.993 | 413.347 | 344.358 |
| 2029-11-15 | 21,621.225 | 1,081.061 | 151.349 | 324.318 | 108.106 | 799.985 | 608.311 |
| 2030-11-15 | 22,918.498 | 1,833.480 | 160.429 | 343.777 | 229.185 | 1,420.947 | 986.211 |
| 2031-11-15 | 24,751.978 | 2,475.198 | 173.264 | 371.280 | 371.280 | 1,905.902 | 1,207.370 |
| 2032-11-15 | 26,979.656 | 2,967.762 | 183.462 | 404.695 | 485.634 | 2,260.895 | 1,307.279 |
| 2033-11-15 | 29,138.028 | 3,496.563 | 195.225 | 437.070 | 582.761 | 2,671.957 | 1,410.150 |
| 2034-11-15 | 31,177.690 | 3,897.211 | 205.773 | 467.665 | 623.554 | 3,011.765 | 1,450.791 |
| 2035-11-15 | 32,892.463 | 4,276.020 | 213.801 | 493.387 | 657.849 | 3,338.585 | 1,467.892 |
| 2036-11-15 | 34,471.302 | 4,481.269 | 224.063 | 517.070 | 689.426 | 3,498.837 | 1,404.118 |

Terminal revenue is $35,677.797 million and terminal owner cash flow is $3,621.296 million. Explicit present value is $10,708.868 million and terminal present value is $23,981.217 million, producing equity value of $34,690.084 million and **$7.101433180 per share**. This reproduces the earlier $7.10.

### O5 — Credit retrenchment

| Period end | Revenue | Net income | D&A | Capex | Other reinvestment | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 22,036.775 | 2,644.413 | 154.257 | 396.662 | 440.736 | 1,961.273 | 1,790.136 |
| 2028-11-15 | 23,138.614 | 2,660.941 | 161.970 | 416.495 | 462.772 | 1,943.644 | 1,619.245 |
| 2029-11-15 | 24,179.852 | 2,659.784 | 169.259 | 435.237 | 435.237 | 1,958.568 | 1,489.301 |
| 2030-11-15 | 25,147.046 | 2,640.440 | 176.029 | 452.647 | 377.206 | 1,986.617 | 1,378.815 |
| 2031-11-15 | 26,027.192 | 2,602.719 | 182.190 | 468.489 | 338.354 | 1,978.067 | 1,253.086 |
| 2032-11-15 | 26,860.062 | 2,551.706 | 182.648 | 429.761 | 410.689 | 1,893.904 | 1,095.080 |
| 2033-11-15 | 27,719.584 | 2,550.202 | 185.721 | 415.794 | 487.308 | 1,832.821 | 967.288 |
| 2034-11-15 | 28,689.770 | 2,582.079 | 189.352 | 430.347 | 570.062 | 1,771.023 | 853.116 |
| 2035-11-15 | 29,837.361 | 2,685.362 | 193.943 | 447.560 | 661.191 | 1,770.554 | 778.468 |
| 2036-11-15 | 31,180.042 | 2,806.204 | 202.670 | 467.701 | 762.346 | 1,778.828 | 713.861 |

Terminal revenue is $32,271.343 million; terminal reinvestment is $1,063.334 million; terminal owner cash flow is $1,841.087 million. The terminal return on new capital is `3.50% / 36.61% = 9.56%`, equal to `r`. Explicit present value is $11,938.397 million and terminal present value is $12,192.182 million, producing equity value of $24,130.578 million and **$4.939788802 per share**. This reproduces the earlier $4.94.

O6, Funding break, was not changed by Refute or Compare and therefore is not reprinted. Its reviewed six-month revenue is $10,493.703 million; unfloored common value is −$1.183715069 per share and the required equity floor remains **$0.00**.

## Sequential change-log check

| Finding | Outcome | Before | After | Exact effect |
|---|---|---:|---:|---:|
| R1 | O1 | $30.239619 | $27.912661 | −$2.326958 |
| R1 | O2 | $24.989987 | $23.499816 | −$1.490171 |
| R1 | O3 | $17.596060 | $16.729557 | −$0.866503 |
| R1 | O4 | $7.565894 | $7.037287 | −$0.528607 |
| R1 | O5 | $5.932110 | $5.451445 | −$0.480665 |
| R2 | O1 | $27.912661 | $28.573076 | +$0.660415 |
| R2 | O2 | $23.499816 | $23.683019 | +$0.183202 |
| R2 | O3 | $16.729557 | $16.581508 | −$0.148049 |
| R2 | O4 | $7.037287 | $7.101433 | +$0.064146 |
| R3 | O5 | $5.451445 | $4.939789 | −$0.511656 |

The exact weighted sequence is:

- Original model: $18.090605
- After R1: $17.025713
- After R2: $17.074811
- After R3: $17.033878

These reproduce the previously reported rounded changes of $18.09 → $17.03 → $17.07 → $17.03. R4 had no value effect, and C1 was a consensus diagnostic with no DCF effect.

## Final consistency checks

- Probabilities total exactly **1.0000000000**.
- Every outcome has an ID, name, probability, and per-share value.
- Each value-changing outcome appears in the prior change logs.
- Exact weighted value is **$17.033878123**, rounding to $17.03.
- Weighting the displayed two-decimal outcome values gives **$17.0320**, also rounding to $17.03.
- The final JSON parses as a six-element bare array, contains exactly `name`, `probability`, and `fair_value`, and matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Global platform | 0.08 | $28.57 |
| O2 | Regional leader | 0.24 | $23.68 |
| O3 | Brazil franchise | 0.36 | $16.58 |
| O4 | Regulated utility | 0.17 | $7.10 |
| O5 | Credit retrenchment | 0.13 | $4.94 |
| O6 | Funding break | 0.02 | $0.00 |

**Weighted fair value: $17.03 per share**

## Ledger

No review-stage error required correction, and no larger unsupported problem was identified. Accordingly, the ledger has no rows.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name":"Global platform","probability":0.08,"fair_value":28.57},
  {"name":"Regional leader","probability":0.24,"fair_value":23.68},
  {"name":"Brazil franchise","probability":0.36,"fair_value":16.58},
  {"name":"Regulated utility","probability":0.17,"fair_value":7.10},
  {"name":"Credit retrenchment","probability":0.13,"fair_value":4.94},
  {"name":"Funding break","probability":0.02,"fair_value":0.00}
]
```