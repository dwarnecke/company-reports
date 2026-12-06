# GIL — Stage 6: Review

No review-stage correction was required. The Refute-stage changes reproduce from their drivers, the Compare stage made no applied changes, all outcome values agree with the corrected schedules, and the final JSON parses and matches the outcome table.

All amounts below are USD millions except per-share values. The reproducible decimal-arithmetic check is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/GIL/GIL-20261115T074123Z-a95c/workings/06-review-final.ps1).

## Source and change verification

- **R1 — recurring finance costs:** The latest interim filing reports $26.887 million of discounts on accounts-receivable sales and $11.593 million of lease interest. The corrected schedules expense these at derived revenue rates of approximately 0.638% and 0.275%, respectively. These are sourced facts; the rates and valuation effects are derived amounts. [Gildan Activewear, Q3 2026 Financial Statements, Note 9(b), “Finance costs,” lines 558–574](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm), retrieved November 15, 2026, 03:08 CST.
- **R2 — other assets held for sale:** The latest statement of financial position reports $46.712 million of other assets held for sale. Adding that asset once, alongside $49.908 million of excess cash, produces $96.620 million of separately valued excess assets. The asset amount is a sourced fact; the $0.250014 per-share effect is derived. [Gildan Activewear, Q3 2026 Financial Statements, “Consolidated Statement of Financial Position,” lines 14–30](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm), retrieved November 15, 2026, 03:08 CST.
- **R3 — O3 terminal return:** Gildan identifies vertical integration, scale investment and process efficiency as competitive mechanisms, but O3 specifically assumes persistent channel contraction and underutilization. Capping O3’s terminal return on incremental capital at the 9.56% hurdle is therefore consistent with that outcome’s erosion mechanism. The business characteristics are sourced facts; applying the cap in O3 is a judgment. [Gildan Activewear, 2025 Annual Information Form, “Business Overview and Strategy,” pp. 10–11, and “Competitive Environment,” pp. 14–15](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/exhibit993-annualinformati.htm), retrieved November 15, 2026, 03:08 CST.

The Compare stage adopted no discrepancy, outcome change or probability change.

## Timing and constants checked

- Valuation date: November 15, 2026.
- P1–P10 end dates: November 15 of 2027 through 2036.
- Equity hurdle: 9.56%.
- Terminal growth: 2.00%.
- Diluted shares: 186.837581 million, held constant.
- Excess assets after R2: $96.620 million.
- All discount factors were rebuilt through repeated decimal multiplication.
- All operating balance-sheet roll-forward residuals were zero.
- O6’s unfloored value recomputed to negative $3.435641 per share; the common-equity floor therefore remains $0.00.

## Recomputed changed schedules

Only lines changed by R1 are reprinted. “Owner CF” is normalized net income attributable to common plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing.

| Outcome / line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **O1 AR-sale cost** | 35.721 | 37.352 | 39.439 | 41.442 | 43.337 | 44.982 | 46.461 | 47.819 | 49.045 | 50.126 |
| O1 lease interest | 15.402 | 16.105 | 17.005 | 17.869 | 18.686 | 19.395 | 20.033 | 20.619 | 21.147 | 21.613 |
| O1 net income | 747.276 | 824.236 | 916.209 | 982.582 | 1,020.253 | 1,050.749 | 1,070.369 | 1,091.975 | 1,102.287 | 1,127.314 |
| O1 owner CF | 725.827 | 756.206 | 839.312 | 921.690 | 946.453 | 986.795 | 1,010.625 | 1,016.401 | 1,028.982 | 1,056.724 |
| **O2 AR-sale cost** | 34.445 | 34.613 | 35.221 | 36.018 | 36.835 | 37.611 | 38.363 | 39.130 | 39.913 | 40.711 |
| O2 lease interest | 14.852 | 14.924 | 15.186 | 15.530 | 15.882 | 16.217 | 16.541 | 16.872 | 17.209 | 17.554 |
| O2 net income | 647.170 | 658.611 | 682.646 | 690.627 | 695.493 | 697.509 | 703.369 | 704.187 | 709.113 | 719.165 |
| O2 owner CF | 624.115 | 648.018 | 656.414 | 670.549 | 658.209 | 661.348 | 667.863 | 652.881 | 656.780 | 665.786 |
| **O3 AR-sale cost** | 32.213 | 30.931 | 30.151 | 29.999 | 30.293 | 30.814 | 31.431 | 32.059 | 32.700 | 33.354 |
| O3 lease interest | 13.889 | 13.337 | 13.001 | 12.935 | 13.061 | 13.286 | 13.552 | 13.823 | 14.100 | 14.382 |
| O3 net income | 436.761 | 348.743 | 296.516 | 307.683 | 331.527 | 366.076 | 393.026 | 408.030 | 419.026 | 430.267 |
| O3 owner CF | 459.320 | 375.496 | 329.381 | 336.331 | 341.109 | 361.782 | 384.008 | 394.282 | 405.507 | 390.753 |
| **O4 AR-sale cost** | 31.256 | 28.422 | 27.700 | 28.678 | 29.984 | 31.045 | 31.905 | 32.626 | 33.279 | 33.944 |
| O4 lease interest | 13.477 | 12.255 | 11.944 | 12.365 | 12.929 | 13.386 | 13.757 | 14.068 | 14.349 | 14.636 |
| O4 net income | 198.591 | 55.300 | 57.082 | 127.320 | 212.560 | 299.003 | 347.413 | 385.030 | 395.633 | 406.616 |
| O4 owner CF | 119.533 | 95.268 | 79.414 | 96.426 | 169.705 | 288.383 | 322.864 | 365.470 | 378.744 | 363.209 |
| **O5 AR-sale cost** | 29.661 | 26.328 | 25.300 | 25.920 | 27.082 | 28.022 | 28.789 | 29.365 | 29.952 | 30.551 |
| O5 lease interest | 12.789 | 11.352 | 10.909 | 11.176 | 11.677 | 12.083 | 12.413 | 12.661 | 12.915 | 13.173 |
| O5 net income | (36.203) | (408.651) | (243.121) | (54.339) | 80.791 | 173.082 | 232.819 | 277.337 | 304.316 | 313.420 |
| O5 owner CF | (161.555) | (424.610) | (170.743) | (32.816) | 73.121 | 179.483 | 234.657 | 263.838 | 288.654 | 273.880 |

