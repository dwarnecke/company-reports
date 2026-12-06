# The Boeing Company — Review stage

No further errors require correction. An independent implementation reproduced the Refute-stage changes, final outcome values, weighted value and JSON.

Calculations are in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/BA/BA-20261115T041736Z-7c06/workings/06-review-final.ps1).

## Final checks

- TTM baseline re-reproduced: revenue $94,913m; common net income $7,311m; D&A $2,289m; capex $3,996m; working-capital investment $(1,538)m; raw owner cash $(5,724)m.
- Period 1 remains November 15, 2026–November 14, 2027, following the 45-day balance-sheet stub.
- Discount rate remains 9.56%; shares remain 830.549940 million; excess assets remain $10,671 million.
- Probabilities sum to exactly `1.00`.
- Exact weighted value is `$74.65211573`; the weighted value calculated from the displayed cent-rounded outcomes is `$74.65310000`. Both round to **$74.65**.
- O1–O4 appear in the Refute change log with their before-and-after values. O5 was unchanged.
- Compare adopted no discrepancy and therefore required no change-log addition.
- The final JSON parses, contains exactly five objects and exactly the fields `name`, `probability` and `fair_value`, and matches the final table.

## Applied-finding verification

- **R1:** The recorded SEC Q3 10-Q, Notes 4 and 16, supports using the if-converted numerator with the preferred conversion shares. Independently reproduced effect: **+$0.34946955** for O1–O4; O5 remains floored at zero.
- **R2:** Independent terminal calculations again require `net investment = g × period-10 invested capital`. Effects reproduce as O1 **−$0.19948937**, O2 **−$0.31349611**, O3 **−$0.77589901** and O4 **−$0.80439520**.
- **R3:** Reclassification of customer advances changes no driver, forecast or valuation. The stated **$0** effect reproduces.
- **Compare stage:** No discrepancy was applied, so there is nothing numerical to recheck.

## Changed schedules

USD millions except per-share amounts. The terminal row is the steady-state year supporting the terminal value.

### O1 — Integrated recovery

| T | End | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 101,895.5 | 219.5 | 2,394.5 | 5,000.0 | 3,000.0 | 305.7 | 6,492.1 | 800.5 |
| 2 | 2028-11-14 | 112,782.2 | 2,140.7 | 2,537.6 | 4,100.0 | 500.0 | 338.3 | 2,636.7 | 2,376.7 |
| 3 | 2029-11-14 | 122,844.8 | 5,323.2 | 2,641.2 | 4,000.0 | (2,500.0) | 368.5 | (848.6) | 5,247.3 |
| 4 | 2030-11-14 | 129,371.9 | 7,708.9 | 2,652.1 | 4,200.0 | (2,000.0) | 388.1 | (70.3) | 7,702.6 |
| 5 | 2031-11-14 | 134,770.2 | 8,652.4 | 2,695.4 | 4,300.0 | (1,000.0) | 404.3 | 1,108.1 | 8,751.6 |
| 6 | 2032-11-14 | 139,564.0 | 8,739.9 | 2,791.3 | 4,400.0 | (500.0) | 418.7 | 1,677.5 | 8,890.0 |
| 7 | 2033-11-14 | 144,135.9 | 8,643.8 | 2,882.7 | 4,500.0 | (300.0) | 432.4 | 1,921.6 | 8,815.8 |
| 8 | 2034-11-14 | 148,075.4 | 8,386.0 | 2,961.5 | 4,600.0 | (200.0) | 444.2 | 2,067.7 | 8,571.0 |
| 9 | 2035-11-14 | 152,102.7 | 8,412.4 | 3,042.1 | 4,700.0 | (150.0) | 456.3 | 2,157.3 | 8,605.5 |
| 10 | 2036-11-14 | 156,219.7 | 8,568.0 | 3,124.4 | 4,800.0 | (100.0) | 468.7 | 2,245.2 | 8,768.9 |
| Terminal | 2037-11-14 | 160,906.3 | 8,812.6 | 3,218.1 | 4,668.4 | (127.2) | 482.7 | 1,983.2 | 8,990.0 |

