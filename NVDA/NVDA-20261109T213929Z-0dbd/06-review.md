# NVIDIA Review

No Review-stage correction was required. The independent driver-based recomputation matches every final per-share value, the probabilities sum exactly to 1, the weighted value rounds to $250.36, the ordered partition remains exclusive and exhaustive, and the final JSON parses and matches the outcome table.

The previously corrected O1 timing and O4 balance schedule are reproduced below. No other cash-flow schedule changed.

## Recalculation basis

Valuation date: November 9, 2026.

Calculations used the corrected model’s unchanged common inputs:

- Equity hurdle: 9.29%.
- Diluted shares: 24.242 billion.
- Excess assets: $133.783 billion.
- Schedules and balance-sheet amounts below: USD billions unless stated otherwise.
- Values are derived amounts; probabilities remain disclosed subjective judgments.

The calculation is reproducible in [06-review-final-check.ps1](/C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261109T213929Z-0dbd/workings/06-review-final-check.ps1). It imports the independent Refute-stage rebuild rather than the original model engine. Its decimal known-answer test, `100 / 1.10 = 90.90909090909090909090909091`, passed.

No applied Refute or Compare finding changed the trailing baseline, so that schedule is not reprinted.

## Outcome recomputation

| Outcome | PV, periods 1–10 | Terminal value at P10 | PV of terminal value | Excess assets | Earlier per-share value | Recomputed per-share value | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $4,372.522673 | $17,559.972911 | $7,223.032716 | $133.783 | $483.843676 | $483.843676 | $0.000000 |
| O2 | 2,279.061361 | 6,239.533533 | 2,566.538973 | 133.783 | 205.403157 | 205.403157 | 0.000000 |
| O3 | 802.839509 | 680.044867 | 279.726304 | 133.783 | 50.175267 | 50.175267 | 0.000000 |
| O4 | 440.980120 | 446.560811 | 183.686123 | 133.783 | 31.286579 | 31.286579 | 0.000000 |
| O5 | — | — | — | — | 0.000000 | 0.000000 | 0.000000 |

O5’s independently recalculated unfloored common-equity value is negative $16.744383 billion. The policy floor therefore continues to produce $0.00 per share.

## Changed schedule: O1 timing

The original model’s earliest O1 resolution at P3 was wrong. Under the Weigh-stage partition, the O1 condition must pass at two consecutive period ends beginning no earlier than P3. The earliest resolution is therefore P4, after passes at P3 and P4. Refute corrected this; Review confirms it.

| Period | Period end | Original eligible-test flag | Corrected eligible-test flag |
|---|---|---:|---:|
| P1 | 2027-11-09 | 0 | 0 |
| P2 | 2028-11-09 | 1 | 0 |
| P3 | 2029-11-09 | 1 | 1 |
| P4 | 2030-11-09 | 1 | 1 |
| P5 | 2031-11-09 | 1 | 1 |
| P6 | 2032-11-09 | 1 | 1 |
| P7 | 2033-11-09 | 1 | 1 |
| P8 | 2034-11-09 | 1 | 1 |
| P9 | 2035-11-09 | 1 | 1 |
| P10 | 2036-11-09 | 1 | 1 |

This timing correction is value-neutral because it does not change O1’s representative operating path or cash flows.

## Changed schedule: O4 operating balance sheet

Refute corrected the accounting for cumulative ecosystem-support losses. The support outlays are deducted when funded; the later write-off is noncash and cannot be deducted again. Review reproduced the corrected balance sheet, including `invested capital = debt + common equity` in every period.

| Period | Working capital | Fixed assets | Other invested assets | Invested capital | Debt | Common equity | Cumulative support loss |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | $72.614 | $35.479 | $21.530 | $129.624 | $45.589 | $84.034 | $10.000 |
| P2 | 77.893 | 48.461 | 22.495 | 148.848 | 61.149 | 87.700 | 35.000 |
| P3 | 59.862 | 45.740 | 23.310 | 128.912 | 68.208 | 60.705 | 75.000 |
| P4 | 29.088 | 41.377 | 17.854 | 88.319 | 60.962 | 27.357 | 95.000 |
| P5 | 17.229 | 38.685 | 13.238 | 69.151 | 57.737 | 11.414 | 105.000 |
| P6 | 13.637 | 37.111 | 13.336 | 64.084 | 56.658 | 7.426 | 107.000 |
| P7 | 13.293 | 36.225 | 13.444 | 62.961 | 56.615 | 6.347 | 108.000 |
| P8 | 12.953 | 35.754 | 13.768 | 62.475 | 56.619 | 5.855 | 108.500 |
| P9 | 12.981 | 35.507 | 14.386 | 62.874 | 56.760 | 6.114 | 108.500 |
| P10 | 12.486 | 35.257 | 15.010 | 62.754 | 56.718 | 6.036 | 108.500 |

This correction is also value-neutral: the original owner-cash-flow schedule already deducted the support outlays when incurred.

## Applied-change audit

