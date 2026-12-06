# CRWV — Review

The corrected schedules and all applied findings reproduce. No operating schedule, outcome probability, or outcome value requires correction.

One presentation error was fixed: the final table and required JSON contain cent-rounded outcome values, which weight to **$39.5944**, or **$39.59**. The previously reported $39.60 came from the unrounded schedule values, whose weighted result is $39.595645. The final serialized result is changed to $39.59 so that it recomputes directly from the table and JSON.

Calculations and JSON validation are reproduced in [06-review-check.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261111T225602Z-d2fe/workings/06-review-check.ps1).

## Independent valuation check

The review recalculated each outcome from the corrected revenue, margin, interest, tax, D&A, capex, working-capital, other-reinvestment and financing drivers. It independently rolled debt and invested capital, discounted each annual owner-cash flow, applied the corrected stable-growth terminal formula and enforced the common-equity floor.

| Outcome | Refute value, unrounded | Review value, unrounded | Final displayed value |
|---|---:|---:|---:|
| P1 Platform Flywheel | $111.023547 | $111.023547 | $111.02 |
| P2 Fleet Harvest | $66.410425 | $66.410425 | $66.41 |
| P3 Capital Treadmill | $2.851837 | $2.851837 | $2.85 |
| P4 Capacity Mismatch | $0.000000 | $0.000000 | $0.00 |
| P5 Debt Restructuring | $0.000000 | $0.000000 | $0.00 |

Valuation components also reproduce:

| Outcome | Explicit-period PV | Terminal PV | Excess assets | Unfloored equity | Per share |
|---|---:|---:|---:|---:|---:|
| P1 | $40.895585 | $25.352100 | $2.184000 | $68.431685 | $111.023547 |
| P2 | $17.160598 | $21.588856 | $2.184000 | $40.933454 | $66.410425 |
| P3 | $(6.631922) | $6.205711 | $2.184000 | $1.757789 | $2.851837 |
| P4 | $(2.826438) | $0.435918 | $2.184000 | $(0.206521) | $0.000000 after floor |
| P5 | Included in pre-event receipts | None | Included | $(5.005383) | $0.000000 after floor |

No schedules changed, so none are reprinted.

## Applied-finding audit

### R1 — Timing

November 12 through December 31, 2026 contains 50 days. The former construction used 51/92 of the fourth quarter plus 315/365 of 2027, totaling 366 days.

Removing the duplicated day eliminates:

- Revenue: $4.836 billion ÷ 92 = $0.052565 billion.
- Capex: $7.350 billion ÷ 92 = $0.079891 billion.

The effects reproduce: P1 +$0.054331, P2 +$0.060208, P3 +$0.069418, P4 +$0.061769, P5 $0.00 and weighted +$0.057237.

### R2 — Stable terminal balance sheet

The corrected identities reproduce:

\[
\text{terminal net investment}=g\times\text{period-10 invested capital}
\]

\[
\text{terminal net borrowing}=L\times\text{terminal net investment}
\]

The effects reproduce: P1 +$1.385139, P2 +$0.533920, P3 −$0.003992, P4 +$0.009160, P5 $0.00 and weighted +$0.396089.

### R3 — Terminal fade

The source evidence continues to support the correction. CoreWeave’s presentation labels the mid-20s figure an illustrative stabilized **contribution margin**, while its GAAP operating-margin reconciliation shows materially lower reported margins. [SEC/CoreWeave September 2026 investor presentation, slides 29 and 32](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm).

The NVIDIA residual-capacity order is contractually limited through April 13, 2032 and remains subject to delivery, availability and termination conditions. It therefore cannot support perpetual excess returns. [CoreWeave Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1769628/000176962825000047/crwv-20250909.htm).

The effects reproduce: P1 −$130.629424, P2 −$46.366670, P3 −$1.446334, P4 −$0.729924, P5 $0.00 and weighted −$36.646064.

### R4 — Site-right classification

The June filing shows leases commencing through 2029 with seven- to sixteen-year estimated terms, substantial undelivered power and construction obligations. The resulting benefit depends on delivery, financing, commissioning and utilization rather than a certain in-forecast expiry. The outcome-dependent classification remains supported and has no valuation effect. [CoreWeave June 2026 Form 10-Q, Note 8, “Leases Not Yet Commenced”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

### C7 — Wayve

The November 9 announcement confirms both a multi-year cloud agreement and that Wayve progressed from Weights & Biases to CoreWeave Cloud. It still discloses no contract value, capacity, pricing or margin. Its addition to P1’s evidence, with no numerical change, remains supported. [CoreWeave, “CoreWeave to Power Wayve’s AI Driver Training in Multi-Year Agreement,” lines 9–14](https://investors.coreweave.com/news/news-details/2026/CoreWeave-to-Power-Wayves-AI-Driver-Training-in-Multi-Year-Agreement/default.aspx).

## Integrity checks

- Probability total: exactly 1.000000000000.
- Outcome IDs: five and unique.
- Each outcome has a name, probability and per-share value.
- R1–R3 changes are recorded for every affected outcome.
- R4 and C7 correctly record non-valuation register changes.
- Weighted unrounded schedules: $39.595645, which independently rounds to $39.60.
- Weighted cent-rounded table and JSON: $39.594400, which rounds to $39.59.
- JSON parses successfully.
- Each JSON object has exactly `id`, `name`, `description`, `probability` and `fair_value`.
- JSON IDs, names, probabilities and cent-rounded fair values match the final table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| P1 | Platform Flywheel | 17% | $111.02 |
| P2 | Fleet Harvest | 30% | $66.41 |
| P3 | Capital Treadmill | 28% | $2.85 |
| P4 | Capacity Mismatch | 17% | $0.00 |
| P5 | Debt Restructuring | 8% | $0.00 |

Weighted fair value: **$39.59 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The Compare stage reported $39.60 from unrounded schedule values, but its final cent-rounded outcome table weights to $39.5944, or $39.59. The required JSON can contain only those cent-rounded values, so its weighted result must match $39.59. No outcome schedule or value changed. | Confirmed | Yes | P1–P5 $0.00; displayed weighted value **$39.60 → $39.59**, a −$0.01 presentation effect. |

```json
[
  {"id": "P1", "name": "Platform Flywheel", "description": "Platform cross-sell and managed inference compound demand while financing remains available and margins fade to a no-excess-return terminal level.", "probability": 0.17, "fair_value": 111.02},
  {"id": "P2", "name": "Fleet Harvest", "description": "Contracted infrastructure and older-GPU renewals produce cash as growth slows and the fleet is harvested.", "probability": 0.30, "fair_value": 66.41},
  {"id": "P3", "name": "Capital Treadmill", "description": "Revenue grows, but repeated hardware replacement and constrained margins keep owner returns below the equity hurdle.", "probability": 0.28, "fair_value": 2.85},
  {"id": "P4", "name": "Capacity Mismatch", "description": "Capacity delivery and demand timing diverge, leaving underutilized assets and no residual common-equity value.", "probability": 0.17, "fair_value": 0.00},
  {"id": "P5", "name": "Debt Restructuring", "description": "Debt service and refinancing fail, causing restructuring with no recovery for common shareholders.", "probability": 0.08, "fair_value": 0.00}
]
```