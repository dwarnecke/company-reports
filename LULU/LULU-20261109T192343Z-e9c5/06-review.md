# Review

No further error was found. The independently rebuilt schedules reproduce the refute-corrected values, signed effects, terminal values, and weighted fair value. Compare changed only the regulatory-topic record, with no financial effect. No outcome, probability, or value changes in this review.

All monetary amounts are USD millions except per-share values. Schedule figures and effects are derived; filed amounts are identified as sourced facts. The valuation-date roll remains an estimate because fiscal Q3 2026 had ended but had not been filed by November 9.

Constants: valuation date 2026-11-09; `r = 4.86% + 4.41% = 9.27%`; terminal growth 3.00%; diluted shares 110.731025 million; valuation-date excess assets $552.893754 million; funded debt and net borrowing zero.

The complete reproducible review is in [06-review-validation.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261109T192343Z-e9c5/workings/06-review-validation.ps1).

## Applied-finding source check

All cited primary sources below were reopened on 2026-11-09 at approximately 14:58 CST.

- R1 is confirmed. Fiscal-2025 segment revenue was $7,847.044 million Americas, $1,754.799 million China Mainland, and $1,500.757 million Rest of World. These total $11,102.600 million and support the segment-base correction. [SEC, lululemon fiscal-2025 Form 10-K, Note 24, “Segmented Information,” pp. 73–75, 2025 table](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

- R2’s seasonal inputs are confirmed. The fiscal-Q2 and fiscal-Q3 2025 balance sheets reproduce NWC of $817.026 million and $995.511 million and net lease positions of negative $157.709 million and negative $162.409 million. [SEC, fiscal-Q2 2025 Form 10-Q, balance sheet, p. 3](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000039/lulu-20250803.htm); [SEC, fiscal-Q3 2025 Form 10-Q, balance sheet, p. 3](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000055/lulu-20251102.htm).

- R2’s current-period facts are confirmed: H1 capex was $277.056 million, H1 D&A was $277.667 million, Q2 D&A was $142.332 million, and August 2 PP&E was $2,046.363 million. The company guided Q3 EPS to $0.93–$0.98. [SEC, fiscal-Q2 2026 Form 10-Q, balance sheet, cash-flow statement and segment supplement, pp. 3, 7 and 17](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm); [lululemon, “Second Quarter Fiscal 2026 Results,” 2026 Outlook](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733). The direct company webcast containing the recorded $680–$700 million capex update did not render during this review; that already-recorded primary-source input was therefore not replaced.

- R4 is confirmed by the corrected schedule: O3 capex is below D&A through P8, then exceeds D&A in P9, P10 and the terminal year. The corrected “harvest followed by renewed maintenance/growth investment” description matches the schedule and has no valuation effect.

- C1 is confirmed. Texas recorded two missing vendor acknowledgments that were later signed, found no PFAS in reviewed products or materials, imposed continued testing and enforcement obligations, and provided for three-year termination, release of the investigated claims, and each party bearing its own costs. [Texas Attorney General, *Assurance of Voluntary Compliance*, ¶¶24–36 and 48, pp. 3–8](https://www.texasattorneygeneral.gov/sites/default/files/images/press/Lulu%20AVC.pdf). LULU stated that the agreement imposed no financial penalty. [lululemon, “Reaffirms Product Safety Standards,” agreement summary](https://corporate.lululemon.com/newsroom/our-stories/2026/lululemon-reaffirms-product-safety-standards). The $0 modeled effect means no incremental expenditure can be sourced, not that compliance administration is costless.

Each applied change therefore meets the policy’s change rule: R1 is a reproduced transcription error; R2 is a sourced timing-consistency correction labeled as an estimate; R4 corrects an internal description; and C1 adds a sourced regulatory condition without altering an outcome.

## Baseline recomputation

`TTM = FY2025 + H1 FY2026 − H1 FY2025`.

| Line | FY2025 | H1 FY2026 | H1 FY2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 11,102.600 | 4,887.234 | 4,895.879 | **11,093.955** |
| Net income | 1,579.183 | 524.271 | 685.477 | **1,417.977** |
| D&A | 496.228 | 277.667 | 234.244 | **539.651** |
| Capex | 680.802 | 277.056 | 330.161 | **627.697** |
| Working-capital investment | 25.261 | 129.817 | 377.031 | **−221.953** |

The unnormalized owner-cash bridge is:

`1,417.977 + 539.651 − 627.697 − (−221.953) = 1,551.884`.

Sources: [SEC fiscal-2025 Form 10-K, audited Statements of Operations and Cash Flows, pp. 45–47](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [SEC fiscal-Q2 2026 Form 10-Q, Statements of Operations and Cash Flows, pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

## Valuation-date roll

| Item | Recomputed amount |
|---|---:|
| Fiscal-Q2 2025 NWC | 817.026 |
| Fiscal-Q3 2025 NWC | 995.511 |
| Seasonal NWC investment | **178.485** |
| Fiscal-Q2 2025 net lease position | −157.709 |
| Fiscal-Q3 2025 net lease position | −162.409 |
| Other reinvestment movement | **−4.700** |
| Estimated post-balance net income | 115.044668 |
| Estimated post-balance D&A | 154.420471 |
| Estimated post-balance capex | 224.623385 |
| Estimated post-balance owner cash | **−128.943246** |
| Corrected opening NWC | **886.760** |
| Corrected opening net lease position | **−198.750** |
| Corrected opening PP&E | **2,116.565913** |
| Corrected excess assets | **552.893754** |

Post-balance owner cash reproduces as:

`115.044668 + 154.420471 − 224.623385 − 178.485 − (−4.700) = −128.943246`.

## Applied effects and change-log check

| Finding | Outcome | Recomputed signed effect | Earlier stated effect | Check |
|---|---|---:|---:|---|
| R1 | O1 | +0.0044225543 | +0.0044 | Pass |
| R1 | O2 | +0.0014374654 | +0.0014 | Pass |
| R1 | O3 | +0.0022528269 | +0.0023 | Pass |
| R1 | O4 reported | 0.0000000000 | 0.0000 | Pass |
| R1 | Weighted | +0.0025162367 | +0.0025 | Pass |
| R2 | O1 | +0.2718170206 | +0.2718 | Pass |
| R2 | O2 | +0.2718170206 | +0.2718 | Pass |
| R2 | O3 | +0.2718170206 | +0.2718 | Pass |
| R2 | O4 reported | 0.0000000000 | 0.0000 | Pass |
| R2 | O4 unfloored | +0.2718170206 | approximately +0.272 | Pass |
| R2 | Weighted | +0.2663806802 | +0.2664 | Pass |
| R4 | O3 | 0.0000000000 | 0.0000 | Pass |
| C1 | All outcomes and weighted | 0.0000000000 | 0.0000 | Pass |

All numerically changed outcomes appear in the Refute change log. O3’s description-only correction appears under R4, and C1’s regulatory-topic-only correction appears in Compare’s change log.

## Recomputed changed schedules

### O1 — Product Renewal

| Period end | Revenue | Net income | D&A | Capex | ΔNWC | Other reinvestment | Owner cash | DF | PV | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 10,601.850 | 1,094.612 | 540.694 | 689.120 | −218.843 | 13.218 | 1,151.812 | .915164 | 1,054.097 | 3,208.102 |
| 2028-11-09 | 11,116.713 | 1,231.270 | 566.952 | 722.586 | 21.320 | −9.010 | 1,063.326 | .837526 | 890.563 | 3,376.046 |
| 2029-11-09 | 11,770.598 | 1,402.012 | 588.530 | 741.548 | 17.000 | −9.089 | 1,241.084 | .766474 | 951.258 | 3,536.974 |
| 2030-11-09 | 12,423.208 | 1,587.446 | 608.737 | 757.816 | 14.310 | −7.563 | 1,431.620 | .701449 | 1,004.209 | 3,692.800 |
| 2031-11-09 | 13,028.542 | 1,769.322 | 625.370 | 781.713 | 9.052 | −6.382 | 1,610.310 | .641941 | 1,033.724 | 3,851.812 |
| 2032-11-09 | 13,585.824 | 1,915.166 | 638.534 | 883.079 | 17.622 | −5.231 | 1,658.230 | .587482 | 974.180 | 4,108.748 |
| 2033-11-09 | 14,116.624 | 2,056.240 | 649.365 | 1,016.397 | 15.077 | −4.470 | 1,678.601 | .537642 | 902.487 | 4,486.388 |
| 2034-11-09 | 14,620.316 | 2,152.032 | 657.914 | 1,155.005 | 12.579 | −3.723 | 1,646.086 | .492031 | 809.925 | 4,992.334 |
| 2035-11-09 | 15,101.675 | 2,245.855 | 664.474 | 1,298.744 | 10.410 | −3.075 | 1,604.250 | .450289 | 722.376 | 5,633.940 |
| 2036-11-09 | 15,554.726 | 2,332.005 | 668.853 | 1,431.035 | −7.551 | 0.755 | 1,576.620 | .412089 | 649.707 | 6,389.326 |

Annual cash-flow PV $8,992.525783; terminal PV $10,519.668308; excess assets $552.893754; equity value $20,065.087845; value per share **$181.205654**.

### O2 — International Pivot

| Period end | Revenue | Net income | D&A | Capex | ΔNWC | Other reinvestment | Owner cash | DF | PV | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 10,544.487 | 1,031.923 | 548.313 | 738.114 | −169.735 | 8.949 | 1,002.908 | .915164 | 917.826 | 3,294.317 |
| 2028-11-09 | 10,890.807 | 1,082.791 | 566.322 | 762.357 | 45.331 | −11.679 | 853.105 | .837526 | 714.497 | 3,524.004 |
| 2029-11-09 | 11,287.158 | 1,146.236 | 575.645 | 767.527 | 50.319 | −12.976 | 917.012 | .766474 | 702.865 | 3,753.228 |
| 2030-11-09 | 11,730.403 | 1,213.229 | 586.520 | 774.207 | 43.644 | −14.287 | 996.185 | .701449 | 698.773 | 3,970.272 |
| 2031-11-09 | 12,136.984 | 1,273.529 | 594.712 | 776.767 | 29.680 | −13.997 | 1,075.791 | .641941 | 690.595 | 4,168.010 |
| 2032-11-09 | 12,554.444 | 1,378.255 | 602.613 | 853.702 | 17.920 | −8.349 | 1,117.596 | .587482 | 656.567 | 4,428.670 |
| 2033-11-09 | 12,973.641 | 1,475.728 | 609.761 | 960.049 | 4.235 | −8.384 | 1,129.589 | .537642 | 607.315 | 4,774.809 |
| 2034-11-09 | 13,386.137 | 1,553.244 | 615.762 | 1,070.891 | 2.102 | −8.250 | 1,104.263 | .492031 | 543.332 | 5,223.790 |
| 2035-11-09 | 13,784.594 | 1,628.605 | 620.307 | 1,171.690 | −14.259 | −7.969 | 1,099.449 | .450289 | 495.070 | 5,752.946 |
| 2036-11-09 | 14,163.200 | 1,715.351 | 637.344 | 1,246.362 | −46.207 | −7.572 | 1,160.112 | .412089 | 478.069 | 6,308.185 |

Annual cash-flow PV $6,504.908157; terminal PV $7,377.685550; excess assets $552.893754; equity value $14,435.487461; value per share **$130.365338**.

### O3 — Managed Retreat

| Period end | Revenue | Net income | D&A | Capex | ΔNWC | Other reinvestment | Owner cash | DF | PV | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 10,006.577 | 764.791 | 520.342 | 450.296 | −336.398 | 48.651 | 1,122.584 | .915164 | 1,027.349 | 2,907.509 |
| 2028-11-09 | 9,591.917 | 635.803 | 508.372 | 383.677 | −118.725 | 34.996 | 844.228 | .837526 | 707.063 | 2,699.084 |
| 2029-11-09 | 9,297.286 | 522.048 | 502.053 | 325.405 | −59.745 | 22.130 | 736.311 | .766474 | 564.363 | 2,484.821 |
| 2030-11-09 | 9,077.903 | 487.807 | 490.207 | 290.493 | −26.931 | 20.350 | 694.102 | .701449 | 486.878 | 2,278.526 |
| 2031-11-09 | 8,940.484 | 450.415 | 473.846 | 268.215 | −14.162 | 10.040 | 660.169 | .641941 | 423.789 | 2,068.772 |
| 2032-11-09 | 8,880.908 | 434.509 | 461.807 | 284.189 | −11.085 | 9.298 | 613.914 | .587482 | 360.664 | 1,889.367 |
| 2033-11-09 | 8,895.833 | 416.193 | 444.792 | 338.042 | 9.433 | 8.806 | 504.704 | .537642 | 271.350 | 1,800.856 |
| 2034-11-09 | 8,984.006 | 415.375 | 431.232 | 404.280 | 12.246 | −0.441 | 430.522 | .492031 | 211.830 | 1,785.710 |
| 2035-11-09 | 9,146.149 | 417.852 | 420.723 | 484.746 | 15.308 | −0.811 | 339.332 | .450289 | 152.798 | 1,864.229 |
| 2036-11-09 | 9,366.308 | 435.413 | 412.118 | 580.711 | 17.952 | −1.101 | 249.968 | .412089 | 103.009 | 2,049.675 |

Annual cash-flow PV $4,309.091924; terminal PV $1,741.615889; excess assets $552.893754; equity value $6,603.601567; value per share **$59.636417**.

### O4 — Financial Restructuring

| Period end | Revenue | Net income | D&A | Capex | ΔNWC | Other reinvestment | Owner cash | DF | PV | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 9,433.865 | −1,003.915 | 518.863 | 283.016 | −509.405 | 104.411 | −363.074 | .915164 | −332.273 | 2,624.461 |
| 2028-11-09 | 7,075.398 | −2,192.336 | 424.524 | 70.754 | −377.355 | 94.339 | −1,555.550 | .837526 | −1,302.813 | 0 |
| P3–P10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | applicable DFs | 0 | 0 |

Annual cash-flow PV is negative $1,635.085511. There is no terminal value. After adding $552.893754 million of excess assets, unfloored equity is negative $1,082.191757 million, or **negative $9.773158 per share**. The common-equity floor therefore produces **$0.00**.

## Terminal recomputation

| Outcome | Revenue | Net income | D&A | Capex | ΔNWC | Other reinvestment | Net investment | Owner cash | Reinvestment rate | Implied RONC | Balance-sheet RONC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 16,021.367 | 2,401.965 | 688.919 | 1,473.966 | 23.332 | −7.000 | 801.379 | 1,600.586 | 33.36% | 8.99% | 8.73% |
| O2 | 14,588.096 | 1,766.812 | 656.464 | 1,283.752 | 25.494 | −8.498 | 644.284 | 1,122.528 | 36.47% | 8.23% | 7.99% |
| O3 | 9,647.297 | 448.476 | 424.481 | 598.132 | 11.240 | −1.405 | 183.486 | 264.990 | 40.91% | 7.33% | 7.12% |

Terminal values reproduce from `terminal owner cash / (9.27% − 3.00%)`, discounted by the repeated-decimal P10 factor of 0.4120885704.

## Partition check

The final ordered rule remains:

1. Assign O4 if the financial-restructuring condition occurs.
2. Otherwise assign O1 if the durable product-renewal tests pass.
3. Otherwise assign O2 if the international-pivot tests pass.
4. Assign every solvent residual to O3.

| Representative path | P5 renewal | P10 renewal | P5 pivot | P10 pivot | Ordered assignment |
|---|---:|---:|---:|---:|---|
| O1 | 1 | 1 | 0 | 0 | O1 |
| O2 | 0 | 0 | 1 | 1 | O2 |
| O3 | 0 | 0 | 0 | 0 | O3 residual |
| O4 | 0 | 0 | 0 | 0 | O4, tested first |

Because assignment uses first-match ordering and O3 is the residual, each pair is exclusive and every possible future is covered. PFAS compliance, tariffs, macroeconomic conditions, cyber events, partnerships and other cross-cutting shocks continue to be assigned by their resulting operating path.

## Final consistency checks

| Check | Result |
|---|---|
| Independent schedule values versus Refute/Compare | Exact within $0.00000001/share |
| Probability sum | 1.000000000 |
| IDs present and unique | Pass |
| Each outcome has name, probability and value | Pass |
| Changed outcomes represented in change logs | Pass |
| Weighted value from unrounded schedules | 124.620606508079 |
| Weighted value from displayed/JSON values | 124.6248 |
| Both weighted calculations rounded to cents | **$124.62** |
| JSON parses | Pass |
| JSON probabilities and fair values are numeric | Pass |
| JSON matches the final table | Pass |
| Owner-cash bridges and operating balance sheets | Pass |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Product Renewal | 30.0% | **$181.21** |
| O2 | International Pivot | 42.0% | **$130.37** |
| O3 | Managed Retreat | 26.0% | **$59.64** |
| O4 | Financial Restructuring | 2.0% | **$0.00** |

Weighted fair value: **$124.62**

Ledger: No review errors or unsupported applied changes were found; no V rows are added.

```json
[
  {
    "id": "O1",
    "name": "Product Renewal",
    "description": "New leadership and faster product development restore durable full-price Americas demand while international operations remain profitable.",
    "probability": 0.30,
    "fair_value": 181.21
  },
  {
    "id": "O2",
    "name": "International Pivot",
    "description": "Americas demand stays weak but profitable China Mainland and Rest of World growth becomes the substitute profit engine.",
    "probability": 0.42,
    "fair_value": 130.37
  },
  {
    "id": "O3",
    "name": "Managed Retreat",
    "description": "The company remains solvent while weak demand forces an initial below-depreciation harvest followed by maintenance and growth reinvestment at lower margins.",
    "probability": 0.26,
    "fair_value": 59.64
  },
  {
    "id": "O4",
    "name": "Financial Restructuring",
    "description": "A severe operating collapse exhausts liquidity and leaves common equity with no recovery after the operating estate passes to creditors.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```