# HUM final model review

The corrected valuation recomputes to **$283.72 per share**. No arithmetic or valuation correction was applied in Review.

One larger, unapplied problem was found: the O1 representative schedule does not meet O1’s partition test. It has only two, not three, P5–P10 owner-cash margins at or above 2.1%. The Refute-stage statement that O1 had three qualifying observations was wrong. Correcting that defect requires reforecasting O1 or changing the outcomes, beyond the permitted Review-stage fixes, so the outcome table remains unchanged and the issue is recorded as V1.

Unless stated otherwise, amounts are USD millions, per-share values are dollars, sourced figures are facts, calculations are derived, and forecast treatments are judgments. Applied-finding sources were reopened November 9, 2026 at 17:47 CST. Calculations are reproducible in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261109T213925Z-2f93/workings/06-review-final-check.ps1).

## Baseline and timing

The unchanged TTM baseline was independently reproduced from FY2025 plus 9M2026 less 9M2025:

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 129,664 | 121,670 | 97,149 | **154,185** |
| Net income attributable to Humana | 1,188 | 2,042 | 1,984 | **1,246** |
| D&A | 824 | 569 | 630 | **763** |
| Capex | 546 | 390 | 344 | **592** |
| Working-capital investment | 1,797 | (2,477) | 360 | **(1,040)** |
| SBC, already expensed | 241 | 183 | 193 | **231** |
| Acquisition reinvestment | 81 | 1,007 | 5 | **1,083** |
| Net borrowing | 528 | 779 | 705 | **602** |

Derived owner cash after acquisitions:

`1,246 + 763 − 592 − (−1,040) − 1,083 + 602 = 1,976`.

Sources: Humana’s [2025 Form 10-K, consolidated statements and cash flows](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) and [Q3 2026 Form 10-Q, consolidated statements, cash flows, and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), originally retrieved November 9, 2026 at 15:53 CST.

Period 1 remains November 10, 2026–November 9, 2027, comprising 52/92 of Q4 2026 and 313/365 of 2027. Subsequent periods end each November 9 through P10 on November 9, 2036.

## Applied-finding audit

### R1 — Hurdle rate

