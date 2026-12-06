# META — Review Stage

The corrected model passes its final integrity checks after four small financing-timing fixes. The probability-weighted value changes from **$314.46 to $314.45 per share**. Outcomes and probabilities are unchanged.

Notation: **[F]** sourced fact, **[D]** derived calculation, **[J]** judgment. Schedules are USD billions except per-share values. Primary sources were re-opened November 9, 2026, 15:05–15:12 CST. Reproducible calculations are in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261109T192349Z-ae13/workings/06-review-recompute.ps1).

## Findings and corrections

The independent calculation first reproduced the compare-stage rounded values exactly. Four subsequent fixes were applied:

1. **V1 — accrued USD-note interest.** The $15 billion notes accrued interest from November 5, but the compare stage added their cash proceeds without deducting the five-day, 30/360 interest claim existing at the November 9 valuation date. The omitted amount was **$13.751736 million**. [Meta, USD-notes prospectus, pp. S-4 and S-10–S-11](https://www.sec.gov/Archives/edgar/data/1326801/000119312526448015/d135326d424b5.htm).

2. **V2 — accrued preferred dividends.** The preferred proceeds were added to excess assets, but accumulated dividends through November 9 were not deducted. The 6.5% cumulative dividend, initial issue date and 30/360 convention support a **$28.550347 million** accrued claim on the full $14.375 billion face amount. [Meta, mandatory-convertible preferred prospectus, “Dividends,” pp. S-35–S-36](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm).

3. **V3 — final preferred-dividend period.** P3 begins November 10, 2028 and the preferred converts August 15, 2029. That is 275/360 under the filed convention, not the model’s rounded nine months. P3 preferred dividends therefore increase from **$700.781250 million to $713.758681 million**. The prospectus specifies quarterly dates through August 15, 2029 and the 30/360 calculation convention. [Meta, mandatory-convertible preferred prospectus, pp. S-35–S-36](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm).

4. **V4 — maturity-period interest.** The compare calculation charged the outcome refinancing rate for the entire period containing each maturity. The corrected schedule charges the contractual coupon until maturity and the refinancing rate afterward. USD notes use 30/360; euro notes use actual/actual. [Meta, USD-notes prospectus, pp. S-10–S-11](https://www.sec.gov/Archives/edgar/data/1326801/000119312526448015/d135326d424b5.htm); [Meta, euro-notes prospectus, pp. S-4 and S-15](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm).

## Rechecked constants and sources

| Item | Review result |
|---|---:|
| Equity hurdle | 9.2700%, unchanged |
| Opening operating invested capital | $270.714 billion |
| Valuation-date debt | $98.669 billion |
| Financing share, \(L\) | 36.447690% |
| Diluted shares | 2.646241253 billion |
| Compare-stage excess assets | $140.825732 billion |
| Less accrued USD interest | $0.013752 billion |
| Less accrued preferred dividends | $0.028550 billion |
| Corrected excess assets | **$140.783430 billion** |
| Period-1 euro borrowing receipt | $10.028928 billion, unchanged |
| Ten-period discount factor | 2.426662789840 |

The prior applied findings remain supported:

- The Q3 filing reports $12.7 billion payable over ten years plus $75 million of committee costs, and a $4.732 billion carrying value for operating data-center ventures. [Meta, Q3 2026 Form 10-Q, Notes 5 and 10](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).
- The preferred prospectus reports the $41.625 million underwriting discount and approximately $4 million of estimated offering expenses. [Meta, preferred prospectus, cover and “Use of Proceeds”](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm).
- Meta completed the $15 billion USD issuance November 5. [Meta, November 5 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273d8k.htm).
- The euro offering supplies €8.96 billion of estimated net proceeds and a November 12 settlement date. [Meta, euro-notes prospectus, pp. S-4 and S-13](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm).
- The preferred over-allotment added 37.5 million depositary shares and approximately $1.869 billion of net proceeds. [Meta, euro-notes prospectus, “Recent Developments”](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm).

The trailing operating baseline was not changed by refute or compare and therefore required no revision.

## Changed schedules

Only O1–O5 changed. O6 defaults in P2 and remains at the common-equity floor, so its schedule is not reprinted.

### O1 — Agent ecosystem

| P / end date | Revenue | Net income to common | Owner cash | End invested capital | End debt |
|---|---:|---:|---:|---:|---:|
| P1 / 2027-11-09 | 291.800 | 78.455 | 7.074 | 398.813 | 155.432 |
| P2 / 2028-11-09 | 343.287 | 93.531 | 4.832 | 538.382 | 206.301 |
| P3 / 2029-11-09 | 403.798 | 115.236 | 22.841 | 683.766 | 259.290 |
| P4 / 2030-11-09 | 476.602 | 138.791 | 46.279 | 829.334 | 312.347 |
| P5 / 2031-11-09 | 553.932 | 168.552 | 82.193 | 965.222 | 361.875 |
| P6 / 2032-11-09 | 634.996 | 203.642 | 126.712 | 1,086.271 | 405.995 |
| P7 / 2033-11-09 | 714.018 | 242.269 | 176.279 | 1,190.106 | 443.840 |
| P8 / 2034-11-09 | 785.151 | 274.851 | 218.217 | 1,279.220 | 476.320 |
| P9 / 2035-11-09 | 839.892 | 301.766 | 253.626 | 1,354.967 | 503.928 |
| P10 / 2036-11-09 | 882.778 | 322.510 | 282.519 | 1,417.893 | 526.863 |

### O2 — Core compounding

| P / end date | Revenue | Net income to common | Owner cash | End invested capital | End debt |
|---|---:|---:|---:|---:|---:|
| P1 / 2027-11-09 | 281.349 | 82.275 | 16.953 | 389.279 | 151.957 |
| P2 / 2028-11-09 | 315.824 | 96.504 | 20.872 | 508.287 | 195.332 |
| P3 / 2029-11-09 | 347.906 | 110.458 | 44.053 | 612.775 | 233.416 |
| P4 / 2030-11-09 | 377.858 | 124.689 | 70.074 | 698.713 | 264.738 |
| P5 / 2031-11-09 | 404.592 | 137.564 | 93.497 | 768.052 | 290.011 |
| P6 / 2032-11-09 | 429.049 | 151.028 | 115.625 | 823.758 | 310.314 |
| P7 / 2033-11-09 | 450.640 | 160.265 | 122.115 | 883.787 | 332.194 |
| P8 / 2034-11-09 | 468.747 | 165.373 | 123.237 | 950.088 | 356.359 |
| P9 / 2035-11-09 | 485.196 | 169.570 | 121.557 | 1,025.636 | 383.894 |
| P10 / 2036-11-09 | 499.788 | 172.779 | 118.272 | 1,111.403 | 415.155 |

### O3 — Capital sink

| P / end date | Revenue | Net income to common | Owner cash | End invested capital | End debt |
|---|---:|---:|---:|---:|---:|
| P1 / 2027-11-09 | 273.666 | 73.277 | −12.609 | 421.637 | 163.751 |
| P2 / 2028-11-09 | 298.651 | 77.826 | −26.224 | 585.360 | 223.424 |
| P3 / 2029-11-09 | 319.744 | 78.967 | −27.459 | 752.821 | 284.460 |
| P4 / 2030-11-09 | 339.034 | 80.168 | −23.508 | 915.957 | 343.919 |
| P5 / 2031-11-09 | 356.036 | 79.431 | −18.269 | 1,069.689 | 399.950 |
| P6 / 2032-11-09 | 370.282 | 78.152 | −10.331 | 1,208.918 | 450.697 |
| P7 / 2033-11-09 | 383.217 | 77.076 | 1.502 | 1,327.835 | 494.039 |
| P8 / 2034-11-09 | 394.658 | 78.970 | 16.368 | 1,426.339 | 529.941 |
| P9 / 2035-11-09 | 404.472 | 80.778 | 31.207 | 1,504.339 | 558.370 |
| P10 / 2036-11-09 | 412.541 | 82.472 | 42.810 | 1,566.747 | 581.117 |

### O4 — Franchise erosion

| P / end date | Revenue | Net income to common | Owner cash | End invested capital | End debt |
|---|---:|---:|---:|---:|---:|
| P1 / 2027-11-09 | 251.312 | 53.734 | 9.361 | 356.316 | 139.942 |
| P2 / 2028-11-09 | 253.652 | 47.740 | 13.402 | 410.347 | 159.636 |
| P3 / 2029-11-09 | 243.517 | 38.688 | 20.241 | 439.373 | 170.215 |
| P4 / 2030-11-09 | 226.776 | 29.862 | 22.352 | 451.189 | 174.522 |
| P5 / 2031-11-09 | 213.315 | 19.713 | 18.041 | 453.820 | 175.480 |
| P6 / 2032-11-09 | 204.787 | 18.305 | 17.888 | 454.475 | 175.719 |
| P7 / 2033-11-09 | 200.649 | 16.862 | 16.437 | 455.143 | 175.963 |
| P8 / 2034-11-09 | 200.597 | 16.017 | 14.193 | 458.012 | 177.008 |
| P9 / 2035-11-09 | 202.557 | 15.378 | 10.758 | 465.282 | 179.658 |
| P10 / 2036-11-09 | 204.536 | 13.811 | 6.649 | 476.552 | 183.766 |

### O5 — Forced separation

| P / end date | Revenue | Net income to common | Owner cash | End invested capital | End debt |
|---|---:|---:|---:|---:|---:|
| P1 / 2027-11-09 | 261.176 | 63.111 | 3.507 | 380.283 | 148.678 |
| P2 / 2028-11-09 | 274.320 | 64.447 | 12.489 | 462.039 | 178.476 |
| P3 / 2029-11-09 | 247.673 | 20.871 | −9.292 | 509.501 | 195.775 |
| P4 / 2030-11-09 | 254.937 | 45.487 | 25.551 | 540.869 | 207.208 |
| P5 / 2031-11-09 | 265.111 | 58.497 | 39.703 | 570.442 | 217.987 |
| P6 / 2032-11-09 | 275.694 | 66.797 | 46.598 | 602.226 | 229.571 |
| P7 / 2033-11-09 | 285.330 | 72.981 | 51.388 | 636.202 | 241.955 |
| P8 / 2034-11-09 | 292.453 | 77.677 | 53.451 | 674.321 | 255.848 |
| P9 / 2035-11-09 | 299.755 | 79.207 | 52.346 | 716.586 | 271.253 |
| P10 / 2036-11-09 | 307.240 | 80.721 | 51.859 | 762.001 | 287.806 |

## Valuation recomputation

| ID | PV P1–P10 | PV terminal | Excess assets | Unfloored equity | Raw per share | Final per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 620.467 | 567.706 | 140.783 | 1,328.956 | $502.205168 | **$502.21** |
| O2 | 473.627 | 430.811 | 140.783 | 1,045.221 | $394.983374 | **$394.98** |
| O3 | −48.281 | 260.470 | 140.783 | 352.972 | $133.386350 | **$133.39** |
| O4 | 96.480 | 61.119 | 140.783 | 298.382 | $112.756866 | **$112.76** |
| O5 | 176.201 | 263.543 | 140.783 | 580.527 | $219.378145 | **$219.38** |
| O6 | −113.298 | 0.000 | 0.000 | −113.298 | $0.000000 after floor | **$0.00** |

All operating balance sheets balance exactly. Discounting was rebuilt by repeated decimal multiplication; no prior valuation result was used as an input.

## Partition and integrity checks

The ordered assignment remains **O6 → O5 → O4 → O1 → O3 → O2 residual**.

- O6 has modeled funding failure in P2.
- O5 has the structural-separation event in P3.
- O4 has consecutive negative engagement and advertising tests in P3–P4.
- O1 reaches 28.0% agent revenue in P7, has two consecutive positive agent-contribution periods, and has three qualifying late owner-cash margins.
- O3 has five negative pre-borrowing owner-cash periods from P4–P10.
- O2 fails the higher-priority tests and remains the residual.

The ordering keeps every pair exclusive; O2 assigns every remaining future, preserving collective exhaustiveness. The small interest and preferred-dividend corrections do not move a path across any partition threshold.

The final JSON parses successfully, has six unique IDs, uses numeric probabilities and fair values, and matches the rounded table. Probabilities sum to **1.000000000000**.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 20% → 20% | $502.22 → $502.22 |
| V1 | O2 | 41% → 41% | $395.00 → $395.00 |
| V1 | O3 | 24% → 24% | $133.40 → $133.40 |
| V1 | O4 | 10% → 10% | $112.77 → $112.77 |
| V1 | O5 | 4% → 4% | $219.39 → $219.39 |
| V1 | O6 | 1% → 1% | $0.00 → $0.00 |
| V2 | O1 | 20% → 20% | $502.22 → $502.21 |
| V2 | O2 | 41% → 41% | $395.00 → $394.99 |
| V2 | O3 | 24% → 24% | $133.40 → $133.39 |
| V2 | O4 | 10% → 10% | $112.77 → $112.76 |
| V2 | O5 | 4% → 4% | $219.39 → $219.38 |
| V2 | O6 | 1% → 1% | $0.00 → $0.00 |
| V3 | O1 | 20% → 20% | $502.21 → $502.20 |
| V3 | O2 | 41% → 41% | $394.99 → $394.98 |
| V3 | O3 | 24% → 24% | $133.39 → $133.38 |
| V3 | O4 | 10% → 10% | $112.76 → $112.75 |
| V3 | O5 | 4% → 4% | $219.38 → $219.37 |
| V3 | O6 | 1% → 1% | $0.00 → $0.00 |
| V4 | O1 | 20% → 20% | $502.20 → $502.21 |
| V4 | O2 | 41% → 41% | $394.98 → $394.98 |
| V4 | O3 | 24% → 24% | $133.38 → $133.39 |
| V4 | O4 | 10% → 10% | $112.75 → $112.76 |
| V4 | O5 | 4% → 4% | $219.37 → $219.38 |
| V4 | O6 | 1% → 1% | $0.00 → $0.00 |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agent ecosystem | 20% | **$502.21** |
| O2 | Core compounding | 41% | **$394.98** |
| O3 | Capital sink | 24% | **$133.39** |
| O4 | Franchise erosion | 10% | **$112.76** |
| O5 | Forced separation | 4% | **$219.38** |
| O6 | Funding failure | 1% | **$0.00** |

**Weighted fair value: $314.45 per share.**

The exact schedule-weighted value is $314.447753. Weighting the displayed two-decimal outcome values gives $314.448600; both round to $314.45.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The compare stage added the November 5 USD-note proceeds but omitted five days of accrued interest through the valuation date. The filed 30/360 convention gives a $13.751736 million liability; excess assets change from $140.825732 billion to $140.811981 billion. | Confirmed | Yes | O1–O5 −$0.005197 each; O6 $0; weighted **−$0.005145**, exact from stated inputs. |
| V2 | Calculation error | Preferred proceeds were included without the accumulated 6.5% dividend claim through November 9. Deduct $28.550347 million, reducing excess assets to $140.783430 billion. | Confirmed | Yes | O1–O5 −$0.010789 each; O6 $0; weighted **−$0.010681**, exact from stated inputs. |
| V3 | Calculation error | The final preferred accrual was rounded to nine months. The filed 30/360 convention gives 275 days from November 10, 2028 to August 15, 2029, increasing P3 preferred dividends by $12.977431 million. | Confirmed | Yes | O1–O5 −$0.003759 each; O6 $0; weighted **−$0.003721**, exact from stated inputs. |
| V4 | Calculation error | Notes maturing inside a period were charged the refinancing rate for the whole period. Apply the contractual coupon until maturity and the outcome refinancing rate thereafter. | Confirmed | Yes | O1 +$0.001383; O2 +$0.001383; O3 +$0.003841; O4 +$0.004048; O5 +$0.003993; O6 $0; weighted **+$0.002330**, exact from stated inputs. |

```json
[
  {
    "id": "O1",
    "name": "Agent ecosystem",
    "description": "Paid agent products become a material profitable ecosystem while the advertising franchise remains intact and late owner-cash margins exceed the partition thresholds.",
    "probability": 0.20,
    "fair_value": 502.21
  },
  {
    "id": "O2",
    "name": "Core compounding",
    "description": "Agent products remain non-material independently, while Family of Apps advertising compounds and infrastructure and Reality Labs spending normalize.",
    "probability": 0.41,
    "fair_value": 394.98
  },
  {
    "id": "O3",
    "name": "Capital sink",
    "description": "Family of Apps stays competitive, but AI, data-center and Reality Labs investment remains oversized and recurring external financing supports weak pre-borrowing owner cash.",
    "probability": 0.24,
    "fair_value": 133.39
  },
  {
    "id": "O4",
    "name": "Franchise erosion",
    "description": "Competitive, platform, regulatory, trust or technology pressure erodes the core franchise, producing stagnation or decline and a capital-spending retrenchment.",
    "probability": 0.10,
    "fair_value": 112.76
  },
  {
    "id": "O5",
    "name": "Forced separation",
    "description": "A final non-stayed structural remedy forces divestiture or durable operating and data separation, with transition costs and separately capitalized successors.",
    "probability": 0.04,
    "fair_value": 219.38
  },
  {
    "id": "O6",
    "name": "Funding failure",
    "description": "A combined operating, legal and capital-market shock removes refinancing and ordinary equity access, causing restructuring, distressed sale or liquidation with no common recovery.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```