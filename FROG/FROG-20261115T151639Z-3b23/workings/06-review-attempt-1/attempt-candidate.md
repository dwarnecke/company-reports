# JFrog Ltd. final review — FROG

The three refute-corrected DCFs reproduce their reported values. No outcome, probability, or valuation changes are required.

Two small presentation errors are fixed:

1. R3’s exact probability-weighted effect rounds to **−$0.2579**, not −$0.2578. The final weighted value is unaffected.
2. Compare included the probability-weighted value as an additional outcome-table row. It is removed because weighted value belongs below the three-outcome table and must not enter `outcomes.json`.

## Recalculation checks

The untouched TTM baseline remains revenue **$642.225 million**, NI **$(21.089) million**, D&A **$20.714 million**, capex **$8.040 million**, and working-capital investment **$(56.572) million**.

Period-1 revenue timing independently reproduces with zero difference for all outcomes using 46/92 of Q4 2026 plus 319/365 of calendar 2027. Repeated decimal discounting at 9.56% also reproduces every explicit PV and terminal PV.

| ID | PV periods 1–10 | Terminal value at P10 | PV terminal | Excess assets | Equity value | Recomputed per share | Earlier value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,249.737566 | 6,622.501746 | 2,657.674844 | 805.888 | 4,713.300410 | **$35.25673909** | $35.2567 |
| O2 | 649.092166 | 2,560.106811 | 1,027.395950 | 805.888 | 2,482.376116 | **$18.56883276** | $18.5688 |
| O3 | (299.836637) | 132.661131 | 53.238212 | 805.888 | 559.289575 | **$4.18363459** | $4.1836 |

The differences from the earlier four-decimal values are only their unprinted decimals.

## Changed schedules

These are the only annual rows changed by R3’s removal of unsupported consolidated Israeli NOL use. Revenue, D&A, capex, working capital and financing are unchanged.

### O1 — AI control plane

| End date | Revenue | Tax before | Tax corrected | NI before | NI corrected | Owner cash before | Owner cash corrected |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 806.210 | 4.031 | 8.062 | 16.124 | 12.093 | 56.435 | 52.404 |
| 2028-11-15 | 945.758 | 4.729 | 16.078 | 52.017 | 40.668 | 94.576 | 83.227 |
| 2029-11-15 | 1,099.139 | 5.496 | 27.478 | 104.418 | 82.435 | 150.582 | 128.599 |
| 2030-11-15 | 1,255.449 | 29.597 | 40.174 | 139.888 | 129.311 | 188.851 | 178.274 |

The original modeled NOL was exhausted during this period, so O1’s later schedule and terminal value do not change.

### O2 — Artifact specialist

| End date | Revenue | Tax before | Tax corrected | NI before | NI corrected | Owner cash before | Owner cash corrected |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 776.452 | 3.882 | 4.659 | 0.000 | (0.776) | 34.940 | 34.164 |
| 2028-11-15 | 872.129 | 4.361 | 9.593 | 21.803 | 16.570 | 57.560 | 52.328 |
| 2029-11-15 | 970.037 | 4.850 | 15.521 | 48.502 | 37.831 | 84.393 | 73.723 |
| 2030-11-15 | 1,059.571 | 5.298 | 22.251 | 79.468 | 62.515 | 114.434 | 97.481 |
| 2031-11-15 | 1,145.574 | 15.764 | 30.071 | 105.953 | 91.646 | 140.320 | 126.013 |

The original modeled NOL was exhausted in period 5, so O2’s subsequent schedule and terminal value do not change.

### O3 — Suite displacement

| End date | Revenue | Tax before | Tax corrected | NI before | NI corrected | Owner cash before | Owner cash corrected |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2035-11-15 | 682.408 | 3.412 | 5.459 | 6.824 | 4.777 | 0.682 | (1.365) |
| 2036-11-15 | 702.880 | 3.514 | 8.435 | 21.086 | 16.166 | 14.058 | 9.137 |
| Terminal | — | — | — | 21.614 | 16.570 | 14.409 | 9.366 |

O3 terminal value changes from **$204.094 million to $132.661 million**.

## Applied-finding review

- **R1:** The full period-5-ratio sensitivity was rerun through periods 6–10 and terminal. Corrections reproduce as O1 **−$0.3152**, O2 **−$0.0764**, O3 floored **$0**, and weighted **−$0.1328**.
- **R2:** Corrected incremental RONIC reproduces as O1 **72.00%**, O2 **36.00%**, and O3 **5.75%**, with no base-value effect.
- **R3:** The source supports withholding consolidated NOL utilization. JFrog says it maintains a full valuation allowance on Israeli deferred tax assets, that their realization is not more likely than not, and that tax expense depends on foreign-jurisdiction income mix. The $239.7 million NOL is specifically Israeli. [JFrog Q3 2026 Form 10-Q, Note 13 p. 20 and MD&A p. 26](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm); [2025 Form 10-K, Note 14 pp. 96–97](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm). Retrieved 2026-11-15.
- **R4:** Outcome-dependent durability remains supported. The filing identifies direct platform, repository, cloud and security competition; customers have no contractual renewal obligation; and pricing, product performance and competing features can affect renewals. [JFrog 2025 Form 10-K, “Competition” and “Renewals,” pp. 23–24](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm). Retrieved 2026-11-15.
- **C5:** The source expressly confirms the launch of Zero-Touch Remediation, the named partner ecosystem, Agent Guard and Microsoft Agent Package Manager support. It discloses no economics that would alter a schedule or probability. [JFrog Q3 2026 results, “Recent Business & Product Highlights,” p. 1](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm). Retrieved 2026-11-15.

Probabilities total exactly **1.000000000000**. The exact weighted value is **$20.69816502**; weighting the cent-rounded JSON outcomes gives $20.699, and both round to **$20.70**.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI control plane | 30% | **$35.26** |
| O2 | Artifact specialist | 50% | **$18.57** |
| O3 | Suite displacement | 20% | **$4.18** |

**Weighted fair value: $20.70 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Calculation error | Refute’s R3 ledger reported a weighted effect of −$0.2578. Exact recomputation gives `0.30(−0.27819877)+0.50(−0.25441706)+0.20(−0.23593768)=−0.25785570`, which rounds to **−$0.2579**. Corrected in this review. | Confirmed | Yes | O1/O2/O3 values: **$0**; final weighted value: **$0**. Reported R3 effect **−$0.2578 → −$0.2579**. |
| **V2** | Calculation error | Compare printed the weighted scenario value as a fourth outcome. The required JSON permits only one object per actual outcome and reports weighted value separately. The row is removed from the outcome table and excluded from JSON. | Confirmed | Yes | O1 **$0**; O2 **$0**; O3 **$0**; weighted **$0**. |

```json
[
  {"name":"AI control plane","probability":0.3,"fair_value":35.26},
  {"name":"Artifact specialist","probability":0.5,"fair_value":18.57},
  {"name":"Suite displacement","probability":0.2,"fair_value":4.18}
]
```