## Terminal and valuation recomputation

Terminal cash flow is the next-period cash flow used to calculate terminal value at P10.

| ID | Terminal revenue | Terminal net income | Standard net investment | Additional R3 investment | Terminal owner CF | Terminal RONIC | PV explicit CF | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 8,015.449 | 1,150.398 | 138.463 | — | 1,080.915 | 19.806% | 5,640.014 | 5,737.853 | 96.620 | 11,474.487 | 61.414233 |
| O2 | 6,509.894 | 734.652 | 108.498 | — | 680.206 | 17.281% | 4,096.348 | 3,610.756 | 96.620 | 7,803.724 | 41.767420 |
| O3 | 5,333.545 | 440.389 | 132.516 | 52.200 | 373.890 | 9.560% after cap | 2,368.933 | 1,984.731 | 96.620 | 4,450.284 | 23.818995 |
| O4 | 5,427.860 | 416.386 | 88.229 | — | 372.111 | 14.314% | 1,248.762 | 1,975.288 | 96.620 | 3,320.670 | 17.773031 |
| O5 | 4,885.334 | 321.429 | 80.369 | — | 281.098 | 13.145% | (15.949) | 1,492.163 | 96.620 | 1,572.834 | 8.418189 |

O3’s uncapped terminal RONIC was 15.773%. R3 adds $52.200 million of terminal reinvestment, reducing the return to 9.56% and its value by $0.744231 per share.

## Checked prior change log

These are validations of earlier changes, not new Review-stage changes.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 22% → 22% | $64.546556 → $61.164219 |
| R1 | O2 | 39% → 39% | $44.358534 → $41.517406 |
| R1 | O3 | 18% → 18% | $26.661367 → $24.313213 |
| R1 | O4 | 11% → 11% | $19.860557 → $17.523017 |
| R1 | O5 | 7% → 7% | $10.338147 → $8.168175 |
| R2 | O1 | 22% → 22% | $61.164219 → $61.414233 |
| R2 | O2 | 39% → 39% | $41.517406 → $41.767420 |
| R2 | O3 | 18% → 18% | $24.313213 → $24.563227 |
| R2 | O4 | 11% → 11% | $17.523017 → $17.773031 |
| R2 | O5 | 7% → 7% | $8.168175 → $8.418189 |
| R3 | O3 | 18% → 18% | $24.563227 → $23.818995 |

Derived weighted effects were:

- R1: −$2.683849 per share.
- R2: +$0.242514 per share.
- R3: −$0.133962 per share.
- Original weighted value: $39.207448.
- Corrected exact weighted value: $36.632151.

## Final checks

- Probability sum: 1.000000000.
- Every outcome has an ID, distinct name, probability and value.
- All 11 applied outcome-value changes are present in the checked change log.
- Recomputed values match the Refute-stage corrected values within $0.000001 per share.
- Exact-value weighted result: $36.632151.
- Weighted result using the cent-rounded outcome table: $36.632200.
- Both round to $36.63.
- The final JSON parses as an array of six objects, contains exactly `name`, `probability` and `fair_value`, and matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform conversion | 0.22 | $61.41 |
| O2 | Cost-led plateau | 0.39 | $41.77 |
| O3 | Channel contraction | 0.18 | $23.82 |
| O4 | Integration fracture | 0.11 | $17.77 |
| O5 | Control remediation | 0.07 | $8.42 |
| O6 | Creditor restructuring | 0.03 | $0.00 |

**Weighted fair value: $36.63 per share**

**Ledger:** No rows. The review found no arithmetic, transcription, formula or table/JSON inconsistency requiring correction, and no larger unsupported applied change remains.

```json
[
  {"name":"Platform conversion","probability":0.22,"fair_value":61.41},
  {"name":"Cost-led plateau","probability":0.39,"fair_value":41.77},
  {"name":"Channel contraction","probability":0.18,"fair_value":23.82},
  {"name":"Integration fracture","probability":0.11,"fair_value":17.77},
  {"name":"Control remediation","probability":0.07,"fair_value":8.42},
  {"name":"Creditor restructuring","probability":0.03,"fair_value":0.00}
]
```