| Finding | Source and locator | Review conclusion |
|---|---|---|
| R1 — O1 timing | Weigh-stage partition rule: two consecutive tests beginning no earlier than P3 | Confirmed. Earliest resolution is P4; no valuation effect. |
| R2 — O4 support exposure | NVIDIA, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), Note 10, “Commitments and Contingencies,” pp. 17–19, including supply commitments, cloud-service agreements and customer-financing guarantees. Retrieved November 9, 2026, 4:53 p.m. CST. | Confirmed. The filing supports the exposure mechanism; the corrected balance treatment prevents a double deduction. |
| R3 — distribution reclassification | Microsoft, [Azure Virtual Machines series](https://azure.microsoft.com/en-us/pricing/details/virtual-machines/series/), “NC and ND series”; Amazon Web Services, [Accelerated Computing](https://aws.amazon.com/ec2/instance-types/accelerated-computing/), “AWS Trainium” and “AWS Inferentia”; Google Cloud, [TPU regions and zones](https://docs.cloud.google.com/compute/docs/regions-zones/tpu-regions-zones), TPU availability tables. Retrieved November 9, 2026, 4:53–4:55 p.m. CST. | Confirmed. Cloud channels also distribute AMD and proprietary accelerators, so availability is not exclusive ecosystem control. The classification change had no standalone model input and no valuation effect. |
| R4 — leverage convention | NVIDIA Q2 FY2027 Form 10-Q, Note 9, “Debt,” pp. 16–17, debt and commercial-paper tables and covenant discussion. Retrieved November 9, 2026, 4:53 p.m. CST. | Confirmed. The recorded evidence supports retaining the common leverage convention; no outcome-specific lender evidence justified a different share. |
| C5 — Hugging Face topic | NVIDIA, [Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm), Item 8.01, “Acquisition of Hugging Face,” p. 2. Retrieved November 9, 2026, 4:55 p.m. CST. | Confirmed. The acquisition is relevant to O1–O3, but the filing says the platform will continue supporting other silicon vendors. It does not change the partition, probabilities or cash-flow schedules. |

The prior change logs contain all required outcome mappings: R1–O1; R2–O4; R3–O1/O2/O4; R4–O1/O2/O3/O4; and C5–O1/O2/O3.

## Partition and mechanical checks

The ordered first-trigger rule remains:

`O5 → O4 → O3 → O1 → residual O2`

This makes outcomes mutually exclusive because the first satisfied condition controls assignment, and jointly exhaustive because O2 receives every future not previously assigned. The Hugging Face acquisition is a cross-cutting condition within O1–O3 and creates no additional outcome or overlap.

| Check | Result |
|---|---:|
| Probability sum | 1.000000000 |
| Unique outcome IDs | 5 of 5 |
| Outcomes with names, probabilities and values | 5 of 5 |
| Exact weighted value before rounding | $250.35840411279632380797191895 |
| Weighted value using displayed two-decimal outcome values | $250.35705 |
| Both weighted calculations rounded to cents | $250.36 |
| JSON outcome count | 5 |
| JSON unique IDs | 5 |
| JSON probability sum | 1.000 |
| JSON probabilities and fair values numeric | Yes |
| JSON matches final table | Yes |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounds | 0.32 | $483.84 |
| O2 | Contested standard | 0.41 | $205.40 |
| O3 | Open-stack displacement | 0.16 | $50.18 |
| O4 | Financed overbuild | 0.105 | $31.29 |
| O5 | Solvency break | 0.005 | $0.00 |

**Weighted fair value: $250.36**

Ledger: `ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect`

No rows. The Review found no additional error to fix and no larger unsupported problem to leave unapplied.

```json
[
  {
    "id": "O1",
    "name": "Platform compounds",
    "description": "NVIDIA remains broadly deployed and expands from accelerators into CPUs, networking, systems, software and usage-linked revenue while sustaining high owner-cash margins.",
    "probability": 0.32,
    "fair_value": 483.84
  },
  {
    "id": "O2",
    "name": "Contested standard",
    "description": "NVIDIA remains the leading merchant platform and CUDA persists while large customers increasingly multi-source custom, TPU, Trainium and AMD capacity.",
    "probability": 0.41,
    "fair_value": 205.40
  },
  {
    "id": "O3",
    "name": "Open-stack displacement",
    "description": "Alternative stacks take sustained majority deployment share at several major customers, weakening CUDA lock-in and compressing Compute and Networking revenue and margins.",
    "probability": 0.16,
    "fair_value": 50.18
  },
  {
    "id": "O4",
    "name": "Financed overbuild",
    "description": "Weak customer monetization and financing leave excess capacity underused, crystallize NVIDIA ecosystem losses and cause a material Data Center contraction before partial recovery.",
    "probability": 0.105,
    "fair_value": 31.29
  },
  {
    "id": "O5",
    "name": "Solvency break",
    "description": "A payment default, compelled restructuring, bankruptcy or liquidation eliminates the going-concern terminal value and leaves common shareholders with zero recovery.",
    "probability": 0.005,
    "fair_value": 0.00
  }
]
```