- Sourced fact: Treasury’s November 9, 2026 nominal ten-year par yield was **4.88%**. See [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/09/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Sourced fact: Damodaran’s November 1, 2026 trailing-twelve-month adjusted-payout ERP was **4.41%**. See [Damodaran Online, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Derived: `r = 0.0488 + 0.0441 = 0.0929`, or **9.29%**.

The sequential effects reproduce: O1 −19.044978, O2 −12.972194, O3 −2.338905, O4/O5 zero after the equity floor, and weighted −10.140236.

### R2 — Gentiva sale

Humana signed a definitive agreement valuing its Gentiva minority interest at approximately $900 million, with proceeds intended for general corporate purposes. [Humana, “Humana Announces Agreement to Divest Minority Interest in Gentiva,” p. 1](https://humana.gcs-web.com/static-files/2ef560fc-8ccf-4f8c-b943-07501ce422cd). The latest filed remarks expected a Q4 2026 close. [Humana Q3 2026 prepared remarks, Exhibit 99.3, p. 5, “Capital Deployment & Balance Sheet”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm).

The receipt remains a judgment because tax basis and transaction costs were undisclosed:

- Gross proceeds: $900.0.
- Assumed tax: 25.5% of the entire amount.
- Modeled net receipt: `900 × (1 − 0.255) = 670.5`.
- P1 present value: `670.5 / 1.0929 = 613.505353`.
- Effect on a positive-equity outcome: `613.505353 / 121.83725 = 5.035450` per share.

The weighted effect reproduces at +4.531905. O4 and O5 remain at zero because their equity floors still bind.

### R3 — BlackRock financing share

Humana reported that the October BlackRock transaction replaced the former WCAS ventures, removed the put, and would initially recognize an estimated $255 million net option liability. The former arrangement’s net liability was approximately $1.2 billion. [Humana Q3 2026 Form 10-Q, Note 5, pp. 18–19](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

Management separately said the transaction had closed and expected it to reduce the 40.9% GAAP debt-to-capital ratio by approximately 130 basis points, all else equal. [Humana Q3 2026 prepared remarks, Exhibit 99.3, p. 5](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm).

The model translation remains a labeled estimate:

- Original invested capital: `18,825 + 12,504 − 28 = 31,301`.
- Original `L`: `12,504 / 31,301 = 39.947606%`.
- Pro-forma ratio: `40.9% − 1.3% = 39.6%`.
- Derived capital increase: `12,504 / 39.6% − 12,504 / 40.9% = 1,003.630436`.
- Pro-forma invested capital: **32,304.630436**.
- Corrected `L`: `12,504 / 32,304.630436 = 38.706525%`.

Sequential effects reproduce at O1 −2.018112, O2 −1.175209, O3 −0.279494, O4/O5 zero after flooring, and weighted −0.978109.

### R4 — Pre-fade sensitivity

Holding the P5 operating and reinvestment ratios through P6–P10 and the terminal year reproduces:

| Outcome | Representative value | Corrected full-hold sensitivity | Effect |
|---|---:|---:|---:|
| O1 | 496.05 | 554.40 | +58.35 |
| O2 | 369.24 | 415.30 | +46.06 |
| O3 | 75.26 | 63.94 | −11.32 |
| O4 | 0.00 | 0.00 | 0.00 |
| O5 | 0.00 | 0.00 | 0.00 |

Weighted sensitivity effect: **+30.10**. This remains a sensitivity correction with no representative-value effect.

## Changed schedules

All five schedules were recomputed because R1–R3 changed discounting, the P1 non-operating receipt, or the financing share.

### O1 — Integrated engine

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Gentiva receipt | Discounted cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 168,545.2 | 1,805.5 | 842.4 | 807.9 | (161.3) | 1,827.3 | 631.5 | 805.5 | 670.5 | 1,350.5 |
| 2 | 180,666.5 | 5,088.0 | 903.3 | 993.7 | (630.3) | 1,287.3 | 289.3 | 4,629.9 | — | 3,876.2 |
| 3 | 192,008.5 | 4,995.2 | 960.0 | 1,113.6 | (589.8) | 1,309.3 | 338.0 | 4,460.0 | — | 3,417.5 |
| 4 | 202,948.2 | 5,222.0 | 1,014.7 | 1,217.7 | (467.4) | 1,350.6 | 420.4 | 4,556.2 | — | 3,193.8 |
| 5 | 213,832.5 | 5,400.2 | 1,069.2 | 1,283.0 | (453.6) | 1,467.5 | 475.2 | 4,647.7 | — | 2,980.4 |
| 6 | 224,022.8 | 5,653.2 | 1,120.1 | 1,344.1 | (519.7) | 1,618.4 | 512.0 | 4,842.5 | — | 2,842.0 |
| 7 | 234,155.1 | 5,898.7 | 1,170.8 | 1,404.9 | (399.7) | 1,772.5 | 622.0 | 4,913.7 | — | 2,639.5 |
| 8 | 243,994.9 | 6,128.6 | 1,220.0 | 1,464.0 | (496.9) | 2,240.3 | 769.3 | 4,910.4 | — | 2,412.4 |
| 9 | 253,697.0 | 6,343.6 | 1,268.5 | 1,522.2 | (363.1) | 2,552.3 | 945.6 | 4,846.3 | — | 2,178.8 |
| 10 | 263,048.0 | 6,543.4 | 1,315.2 | 1,578.3 | (467.5) | 2,795.0 | 1,002.7 | 4,955.6 | — | 2,040.5 |

### O2 — Pricing recovery

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Gentiva receipt | Discounted cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 166,024.0 | 1,209.8 | 829.8 | 753.3 | (30.2) | 1,482.5 | 532.5 | 366.5 | 670.5 | 948.9 |
| 2 | 174,293.4 | 4,047.1 | 871.5 | 836.6 | (430.0) | 811.9 | 134.3 | 3,834.4 | — | 3,210.2 |
| 3 | 181,336.6 | 3,918.9 | 906.7 | 906.7 | (366.2) | 778.4 | 159.5 | 3,666.3 | — | 2,809.3 |
| 4 | 188,199.2 | 4,097.7 | 941.0 | 978.6 | (262.8) | 825.1 | 232.3 | 3,730.0 | — | 2,614.5 |
| 5 | 194,658.4 | 4,262.0 | 973.3 | 1,031.7 | (235.3) | 883.1 | 273.3 | 3,829.2 | — | 2,455.6 |
| 6 | 201,051.4 | 4,421.5 | 1,005.3 | 1,085.7 | (326.0) | 1,039.8 | 307.4 | 3,934.7 | — | 2,309.1 |
| 7 | 207,200.7 | 4,479.5 | 1,036.0 | 1,139.6 | (210.0) | 1,202.2 | 424.1 | 3,807.9 | — | 2,045.6 |
| 8 | 212,839.4 | 4,593.2 | 1,064.2 | 1,170.6 | (284.8) | 1,331.0 | 446.1 | 3,886.7 | — | 1,909.5 |
| 9 | 218,618.4 | 4,629.0 | 1,093.1 | 1,202.4 | (182.5) | 1,530.7 | 564.1 | 3,735.7 | — | 1,679.7 |
| 10 | 224,225.0 | 4,727.6 | 1,121.1 | 1,233.2 | (280.3) | 1,706.1 | 595.2 | 3,785.0 | — | 1,558.8 |

### O3 — Medical squeeze

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Gentiva receipt | Discounted cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 163,076.5 | 77.7 | 815.0 | 712.6 | 449.2 | 1,168.8 | 586.6 | (851.2) | 670.5 | (165.3) |
| 2 | 166,733.3 | 1,621.5 | 817.0 | 666.9 | (182.8) | 324.2 | (3.4) | 1,626.9 | — | 1,361.9 |
| 3 | 169,067.2 | 1,245.1 | 811.5 | 710.1 | 52.4 | 274.4 | 87.2 | 1,106.9 | — | 848.0 |
| 4 | 170,830.3 | 950.5 | 802.9 | 734.6 | 84.4 | 221.8 | 92.1 | 804.6 | — | 563.9 |
| 5 | 173,907.0 | 675.8 | 800.0 | 765.2 | 26.2 | 362.1 | 136.8 | 459.1 | — | 294.4 |
| 6 | 176,680.4 | 684.3 | 795.1 | 795.1 | (130.3) | 357.6 | 88.0 | 545.0 | — | 319.8 |
| 7 | 179,628.5 | 863.2 | 808.3 | 808.3 | 41.1 | 375.7 | 161.3 | 607.7 | — | 326.4 |
| 8 | 182,259.3 | 871.5 | 820.2 | 820.2 | (121.0) | 358.4 | 91.9 | 726.0 | — | 356.7 |
| 9 | 184,927.2 | 1,016.5 | 832.2 | 832.2 | 62.2 | 376.0 | 169.6 | 747.9 | — | 336.3 |
| 10 | 187,632.8 | 1,026.7 | 844.3 | 844.3 | (121.8) | 407.3 | 110.5 | 851.7 | — | 350.7 |

### O4 — Scale unwind

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Gentiva receipt | Discounted cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 152,594.9 | (2,326.2) | 762.6 | 539.7 | 1,278.4 | 147.4 | 465.6 | (3,063.6) | 670.5 | (2,189.7) |
| 2 | 145,720.6 | (2,382.2) | 699.5 | 364.3 | 1,495.7 | (717.9) | 171.4 | (2,653.5) | — | (2,221.1) |
| 3 | 141,052.7 | (2,967.6) | 634.7 | 352.6 | 1,597.2 | (442.5) | 337.8 | (3,502.5) | — | (2,683.5) |
| 4 | 137,544.8 | (2,128.5) | 577.7 | 343.9 | 793.0 | (336.7) | 86.1 | (2,264.8) | — | (1,587.0) |
| 5 | 136,111.0 | (1,076.7) | 544.4 | 408.3 | 444.2 | (141.9) | 64.3 | (1,178.6) | — | (756.1) |
| 6 | 135,623.7 | (430.0) | 515.4 | 434.0 | 282.0 | (53.7) | 56.9 | (520.0) | — | (305.1) |
| 7 | 135,987.4 | 53.4 | 503.2 | 476.0 | (7.3) | 37.9 | 1.3 | 51.3 | — | 27.6 |
| 8 | 137,309.8 | 397.3 | 494.3 | 480.6 | (26.4) | 129.6 | 34.6 | 342.5 | — | 168.2 |
| 9 | 138,645.5 | 402.9 | 485.3 | 485.3 | (26.7) | 130.9 | 40.3 | 339.1 | — | 152.5 |
| 10 | 139,994.5 | 408.3 | 490.0 | 490.0 | (27.0) | 132.2 | 40.7 | 343.8 | — | 141.6 |

### O5 — Capital failure

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Gentiva receipt | Discounted cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 148,486.4 | (4,952.9) | 742.1 | 464.0 | 1,921.1 | (239.7) | 543.2 | (5,813.0) | 670.5 | (4,705.4) |
| 2 | 129,005.8 | (8,258.6) | 580.5 | 193.5 | 4,101.8 | (1,920.7) | 694.4 | (9,358.2) | — | (7,834.9) |
| 3–10 | — | — | — | — | — | — | — | — | — | — |

O5’s restructuring event occurs at the end of P2; subsequent operating receipts and common recovery are zero.

## Valuation reconciliation

| Outcome | Explicit PV, including Gentiva | Terminal owner cash | Terminal PV | Unfloored value/share | Final value/share |
|---|---:|---:|---:|---:|---:|
| O1 | 26,927.5 | 5,119.9 | 33,481.6 | 496.05 | **496.05** |
| O2 | 21,537.5 | 3,866.3 | 23,421.9 | 369.24 | **369.24** |
| O3 | 4,592.5 | 861.4 | 4,548.5 | 75.26 | **75.26** |
| O4 | (9,253.2) | 406.0 | 1,797.8 | (60.96) | **0.00** |
| O5 | (12,540.3) | — | — | (102.70) | **0.00** |

The owner-cash bridge error was exactly zero in every period. The maximum operating-balance-sheet identity error was `3 × 10^-24` million, decimal rounding noise.

## Audited change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.15 → 0.15 | 512.08 → 493.03 |
| R1 | O2 | 0.52 → 0.52 | 378.35 → 365.38 |
| R1 | O3 | 0.23 → 0.23 | 72.84 → 70.50 |
| R1 | Weighted | 1.00 → 1.00 | 290.31 → 280.17 |
| R2 | O1 | 0.15 → 0.15 | 493.03 → 498.07 |
| R2 | O2 | 0.52 → 0.52 | 365.38 → 370.42 |
| R2 | O3 | 0.23 → 0.23 | 70.50 → 75.54 |
| R2 | Weighted | 1.00 → 1.00 | 280.17 → 284.70 |
| R3 | O1 | 0.15 → 0.15 | 498.07 → 496.05 |
| R3 | O2 | 0.52 → 0.52 | 370.42 → 369.24 |
| R3 | O3 | 0.23 → 0.23 | 75.54 → 75.26 |
| R3 | Weighted | 1.00 → 1.00 | 284.70 → 283.72 |
| R4 | O1–O5 | Unchanged | Representative values unchanged; pre-fade sensitivity corrected |

Compare adopted no discrepancies, so it has no change-log entries.

## Partition review

The ordered definitions remain mutually exclusive and exhaustive:

1. O5 is tested continuously and overrides operating outcomes upon default, rehabilitation, restructuring, bankruptcy, or distress sale.
2. Surviving paths are tested for O4’s persistent destructive loss of MA scale and a confirming CenterWell or owner-cash condition.
3. Remaining paths are tested for O1’s integrated-economics conditions.
4. Remaining durable low-owner-cash paths enter O3.
5. O2 receives every residual solvent path.

Cross-cutting legal, regulatory, cyber, or macro shocks therefore enter O5 only if they cause a qualifying failure; otherwise they are conditions within O3, O4, or the residual operating outcomes.

The corrected schedules confirm O3’s owner-cash test in all seven P4–P10 measurements and O4’s consecutive membership and care-scale tests. O5 contains its qualifying event, while O2 remains the residual.

O1’s owner-cash margins are:

| Period | Owner-cash margin | ≥2.1% pass |
|---|---:|---:|
| P5 | 2.17350% | 1 |
| P6 | 2.16161% | 1 |
| P7 | 2.09847% | 0 |
| P8 | 2.01252% | 0 |
| P9 | 1.91027% | 0 |
| P10 | 1.88390% | 0 |

Thus O1 has two qualifying observations versus the required three. Its other external-revenue and segment-margin tests pass, but under the recorded ordered rule its representative schedule would be assigned to residual O2. The exact correction cannot be determined without reforecasting O1 or revising the outcome structure. A purely mechanical substitution of O2’s value for O1’s value would be −$126.81 for O1 and −$19.02 weighted; that is only an effect estimate and is not applied.

## Integrity checks

- Probability sum: **1.000000000**, within the required `1e-9`.
- Full-precision weighted value: **283.7218254914637**.
- Weighted value from displayed cents: `0.15×496.05 + 0.52×369.24 + 0.23×75.26 = 283.7221`.
- Rounded weighted value: **$283.72**.
- IDs are present and unique.
- Final JSON parses successfully.
- JSON probabilities and values are numeric.
- JSON matches the final table field by field.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated engine | 0.15 | **$496.05** |
| O2 | Pricing recovery | 0.52 | **$369.24** |
| O3 | Medical squeeze | 0.23 | **$75.26** |
| O4 | Scale unwind | 0.08 | **$0.00** |
| O5 | Capital failure | 0.02 | **$0.00** |

**Weighted fair value: $283.72**

## Review ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute R7 said O1 had three qualifying owner-cash observations. Exact recomputation gives only P5 and P6 at or above 2.1%; P7 is 2.09847%, and P8–P10 are lower. O1’s representative schedule therefore falls into residual O2 under the unchanged partition. Reforecast O1 or revisit its definition in a stage permitted to alter assumptions. | Confirmed | No—larger partition/schedule defect | Mechanical estimate: O1 −$126.81 and weighted −$19.02 if O1’s 15% mass were assigned to O2; exact correction cannot be computed without reforecasting |

```json
[
  {
    "id": "O1",
    "name": "Integrated engine",
    "description": "Insurance reaches sustainable economics while CenterWell and Medicaid mature and primary evidence demonstrates that integrated care improves claims, retention, or external-service returns.",
    "probability": 0.15,
    "fair_value": 496.05
  },
  {
    "id": "O2",
    "name": "Pricing recovery",
    "description": "Annual repricing, Stars, recontracting, and transformation restore adequate returns without requiring demonstrated integration benefits.",
    "probability": 0.52,
    "fair_value": 369.24
  },
  {
    "id": "O3",
    "name": "Medical squeeze",
    "description": "Humana retains scale, but claims, pharmacy, provider, or funding pressure sustains weak owner cash flow.",
    "probability": 0.23,
    "fair_value": 75.26
  },
  {
    "id": "O4",
    "name": "Scale unwind",
    "description": "Plan exits and operating disruption cause persistent membership loss, weaker provider leverage, and underused care assets without a default.",
    "probability": 0.08,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Capital failure",
    "description": "Combined operating and external shocks exhaust funding and cause default, restructuring, or liquidation with no recovery for common equity.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```