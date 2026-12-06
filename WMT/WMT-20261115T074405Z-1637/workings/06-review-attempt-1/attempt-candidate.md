# WMT review

One small arithmetic disclosure error was found and fixed: Refute finding R3 reported the weighted pre-fade sensitivity effect as −$0.23 per share. Weighting the unrounded outcome effects produces −$0.22384599, which rounds to **−$0.22**. This correction does not alter any outcome value, probability, or the weighted fair value.

No final DCF schedule changed, so no schedules are reprinted.

## Recalculation

Amounts are USD millions except per-share values. The review independently rebuilt all four outcomes using `r = 9.56%`, 7,957.746241 million diluted shares, $63,787.59 million opening debt, $163,095.00 million invested capital, 39.11% leverage, and $9,407.06 million of excess assets.

The baseline owner-cash calculation also reproduced:

> $22,076 net income + $15,093 D&A − $29,414 capex − $762 working-capital investment − $53 other reinvestment + $6,864 net borrowing = **$13,804 derived owner cash**.

| Outcome | Before R1 | After R1 | Final after R2 | Review recomputation | PV explicit | PV terminal |
|---|---:|---:|---:|---:|---:|---:|
| O1 — Platform Flywheel | $43.76 | $44.53 | $44.24 | **$44.24** | $147,499.57 | $195,144.43 |
| O2 — Store-Led Compounder | $31.79 | $32.64 | $32.43 | **$32.43** | $117,019.28 | $131,678.04 |
| O3 — Price Defense | $23.53 | $24.40 | $24.26 | **$24.26** | $90,519.24 | $93,150.65 |
| O4 — Omnichannel Retrenchment | $3.02 | $3.86 | $3.84 | **$3.84** | $7,965.94 | $13,212.53 |

All 40 owner-cash bridges and operating-balance-sheet roll-forwards balanced. Discounting, terminal values, the R1 and R2 transitions, and the equity-value divisions reproduced.

## Applied-finding verification

R1 remains supported as partly confirmed. Walmart’s October 23 filing establishes issuance of $3.0 billion and C$5.0 billion of notes, with settlement expected October 23. The prospectuses report net proceeds after discounts and expenses of $2,983.579345 million and C$4,975.860825 million. The Federal Reserve’s November 9 H.10 release reports C$1.4106 per US$ for November 6. These sourced figures reproduce $6,544.59 million of translated principal and $6,511.06 million of translated proceeds. Walmart did not disclose how much had been spent by November 15, so R1’s limitation remains appropriate. [Walmart, Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/104169/000119312526429539/d184548d8k.htm); [USD prospectus, Use of Proceeds, p. S-8](https://www.sec.gov/Archives/edgar/data/104169/000119312526427921/d38470d424b5.htm); [CAD prospectus, Use of Proceeds, p. S-12](https://www.sec.gov/Archives/edgar/data/104169/000119312526427928/d61801d424b5.htm); [Federal Reserve, H.10, November 9, 2026 release, Canada row](https://www.federalreserve.gov/releases/h10/Current/default.htm). Retrieved November 15, 2026, 03:13 CST.

R2 reproduced when each November-ending forecast period was constructed from 2.5 months of the preceding fiscal run rate and 9.5 months of the current run rate. Its effects remain O1 −$0.29, O2 −$0.21, O3 −$0.14, O4 −$0.02, and weighted −$0.21.

R3’s per-outcome sensitivity corrections reproduced, but its weighted disclosure required correction:

| Outcome | Erroneous sensitivity | Corrected sensitivity | Unrounded effect | Rounded effect |
|---|---:|---:|---:|---:|
| O1 | $40.51 | $40.29 | −$0.22032758 | −$0.22 |
| O2 | $31.79 | $31.56 | −$0.22645110 | −$0.23 |
| O3 | $24.27 | $24.04 | −$0.22725584 | −$0.23 |
| O4 | $0.82 | $0.61 | −$0.20787111 | −$0.21 |
| **Weighted** | — | — | **−$0.22384599** | **−$0.22** |

Compare made no applied outcome, probability, or valuation changes. The complete reproducible audit is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261115T074405Z-1637/workings/06-review-final.ps1:1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 30% | $44.24 |
| O2 | Store-Led Compounder | 45% | $32.43 |
| O3 | Price Defense | 20% | $24.26 |
| O4 | Omnichannel Retrenchment | 5% | $3.84 |

**Weighted fair value:**  
`0.30 × $44.24 + 0.45 × $32.43 + 0.20 × $24.26 + 0.05 × $3.84 = $32.9095`, or **$32.91 per share**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute R3 stated a −$0.23 weighted pre-fade sensitivity effect. Weighting its unrounded outcome effects gives −$0.22384599, which rounds to −$0.22. | Confirmed; disclosure corrected from −$0.23 to −$0.22 | Yes | Exact base-value effect: O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted $0.00. Weighted sensitivity disclosure: **+$0.01**. |

```json
[
  {"name": "Platform Flywheel", "probability": 0.30, "fair_value": 44.24},
  {"name": "Store-Led Compounder", "probability": 0.45, "fair_value": 32.43},
  {"name": "Price Defense", "probability": 0.20, "fair_value": 24.26},
  {"name": "Omnichannel Retrenchment", "probability": 0.05, "fair_value": 3.84}
]
```