The review reproduces all five outcome values. No outcome probability or per-share fair value changes. I fixed two final-output inconsistencies:

- Weighted value is **$87.23**, because the cent-rounded values in the final outcome table and JSON sum to `$87.2250`; the prior `$87.22` used hidden unrounded values.
- O5 is restored to **Capital Restructuring**. Compare renamed it “Refinancing Break” without a finding or change-log entry.

`[S]` denotes a sourced fact, `[D]` a derived figure and `[J]` a judgment. Sources were reopened November 15, 2026, 10:40–10:43 CST.

## Applied-finding verification

- **R1—mandatory-convertible treatment:** Q3 reports `10.253296m` preferred shares outstanding. Each mandatorily converts on May 1, 2028 into `0.9780–1.2224` Class A shares according to the contractual VWAP formula. The midpoint calculation remains `77.841368 + 10.253296 × 1.1002 = 89.1220442592m` diluted shares. [Shift4 Q3 2026 Form 10-Q, balance sheet and Note 6](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm); [Shift4, Series A Mandatory Convertible Preferred Stock Prospectus Supplement, “Mandatory Conversion,” pp. S-72–S-74](https://www.sec.gov/Archives/edgar/data/1794669/000119312525111674/d914743d424b5.htm). `[S/D/J]`
- **R2—TFS moat reclassification:** Global Blue states that merchant contracts are nonexclusive and average three years, while airport concessions typically last three years and are also nonexclusive. The earlier reclassification away from a structural moat remains supported. [Global Blue 2025 Form 20-F, Risk Factors, “competition” and “airport concessions”](https://www.sec.gov/Archives/edgar/data/1799983/000162828025029217/gb-20250331.htm). `[S]`
- **R3—withdrawal of balance-sheet ROIC:** Shift4 allocated `$1,083m` of Global Blue consideration to goodwill and `$2,098m` to acquired intangibles, and reports only one operating/reportable segment. Those facts continue to prevent a defensible standalone TFS balance-sheet ROIC calculation. [Shift4 2025 Form 10-K, Note 2 “Global Blue” and segment-reporting note](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm). `[S]`
- **C1—operating-cash interest:** Filed unrestricted cash was `$964m`, `$473m`, `$356m` and `$1,242m` at December 2025 and the next three quarter-ends. Shift4 reported `$20m` of nine-month interest income and said it primarily came from cash and equivalents. [Q1 2026 Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000020/four-20260331.htm); [Q2 2026 Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000045/four-20260630.htm); [Q3 2026 Form 10-Q, balance sheet, statement of operations and MD&A “Interest income”](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm). `[S]`

  - Average cash: `(964/2 + 473 + 356 + 1,242/2) / 3 = $644m`. `[D]`
  - Observed yield: `20 / (644 × 0.75) = 4.140786749%`. `[D]`
  - Interest on `$500m` operating cash: `$20.703933747m` annually before tax and NCI. `[D/J]`

- **C7—Bilt mapping:** Shift4 and Bilt confirm the alliance, but disclose no Shift4 revenue, volume, pricing, minimum commitment or exclusivity. Bilt lists Shift4 alongside Adyen, Clover/Fiserv and Verifone. Keeping it as a zero-value condition in O1/O2 remains supported. [Shift4, “Shift4 Joins the Bilt Neighborhood,” November 10, 2026](https://investors.shift4.com/news-events/press-releases/detail/311/shift4-joins-the-bilt-neighborhood-to-connect-payments-and-loyalty-through-bilt-neighborhood-os-for-sports-teams-and-merchants); [Bilt, “Introducing Bilt Neighborhood OS,” partner coalition](https://newsroom.biltrewards.com/introducing-bilt-neighborhood-os). `[S]`

## Recalculation basis

- Valuation date: November 15, 2026.
- `r = 5.15% Treasury + 4.41% ERP = 9.56%`. `[S/D]`
- Diluted shares: `89.1220442592m`. `[D/J]`
- Excess assets: `$742m`; TRA and contingent claims: `$227m` and `$15m`.
- Financing share: `L = 5,539 / 6,548 = 84.5907147221%`.
- Discounting: `PV_t = owner cash_t / 1.0956^t`; the period-10 factor is `2.4918404751`.
- Owner cash: common NI `+ D&A − capex − working-capital investment − other reinvestment + net borrowing`.
- Units below are USD millions except per-share amounts. GRLNF means gross revenue less network fees.
- The trailing baseline was not changed by Refute or Compare and therefore is not reprinted.

The calculations reproduce in [06-review-recompute.ps1](/C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261115T151639Z-696f/workings/06-review-recompute.ps1), SHA-256 `B17CAC09490342FEE1300D15F274C2F9F4F5213FFEA56151857EAA6A3FCB28BE`.

## Recomputed changed schedules

### O1 — Integrated Flywheel

| Period / end date | GRLNF | Gross revenue | Common NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 2,714.5 | 5,554.6 | 140.3 | 521.2 | 301.3 | 18.9 | 100.4 | (85.0) | 155.8 | 142.2 |
| 2 / 2028-11-15 | 3,019.7 | 6,172.2 | 296.2 | 513.3 | 332.2 | 18.5 | 108.7 | (45.6) | 304.5 | 253.7 |
| 3 / 2029-11-15 | 3,323.1 | 6,790.9 | 474.5 | 491.8 | 362.2 | 18.6 | 116.3 | 4.5 | 473.7 | 360.2 |
| 4 / 2030-11-15 | 3,623.7 | 7,403.6 | 634.1 | 463.8 | 391.4 | 18.4 | 123.2 | 58.5 | 623.5 | 432.7 |
| 5 / 2031-11-15 | 3,915.3 | 7,997.6 | 781.1 | 438.5 | 422.9 | 17.8 | 129.2 | 111.1 | 760.9 | 482.0 |
| 6 / 2032-11-15 | 4,229.4 | 8,638.3 | 908.9 | 422.9 | 456.8 | 19.2 | 135.3 | 159.4 | 879.9 | 508.8 |
| 7 / 2033-11-15 | 4,543.1 | 9,282.7 | 1,023.7 | 413.4 | 495.2 | 19.3 | 140.8 | 204.7 | 986.4 | 520.6 |
| 8 / 2034-11-15 | 4,852.6 | 9,923.9 | 1,136.6 | 407.6 | 528.9 | 19.2 | 145.6 | 242.0 | 1,092.5 | 526.3 |
| 9 / 2035-11-15 | 5,158.9 | 10,559.8 | 1,240.1 | 407.6 | 567.5 | 19.1 | 154.8 | 282.3 | 1,188.6 | 522.6 |
| 10 / 2036-11-15 | 5,453.3 | 11,178.3 | 1,333.3 | 409.0 | 599.9 | 18.6 | 163.6 | 315.5 | 1,275.8 | 512.0 |

### O2 — Federated Durability

| Period / end date | GRLNF | Gross revenue | Common NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 2,618.0 | 5,352.9 | 87.5 | 515.7 | 285.4 | 12.9 | 96.9 | (102.1) | 106.1 | 96.8 |
| 2 / 2028-11-15 | 2,795.0 | 5,735.0 | 199.4 | 491.9 | 307.4 | 11.5 | 103.4 | (58.9) | 210.1 | 175.1 |
| 3 / 2029-11-15 | 2,972.6 | 6,118.5 | 317.8 | 466.7 | 330.0 | 11.5 | 110.0 | (12.9) | 320.1 | 243.4 |
| 4 / 2030-11-15 | 3,146.9 | 6,497.3 | 405.4 | 440.6 | 352.5 | 11.4 | 119.6 | 36.2 | 398.8 | 276.8 |
| 5 / 2031-11-15 | 3,318.6 | 6,870.0 | 486.8 | 414.8 | 375.0 | 11.2 | 126.1 | 82.4 | 471.8 | 298.9 |
| 6 / 2032-11-15 | 3,485.3 | 7,221.3 | 553.2 | 393.8 | 397.3 | 10.5 | 135.9 | 126.8 | 530.1 | 306.5 |
| 7 / 2033-11-15 | 3,653.3 | 7,576.1 | 611.4 | 376.3 | 423.8 | 10.6 | 142.5 | 169.7 | 580.4 | 306.3 |
| 8 / 2034-11-15 | 3,818.5 | 7,925.7 | 667.4 | 362.8 | 446.8 | 10.5 | 152.7 | 209.1 | 629.3 | 303.2 |
| 9 / 2035-11-15 | 3,981.0 | 8,269.0 | 720.3 | 350.3 | 473.7 | 10.3 | 159.2 | 247.8 | 675.2 | 296.9 |
| 10 / 2036-11-15 | 4,136.0 | 8,595.5 | 762.3 | 343.3 | 496.3 | 9.8 | 165.4 | 277.7 | 711.7 | 285.6 |

### O3 — TFS Reset

| Period / end date | GRLNF | Gross revenue | Common NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 2,188.0 | 4,712.6 | (204.0) | 498.9 | 245.1 | (7.4) | 87.5 | (146.9) | (177.3) | (161.8) |
| 2 / 2028-11-15 | 2,297.4 | 4,948.2 | (79.1) | 471.0 | 261.9 | 8.2 | 94.2 | (90.2) | (62.7) | (52.2) |
| 3 / 2029-11-15 | 2,412.3 | 5,195.6 | 41.8 | 441.4 | 279.8 | 8.7 | 101.3 | (43.7) | 49.7 | 37.8 |
| 4 / 2030-11-15 | 2,532.9 | 5,455.4 | 120.3 | 415.4 | 298.9 | 9.1 | 108.9 | 1.3 | 120.1 | 83.3 |
| 5 / 2031-11-15 | 2,659.5 | 5,728.1 | 187.9 | 393.6 | 319.1 | 9.5 | 117.0 | 44.1 | 179.9 | 114.0 |
| 6 / 2032-11-15 | 2,762.9 | 5,954.2 | 248.6 | 367.5 | 337.1 | 7.9 | 124.3 | 86.2 | 232.9 | 134.6 |
| 7 / 2033-11-15 | 2,870.2 | 6,189.2 | 305.6 | 344.4 | 355.9 | 8.2 | 132.0 | 128.4 | 282.2 | 148.9 |
| 8 / 2034-11-15 | 2,981.8 | 6,433.5 | 368.8 | 322.0 | 375.7 | 8.6 | 140.1 | 171.2 | 337.6 | 162.6 |
| 9 / 2035-11-15 | 3,097.6 | 6,687.5 | 432.3 | 300.5 | 396.5 | 8.9 | 148.7 | 214.5 | 393.3 | 172.9 |
| 10 / 2036-11-15 | 3,218.0 | 6,951.4 | 477.2 | 289.6 | 418.3 | 9.2 | 160.9 | 252.8 | 431.2 | 173.0 |

### O4 — Core Erosion

| Period / end date | GRLNF | Gross revenue | Common NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 2,357.8 | 4,934.9 | (272.0) | 499.8 | 259.4 | 0.3 | 94.3 | (123.4) | (249.5) | (227.7) |
| 2 / 2028-11-15 | 2,382.2 | 5,010.9 | (178.4) | 464.5 | 266.8 | 2.3 | 97.7 | (82.7) | (163.3) | (136.1) |
| 3 / 2029-11-15 | 2,411.3 | 5,092.5 | (77.4) | 429.2 | 274.9 | 2.4 | 101.3 | (42.8) | (69.6) | (53.0) |
| 4 / 2030-11-15 | 2,442.8 | 5,177.7 | (10.9) | 398.2 | 283.4 | 2.6 | 105.0 | (6.1) | (9.8) | (6.8) |
| 5 / 2031-11-15 | 2,476.8 | 5,266.4 | 37.1 | 371.5 | 292.3 | 2.7 | 109.0 | 27.4 | 32.1 | 20.3 |
| 6 / 2032-11-15 | 2,520.5 | 5,371.5 | 86.5 | 347.8 | 302.5 | 3.2 | 113.4 | 60.2 | 75.5 | 43.6 |
| 7 / 2033-11-15 | 2,570.2 | 5,486.7 | 133.0 | 326.4 | 316.1 | 3.5 | 118.2 | 94.2 | 115.9 | 61.2 |
| 8 / 2034-11-15 | 2,623.3 | 5,609.8 | 184.5 | 306.9 | 327.9 | 3.7 | 123.3 | 125.2 | 161.7 | 77.9 |
| 9 / 2035-11-15 | 2,679.9 | 5,741.1 | 235.1 | 281.4 | 343.0 | 3.9 | 128.6 | 164.3 | 205.1 | 90.2 |
| 10 / 2036-11-15 | 2,741.7 | 5,879.4 | 274.8 | 260.5 | 356.4 | 4.1 | 137.1 | 200.6 | 238.2 | 95.6 |

### Terminal schedules

The terminal value separates the growing core stream from the fixed `$500m` operating-cash interest stream:

`PV terminal = core owner cash / (r − g) / DF10 + cash-interest common delta / r / DF10`.

| ID | Terminal GRLNF | Gross revenue | Common NI | D&A | Capex | WC | Other | Net investment | Net borrowing | Core owner cash | Cash-interest delta | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 5,671.5 | 11,625.4 | 1,383.4 | 425.4 | 623.9 | 13.4 | 170.1 | 382.1 | 323.2 | 1,309.3 | 15.2 | 9,514.1 |
| O2 | 4,301.5 | 8,939.3 | 790.9 | 357.0 | 516.2 | 10.3 | 172.1 | 341.5 | 288.9 | 723.0 | 15.2 | 5,282.6 |
| O3 | 3,330.6 | 7,194.7 | 491.3 | 299.8 | 433.0 | 8.5 | 166.5 | 308.3 | 260.8 | 428.6 | 15.2 | 2,901.9 |
| O4 | 2,824.0 | 6,055.8 | 281.3 | 268.3 | 367.1 | 5.3 | 141.2 | 245.3 | 207.5 | 228.3 | 15.2 | 1,460.2 |

### O5 — Capital Restructuring

| Period / end date | Owner cash | PV |
|---|---:|---:|
| 1 / 2027-11-15 | (399.9) | (365.0) |
| 2 / 2028-11-15 | (450.7) | (375.5) |
| 3 / 2029-11-15 | (486.2) | (369.7) |
| 4 / 2030-11-15 | (550.7) | (382.2) |
| 5 / 2031-11-15 | (615.2) | (389.7) |

O5’s reviewed PV is `($1,882.19m)`. After adding excess assets and subtracting the TRA and contingent claims, unfloored common equity is `($1,382.19m)`, or `($15.51)` per share. The common-equity floor therefore remains `$0.00`.

## Valuation recomputation

| Outcome | Compare value | Independently recomputed value | PV periods 1–10/event | PV terminal | Common equity | Final value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 160.175576575 | 160.175576575 | 4,261.1 | 9,514.1 | 14,275.2 | **160.18** |
| O2 | 93.938603171 | 93.938603171 | 2,589.4 | 5,282.6 | 8,372.0 | **93.94** |
| O3 | 47.296474584 | 47.296474584 | 813.2 | 2,901.9 | 4,215.2 | **47.30** |
| O4 | 21.604922299 | 21.604922299 | (34.8) | 1,460.2 | 1,925.5 | **21.60** |
| O5 | 0.000000000 | 0.000000000 | (1,882.2) | — | (1,382.2) | **0.00 floor** |

The exact-value weighted calculation is `$87.223999926`. The required final table and JSON, however, carry each `V_i` to cents; those displayed operands calculate as:

`0.23×160.18 + 0.44×93.94 + 0.10×47.30 + 0.20×21.60 + 0.03×0.00 = 87.2250`, rounded to **$87.23**.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 — make the weighted value reproduce from the cent-rounded final table and JSON | Weighted | 100% → 100% | **$87.22 → $87.23** |
| V2 — restore the unchanged outcome’s established name | O5 | 3% → 3% | **$0.00 → $0.00**; “Refinancing Break” → **“Capital Restructuring”** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Flywheel | 23% | **$160.18** |
| O2 | Federated Durability | 44% | **$93.94** |
| O3 | TFS Reset | 10% | **$47.30** |
| O4 | Core Erosion | 20% | **$21.60** |
| O5 | Capital Restructuring | 3% | **$0.00** |

**Weighted fair value: $87.23**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Calculation error | Compare reported `$87.22` from hidden unrounded outcome values, but this stage requires `Σ(p_i × V_i)` to reproduce from the cent-rounded final table and matching JSON. The displayed operands sum to `$87.2250`, which rounds to `$87.23`. | Confirmed | Yes | O1–O5 **$0.00**; weighted **+$0.01**, from `$87.22` to `$87.23` |
| **V2** | Calculation error | Compare changed O5’s name from “Capital Restructuring” to “Refinancing Break” although neither C1 nor C7 changed the outcome mechanism or name and no change-log entry authorized it. Restored the Refute-stage name. | Confirmed | Yes | O5 **$0.00**; weighted **$0.00** |

```json
[
  {"name": "Integrated Flywheel", "probability": 0.23, "fair_value": 160.18},
  {"name": "Federated Durability", "probability": 0.44, "fair_value": 93.94},
  {"name": "TFS Reset", "probability": 0.10, "fair_value": 47.30},
  {"name": "Core Erosion", "probability": 0.20, "fair_value": 21.60},
  {"name": "Capital Restructuring", "probability": 0.03, "fair_value": 0.00}
]
```