Explicit PV $38,815.048m; terminal value $137,043.241m; terminal PV $54,996.795m; equity $104,482.843m; **$125.79959153 per share**.

### O2 — Defense drag

| T | End | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 101,215.5 | (458.8) | 2,378.6 | 5,000.0 | 3,000.0 | 404.9 | 6,618.5 | 133.4 |
| 2 | 2028-11-14 | 111,402.2 | 493.9 | 2,506.6 | 4,100.0 | 1,000.0 | 445.6 | 3,337.7 | 792.6 |
| 3 | 2029-11-14 | 121,444.8 | 3,223.2 | 2,611.1 | 4,000.0 | (1,500.0) | 485.8 | 411.5 | 3,260.0 |
| 4 | 2030-11-14 | 127,951.9 | 5,557.9 | 2,687.0 | 4,200.0 | (1,000.0) | 511.8 | 1,125.5 | 5,658.7 |
| 5 | 2031-11-14 | 133,330.2 | 5,930.2 | 2,799.9 | 4,300.0 | (500.0) | 533.3 | 1,684.1 | 6,080.9 |
| 6 | 2032-11-14 | 138,104.0 | 6,234.4 | 2,900.2 | 4,400.0 | (250.0) | 552.4 | 1,979.3 | 6,411.5 |
| 7 | 2033-11-14 | 142,285.9 | 6,302.9 | 2,988.0 | 4,500.0 | (150.0) | 569.1 | 2,120.9 | 6,492.7 |
| 8 | 2034-11-14 | 146,200.4 | 6,066.1 | 3,070.2 | 4,600.0 | (100.0) | 584.8 | 2,212.6 | 6,264.1 |
| 9 | 2035-11-14 | 150,202.7 | 6,163.5 | 3,154.3 | 4,700.0 | (75.0) | 600.8 | 2,275.1 | 6,367.1 |
| 10 | 2036-11-14 | 154,095.0 | 6,188.2 | 3,236.0 | 4,800.0 | (50.0) | 616.4 | 2,339.8 | 6,397.5 |
| Terminal | 2037-11-14 | 158,332.6 | 6,340.3 | 3,325.0 | 4,482.4 | (16.9) | 633.3 | 1,948.1 | 6,514.7 |

Explicit PV $26,558.626m; terminal value $95,663.061m; terminal PV $38,390.524m; equity $75,620.150m; **$91.04828767 per share**.

### O3 — Bottleneck plateau

| T | End | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 96,162.6 | (1,053.5) | 2,307.9 | 5,000.0 | 2,000.0 | 384.7 | 5,575.7 | (554.6) |
| 2 | 2028-11-14 | 100,324.6 | (247.4) | 2,407.8 | 4,200.0 | 1,500.0 | 401.3 | 4,056.5 | 115.5 |
| 3 | 2029-11-14 | 104,170.6 | 771.5 | 2,500.1 | 4,200.0 | 1,000.0 | 416.7 | 3,422.9 | 1,077.8 |
| 4 | 2030-11-14 | 107,653.3 | 1,278.6 | 2,583.7 | 4,300.0 | 750.0 | 430.6 | 3,181.6 | 1,563.3 |
| 5 | 2031-11-14 | 111,047.2 | 1,710.6 | 2,554.1 | 4,400.0 | 500.0 | 444.2 | 3,064.3 | 1,984.8 |
| 6 | 2032-11-14 | 113,857.3 | 1,781.5 | 2,618.7 | 4,500.0 | 400.0 | 455.4 | 3,005.7 | 2,050.4 |
| 7 | 2033-11-14 | 116,727.1 | 1,942.6 | 2,684.7 | 4,600.0 | 300.0 | 466.9 | 2,945.8 | 2,206.2 |
| 8 | 2034-11-14 | 119,324.8 | 2,054.9 | 2,744.5 | 4,700.0 | 250.0 | 477.3 | 2,946.5 | 2,318.5 |
| 9 | 2035-11-14 | 121,968.1 | 2,164.6 | 2,805.3 | 4,800.0 | 200.0 | 487.9 | 2,946.2 | 2,428.2 |
| 10 | 2036-11-14 | 124,448.6 | 2,352.6 | 2,862.3 | 4,900.0 | 150.0 | 497.8 | 2,949.4 | 2,616.5 |
| Terminal | 2037-11-14 | 126,937.6 | 2,335.8 | 2,919.6 | 3,762.7 | 118.7 | 507.8 | 1,614.0 | 2,480.2 |

