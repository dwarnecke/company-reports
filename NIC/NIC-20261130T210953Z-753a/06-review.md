# 06 Review — Nicolet Bankshares, Inc. (NYSE: NIC)

**Final probability-weighted fair value is $133.32 per diluted share as of November 30, 2026.** Discounting the declared dividend to its filed payment date raises Distressed Resolution from $0.32 to $0.35. All four probabilities and the other three outcome values carry forward.

## Recalculation

I rebuilt each outcome from its drivers using decimal arithmetic. The filed FY2025 and nine-month 2025 and 2026 statements reproduced trailing net revenue of $591.019 million and GAAP net income of $176.149 million. For A–C, I recomputed P1 from December 2026 and January–November 2027, checked that all 30 annual balance sheets balanced, and discounted annual owner cash flows at 9.34%. I recalculated each terminal value using P11 net investment of \((g/R)\times\text{NOPAT}\). The resulting per-share values were **$164.026338, $92.817946 and $88.081516**, reproducing Refute and Compare at their reported precision. [Nicolet FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm), [Nicolet September 2026 Form 10-Q, consolidated statements and Notes 6–8](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), [06-review-check.ps1](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261130T210953Z-753a/workings/06-review-check.ps1)

I reopened the primary sources behind all three applied Refute findings on November 30, 2026. Compare adopted no additional changes.

- **R1.** The September 10-Q reports an $8.4 million unfunded-commitment reserve in operating liabilities and a $5.4 million nine-month provision for unfunded commitments. Including the forecast reserve movement in provision expense reproduces the **−$0.115006** weighted effect. [Nicolet September 2026 Form 10-Q, Note 6, unfunded commitments and provision table](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm)
- **R2.** The joint proxy applies a 21% pro forma tax rate and records a deferred-tax adjustment for acquired finite intangibles. The FY2025 10-K identifies the corresponding liability for the legacy book, and the September 10-Q confirms that the acquired intangibles amortize. The estimated November liability of $24.642 million remains a judgment about the combined tax basis. Running it off reproduces the **−$1.038492** weighted effect. [Joint proxy, pro forma Note 3 and adjustment H](https://www.sec.gov/Archives/edgar/data/1412665/000110465925122900/tm2533807-1_defm14a.htm), [Nicolet FY2025 Form 10-K, Note 13](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm), [Nicolet September 2026 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm)
- **R3.** The October 20 8-K declares $0.36 per common share payable December 15, 2026. Applying it to the latest filed basic share count gives a modeled payment of $7.484060 million. I reproduced Refute’s **$0.319888** per diluted share and **+$0.006398** weighted effect using its one-year discount, then corrected the payment timing. [Nicolet October 20 Form 8-K, Item 7.01](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/nic-20261020.htm), [Nicolet September 2026 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm)

## Corrections

**V1.** The previously printed outcome values and probabilities multiply to **$133.3168**, which rounds to **$133.32**. Refute and Compare displayed **$133.31** by weighting the unrounded values. Review requires the reported total to reconcile to the printed rows. With V2 applied, the printed rows sum to **$133.3174**, which rounds to the same **$133.32**. [Refute outcome table](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261130T210953Z-753a/04-refute.md:95), [Compare outcome table](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261130T210953Z-753a/05-compare.md:100)

**V2.** Distressed Resolution retains its November 30, 2027 resolution date and assumes the declared dividend goes out before distress stops distributions. Asset realizations of $12,369.24 million, priority claims of $12,956.99 million and the $7.48 million payment leave a **−$595.24 million** residual at resolution, floored at zero. The dividend is due **15 days** after valuation. Discounting it over \(15/365\) of a year at 9.34% gives **$0.348484 per diluted share**. The timing fix adds **$0.000572** to the full-precision weighted value. [Nicolet October 20 Form 8-K, Item 7.01](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/nic-20261020.htm), [06-review-check.ps1](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261130T210953Z-753a/workings/06-review-check.ps1)

The seven Refute change-log entries match the independently reproduced before-and-after values. The final probabilities sum to exactly **1.00** and satisfy Weigh’s step sizes. The final JSON parses as a bare array and matches all four outcome rows. [06-review-check.ps1](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261130T210953Z-753a/workings/06-review-check.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Relationships Retained | 0.60 | $164.03 |
| B | Deposit Advantage Erodes | 0.30 | $92.82 |
| C | Acquired Credit Repair | 0.08 | $88.08 |
| D | Distressed Resolution | 0.02 | $0.35 |

**Weighted fair value $133.32 per diluted share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute and Compare printed a weighted total that differed by one cent from the total calculated from their printed outcome rows. [Compare outcome table](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261130T210953Z-753a/05-compare.md:100) | Confirmed, applied | +$0.01 on the reported total |
| V2 | Calculation error | Refute discounted D’s declared dividend for one year although the 8-K sets payment 15 days after valuation. [Nicolet October 20 Form 8-K, Item 7.01](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/nic-20261020.htm) | Confirmed, applied | +$0.00 to the cent (+$0.000572 unrounded) |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V2 | D | 0.02 → 0.02 | $0.32 → $0.35 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---|
| D | $0.35 | $0.35 | $0.35 | Inapplicable |

```json
[
  {"name": "Relationships Retained", "probability": 0.60, "fair_value": 164.03},
  {"name": "Deposit Advantage Erodes", "probability": 0.30, "fair_value": 92.82},
  {"name": "Acquired Credit Repair", "probability": 0.08, "fair_value": 88.08},
  {"name": "Distressed Resolution", "probability": 0.02, "fair_value": 0.35}
]
```