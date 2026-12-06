# Review result

One small source-date error was fixed. The recorded Treasury table now contains a November 10, 2026 observation, so the common hurdle rate is **9.39%**, not 9.29%. Updating the related one-month cash yield from 4.04% to 4.05% reduces the probability-weighted value from **$26.24 to $25.92 per share**.

A larger issue remains unapplied: the O1 and O2 representative schedules fail their own partition tests and mechanically fall into O3. Correcting that would require redesigning operating paths and reconsidering probabilities, beyond the review stage’s permitted small fixes.

All monetary schedule amounts below are USD millions. `S` means sourced fact, `D` derived amount and `J` judgment.

## Sources and constants

- **Treasury rates (S):** The November 10 row reports a 10-year par yield of **4.98%** and one-month yield of **4.05%**. The previous stages used the November 9 row, 4.88% and 4.04%. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 10, 2026 row; retrieved 2026-11-10 20:01 CST.
- **ERP (S):** November 1, 2026 trailing-12-month adjusted-payout implied ERP is **4.41%**. [Aswath Damodaran/NYU Stern, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Implied ERP on November 1, 2026”; retrieved 2026-11-10 20:01 CST.
- **Balance sheet and cash portfolio (S):** The filing reports cash, operating assets and liabilities, debt, and an investment portfolio composed primarily of interest-bearing government obligations, money-market funds, commercial paper and bank deposits. [BBWI Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), balance sheet p. 4, Note 7 p. 12 and market-risk discussion p. 25; retrieved 2026-11-10 20:01 CST.
- **Forecast partition:** [Weigh-stage ordered assignment rule](C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261110T211343Z-380a/02-weigh.md:303).

| Constant | Final value | Classification |
|---|---:|---|
| Valuation date | 2026-11-10 | S |
| Treasury 10-year | 4.98% | S |
| Damodaran ERP | 4.41% | S |
| `r = 4.98% + 4.41%` | **9.39%** | D |
| Diluted shares | 202.645 million | S/D from research |
| Excess assets | $225.671 million | D/J from research |
| Minimum operating cash | $350 million | J from research |
| Operating-cash income | $350 × 4.05% = **$14.175 million** pretax | D |
| Opening operating invested capital | $350 − $57 + $1,106 + $602 = **$2,001 million** | D |
| Opening debt | $3,366 million | S/D after recorded redemption |
| `L = 3,366 / 2,001` | **168.2158921%** | D |

## Baseline and correction checks

The TTM baseline was independently reproduced and did not change. Inputs come from the [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), statements pp. 44–47, and [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), statements pp. 3–7.

| Line | FY2025 | YTD FY2026 | YTD FY2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 7,291 | 2,892 | 2,974 | **7,209** |
| Net income | 649 | 301 | 169 | **781** |
| D&A | 254 | 120 | 128 | **246** |
| Capex | 237 | 98 | 93 | **242** |
| Working-capital investment | (170) | 5 | 31 | **(196)** |
| Net borrowing | 0 | (289) | 0 | **(289)** |
| SBC, already expensed | 31 | 10 | 18 | **23** |

TTM policy owner cash is therefore:

\[
781+246-242-(-196)-289=\mathbf{692}
\]

The decimal control `10 / 4 = 2.5` passed. Every recomputed owner-cash bridge and balance-sheet identity had zero arithmetic difference.

| Outcome | Prior reported | Prior inputs independently reproduced | Corrected value | PV P1–P10 | PV terminal | P10 debt | P10 invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $44.867786 | $44.867786 | **$44.273978** | 4,422.468 | 4,323.761 | 5,026.193 | 2,987.942 |
| O2 | 30.941613 | 30.941613 | **30.548198** | 2,970.702 | 2,994.067 | 3,335.006 | 1,982.575 |
| O3 | 22.295312 | 22.295312 | **22.046907** | 2,350.255 | 1,891.770 | 3,206.188 | 1,905.996 |
| O4 | 3.310262 | 3.310262 | **3.288343** | 215.969 | 224.726 | 2,976.751 | 1,769.602 |
| O5 | 0.000000 | 0.000000 | **0.000000** | — | — | — | — |

O5’s corrected-rate unfloored value is **−$14.098823 per share**, so its common-equity floor remains zero.

## Changed schedules

Only O1–O4 changed. Net income includes the corrected retained-cash income. Owner cash is net income + D&A − capex − working-capital investment + net borrowing.

### O1 — Brand Renewal

| P | End | Revenue | Net income | D&A | Capex | ΔNWC | Net borrowing | Owner cash | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 7,083.4 | 486.0 | 244.4 | 247.9 | (2.6) | 1.5 | 486.7 | 0.914160 | 444.9 |
| 2 | 2028-11-10 | 7,150.0 | 546.8 | 243.1 | 271.7 | 1.4 | 50.5 | 567.3 | 0.835689 | 474.1 |
| 3 | 2029-11-10 | 7,321.5 | 606.6 | 245.3 | 292.9 | 3.6 | 86.1 | 641.5 | 0.763954 | 490.1 |
| 4 | 2030-11-10 | 7,528.7 | 665.2 | 248.4 | 316.2 | 4.3 | 121.3 | 714.4 | 0.698376 | 498.9 |
| 5 | 2031-11-10 | 7,760.0 | 715.7 | 252.2 | 341.4 | 4.8 | 158.3 | 779.9 | 0.638428 | 497.9 |
| 6 | 2032-11-10 | 7,985.0 | 753.9 | 255.5 | 359.3 | 4.7 | 182.5 | 827.9 | 0.583626 | 483.2 |
| 7 | 2033-11-10 | 8,202.2 | 752.3 | 258.4 | 377.3 | 4.6 | 207.7 | 836.5 | 0.533527 | 446.3 |
| 8 | 2034-11-10 | 8,404.2 | 734.6 | 260.5 | 403.4 | 4.2 | 247.5 | 834.9 | 0.487729 | 407.2 |
| 9 | 2035-11-10 | 8,596.7 | 693.6 | 262.2 | 429.8 | 4.0 | 288.8 | 810.7 | 0.445863 | 361.5 |
| 10 | 2036-11-10 | 8,772.4 | 653.2 | 263.2 | 447.4 | 3.7 | 316.1 | 781.3 | 0.407590 | 318.5 |

Terminal revenue is **$8,947.9 million**; base owner cash is `$775.8 million`; level after-tax cash-income increment is `$10.4 million`; terminal value is `$10,608.1 million`; discounted terminal value is `$4,323.8 million`.

### O2 — Channel Migration

| P | End | Revenue | Net income | D&A | Capex | ΔNWC | Net borrowing | Owner cash | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 7,067.1 | 432.8 | 240.3 | 226.1 | (3.0) | (28.8) | 421.1 | 0.914160 | 385.0 |
| 2 | 2028-11-10 | 7,039.5 | 445.0 | 235.8 | 211.2 | (7.2) | (53.6) | 423.2 | 0.835689 | 353.7 |
| 3 | 2029-11-10 | 7,083.1 | 459.5 | 233.7 | 198.3 | (6.2) | (70.0) | 431.1 | 0.763954 | 329.3 |
| 4 | 2030-11-10 | 7,163.3 | 478.4 | 232.8 | 193.4 | (5.6) | (75.8) | 447.6 | 0.698376 | 312.6 |
| 5 | 2031-11-10 | 7,275.1 | 495.4 | 232.8 | 196.4 | (5.3) | (70.0) | 467.0 | 0.638428 | 298.2 |
| 6 | 2032-11-10 | 7,414.3 | 504.1 | 233.6 | 207.6 | (1.3) | (45.9) | 485.5 | 0.583626 | 283.3 |
| 7 | 2033-11-10 | 7,572.1 | 509.6 | 234.7 | 227.2 | (1.2) | (14.7) | 503.6 | 0.533527 | 268.7 |
| 8 | 2034-11-10 | 7,719.4 | 512.1 | 235.4 | 262.5 | (1.5) | 42.9 | 529.5 | 0.487729 | 258.2 |
| 9 | 2035-11-10 | 7,839.9 | 508.6 | 235.2 | 297.9 | (2.1) | 102.1 | 550.0 | 0.445863 | 245.2 |
| 10 | 2036-11-10 | 7,941.1 | 505.8 | 222.4 | 329.6 | 1.5 | 182.9 | 580.0 | 0.407590 | 236.4 |

Terminal revenue is **$8,060.2 million**; base owner cash is `$570.9 million`; level cash-income increment is `$10.4 million`; terminal value is `$7,345.8 million`; discounted terminal value is `$2,994.1 million`.

### O3 — Managed Plateau

| P | End | Revenue | Net income | D&A | Capex | ΔNWC | Net borrowing | Owner cash | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 6,936.3 | 396.4 | 235.8 | 222.0 | (5.7) | (32.9) | 383.1 | 0.914160 | 350.2 |
| 2 | 2028-11-10 | 6,869.5 | 397.9 | 233.6 | 206.1 | (1.4) | (48.6) | 378.2 | 0.835689 | 316.1 |
| 3 | 2029-11-10 | 6,851.4 | 399.2 | 229.5 | 191.8 | (0.4) | (64.0) | 373.2 | 0.763954 | 285.1 |
| 4 | 2030-11-10 | 6,830.1 | 396.2 | 225.4 | 184.4 | (0.4) | (69.7) | 367.9 | 0.698376 | 256.9 |
| 5 | 2031-11-10 | 6,805.3 | 388.4 | 221.2 | 183.7 | (0.5) | (63.8) | 362.5 | 0.638428 | 231.4 |
| 6 | 2032-11-10 | 6,781.4 | 375.6 | 217.0 | 189.9 | (0.5) | (46.5) | 356.8 | 0.583626 | 208.2 |
| 7 | 2033-11-10 | 6,753.4 | 366.2 | 212.7 | 202.6 | (0.6) | (18.0) | 358.9 | 0.533527 | 191.5 |
| 8 | 2034-11-10 | 6,749.8 | 362.1 | 209.2 | 222.7 | (0.1) | 22.6 | 371.2 | 0.487729 | 181.1 |
| 9 | 2035-11-10 | 6,770.2 | 357.4 | 206.5 | 243.7 | 0.4 | 63.4 | 383.1 | 0.445863 | 170.8 |
| 10 | 2036-11-10 | 6,790.7 | 350.3 | 203.7 | 261.4 | 0.4 | 97.8 | 390.0 | 0.407590 | 158.9 |

Terminal revenue is **$6,858.6 million**; base owner cash is `$380.1 million`; level cash-income increment is `$10.4 million`; terminal value is `$4,641.4 million`; discounted terminal value is `$1,891.8 million`.

### O4 — Brand Impairment

| P | End | Revenue | Net income | D&A | Capex | ΔNWC | Net borrowing | Owner cash | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 6,585.6 | 198.9 | 223.9 | 184.4 | 31.6 | (13.2) | 193.5 | 0.914160 | 176.9 |
| 2 | 2028-11-10 | 6,174.6 | 118.2 | 203.8 | 154.4 | 17.1 | (54.4) | 96.1 | 0.835689 | 80.3 |
| 3 | 2029-11-10 | 5,846.9 | 49.9 | 187.1 | 128.6 | 17.8 | (68.3) | 22.2 | 0.763954 | 16.9 |
| 4 | 2030-11-10 | 5,579.6 | 10.4 | 173.0 | 111.6 | 18.4 | (72.3) | (18.9) | 0.698376 | (13.2) |
| 5 | 2031-11-10 | 5,363.0 | (33.5) | 160.9 | 96.5 | 19.0 | (76.3) | (64.4) | 0.638428 | (41.1) |
| 6 | 2032-11-10 | 5,164.8 | (35.7) | 149.8 | 93.0 | 18.8 | (64.0) | (61.7) | 0.583626 | (36.0) |
| 7 | 2033-11-10 | 5,011.3 | (12.0) | 140.3 | 100.2 | 19.7 | (34.4) | (25.9) | 0.533527 | (13.8) |
| 8 | 2034-11-10 | 4,859.5 | 16.4 | 131.2 | 106.9 | 14.1 | (17.2) | 9.4 | 0.487729 | 4.6 |
| 9 | 2035-11-10 | 4,745.8 | 40.8 | 123.4 | 113.9 | 10.3 | 1.4 | 41.3 | 0.445863 | 18.4 |
| 10 | 2036-11-10 | 4,635.1 | 52.4 | 115.9 | 115.9 | 5.6 | 9.4 | 56.2 | 0.407590 | 22.9 |

Terminal revenue is **$4,635.1 million**; base owner cash is `$41.4 million`; level cash-income increment is `$10.4 million`; terminal value is `$551.4 million`; discounted terminal value is `$224.7 million`.

## Partition and JSON checks

The ordered rule remains logically exclusive and exhaustive: O5 is first and absorbing; O1, O2 and O4 require higher-priority failures; O3 receives every residual future. Cross-cutting shocks and acquisitions retain their existing O5-first/O3-residual treatment.

However, the earlier refute-stage statement that the O1 and O2 schedules passed their tests was wrong:

| Scheduled outcome | Assigned by recorded rule | Reproduced reason |
|---|---|---|
| O1 | **O3** | It meets renewal persistence at eight endpoints, including P9/P10, but requires `$316.084m` of P10 net borrowing; O1 requires non-positive P10 borrowing. It passes neither O2 nor two O4 indicators. |
| O2 | **O3** | Its store-productivity persistence condition is met at four endpoints including P9/P10, whereas O2 requires that persistence test to fail. It passes neither O1 nor two O4 indicators. |
| O3 | O3 | It fails O1/O2 and has only one O4 indicator, so it is the residual. |
| O4 | O4 | It satisfies all four modeled impairment indicators. |
| O5 | O5 | Assignment remains the first defined distress event. |

Mechanically moving O1’s 27% and O2’s 18% to the existing O3 path would reduce weighted value by **$7.531541, or $7.53 per share**. This is only an estimate of the mapping defect and is not applied: a valid correction requires compliant O1/O2 schedules and a fresh probability assessment.

The final JSON was generated from the rounded table and parsed successfully. It contains five unique IDs; probabilities and values are numeric; probabilities total exactly `1.000000000000`; and its rows match the table. Full calculations are in [06-review-bbwi-final.ps1](C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261110T211343Z-380a/workings/06-review-bbwi-final.ps1).

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 27% → 27% | $44.87 → **$44.27** |
| V1 | O2 | 18% → 18% | $30.94 → **$30.55** |
| V1 | O3 | 36% → 36% | $22.30 → **$22.05** |
| V1 | O4 | 16% → 16% | $3.31 → **$3.29** |
| V1 | Weighted | 100% → 100% | $26.24 → **$25.92** |

The O1 ledger effect below uses unrounded values; its `−$0.59` differs from the `−$0.60` difference between independently rounded endpoints.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand Renewal | 27% | **$44.27** |
| O2 | Channel Migration | 18% | **$30.55** |
| O3 | Managed Plateau | 36% | **$22.05** |
| O4 | Brand Impairment | 16% | **$3.29** |
| O5 | Financial Restructuring | 3% | **$0.00** |

**Weighted fair value: $25.92 per share.** Exact-path calculation is `$25.915671`; using table-rounded outcome values gives `$25.916300`, also `$25.92`.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The prior model used Treasury’s November 9 yields even though the recorded source now includes the valuation-date November 10 row. Correct 10-year yield is 4.98%, making `r = 9.39%`; the related one-month cash yield is 4.05%, making retained-cash income `$14.175m`. | Confirmed | Yes | O1 **−$0.59**; O2 **−$0.39**; O3 **−$0.25**; O4 **−$0.02**; O5 $0.00; weighted **−$0.32**, calculated from unrounded values |
| V2 | Assumption | The O1 schedule has `$316.084m` of P10 net borrowing and fails O1’s non-borrowing condition. O2 meets the store-productivity persistence test that O2 requires to fail. Both schedules therefore assign to O3 under the recorded rule, contrary to the refute-stage conclusion. Correcting this requires redesigned paths and probability judgments. | Confirmed | No | O1/O2 replacement-path effects not computable; O3–O5 value effects $0.00. Mechanical reassignment of O1/O2 probabilities to existing O3: weighted **−$7.53 estimate**, not applied |

```json
[
  {
    "id": "O1",
    "name": "Brand Renewal",
    "description": "Consumer First Formula restores product relevance, transactions, full-price mix and owned-channel productivity while ordinary refinancing remains available.",
    "probability": 0.27,
    "fair_value": 44.27
  },
  {
    "id": "O2",
    "name": "Channel Migration",
    "description": "Nonstore channels replace weakening store revenue while normalized owner cash remains positive and ordinary refinancing remains available.",
    "probability": 0.18,
    "fair_value": 30.55
  },
  {
    "id": "O3",
    "name": "Managed Plateau",
    "description": "Brand recognition and cost control preserve a solvent but largely stagnant business after the renewal, migration, impairment and distress tests fail.",
    "probability": 0.36,
    "fair_value": 22.05
  },
  {
    "id": "O4",
    "name": "Brand Impairment",
    "description": "Product relevance, pricing credibility or customer preference erodes, depressing demand and margins without yet causing a defined restructuring event.",
    "probability": 0.16,
    "fair_value": 3.29
  },
  {
    "id": "O5",
    "name": "Financial Restructuring",
    "description": "Ordinary refinancing becomes unavailable and BBWI enters default, distressed exchange, coercive recapitalization, bankruptcy or liquidation.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```