Explicit PV $8,336.410m; terminal value $32,806.910m; terminal PV $13,165.734m; equity $32,173.145m; **$38.73715846 per share**.

### O4 — Quality relapse

| T | End | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 95,643.3 | (1,229.9) | 2,295.4 | 4,500.0 | 2,000.0 | 478.2 | 5,143.0 | (769.7) |
| 2 | 2028-11-14 | 84,000.0 | (3,859.9) | 2,184.0 | 4,200.0 | 5,000.0 | 420.0 | 8,166.8 | (3,129.1) |
| 3 | 2029-11-14 | 90,075.0 | (3,590.4) | 2,432.0 | 4,000.0 | 3,000.0 | 450.4 | 5,511.5 | (3,097.2) |
| 4 | 2030-11-14 | 96,689.8 | (2,043.1) | 2,513.9 | 4,100.0 | 1,000.0 | 483.4 | 3,371.2 | (1,741.5) |
| 5 | 2031-11-14 | 103,074.6 | (883.9) | 2,576.9 | 4,200.0 | 0.0 | 515.4 | 2,348.7 | (673.7) |
| 6 | 2032-11-14 | 107,266.5 | 212.4 | 2,681.7 | 4,300.0 | (500.0) | 536.3 | 1,817.3 | 375.0 |
| 7 | 2033-11-14 | 110,855.2 | 666.5 | 2,771.4 | 4,400.0 | (500.0) | 554.3 | 1,848.3 | 831.9 |
| 8 | 2034-11-14 | 113,857.3 | 906.8 | 2,846.4 | 4,500.0 | (250.0) | 569.3 | 2,166.7 | 1,100.7 |
| 9 | 2035-11-14 | 116,554.1 | 1,139.9 | 2,913.9 | 4,600.0 | 0.0 | 582.8 | 2,491.9 | 1,362.9 |
| 10 | 2036-11-14 | 118,974.4 | 1,059.8 | 2,974.4 | 4,700.0 | 100.0 | 594.9 | 2,658.4 | 1,297.6 |
| Terminal | 2037-11-14 | 120,759.0 | 1,003.8 | 3,019.0 | 3,405.1 | 131.0 | 603.8 | 1,231.2 | 1,114.0 |

Explicit PV $(4,993.860)m; terminal value $13,820.886m; terminal PV $5,546.457m; equity $11,223.597m; **$13.51345177 per share**.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | Integrated recovery | **33%** | **$125.80** |
| **O2** | Defense drag | **22%** | **$91.05** |
| **O3** | Bottleneck plateau | **30%** | **$38.74** |
| **O4** | Quality relapse | **11%** | **$13.51** |
| **O5** | Capital reset | **4%** | **$0.00** |

**Weighted fair value: $74.65 per share**

**Ledger:** No Review-stage errors or unsupported applied changes were found; no rows are added.

```json
[
  {"name": "Integrated recovery", "probability": 0.33, "fair_value": 125.80},
  {"name": "Defense drag", "probability": 0.22, "fair_value": 91.05},
  {"name": "Bottleneck plateau", "probability": 0.30, "fair_value": 38.74},
  {"name": "Quality relapse", "probability": 0.11, "fair_value": 13.51},
  {"name": "Capital reset", "probability": 0.04, "fair_value": 0.00}
]
```