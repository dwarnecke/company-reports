# NTLA — Review

The corrected valuation holds. Independent recomputation produced O1 at $11.994697, O2 at $3.123758 and O3 at the $0 equity floor. The exact probability-weighted value is $3.440233 per share; the required cents-only outcome table and JSON independently produce $3.4380, also $3.44 to the cent.

One presentation error was fixed: compare finding C5 changed lonvo-z COGS to 5%, but the complete income schedules still displayed the former 18%–22% rates. The corrected schedules below carry C5 through every O1–O3 period without changing EBIT, owner cash or valuation.

Calculations are reproduced in [06-review-recompute.ps1](</C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261113T000652Z-40e9/workings/06-review-recompute.ps1>) and its [output](</C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261113T000652Z-40e9/workings/06-review-recompute-output.txt>).

All monetary schedule amounts are USD millions. Sources were re-opened November 12, 2026, 19:30–19:39 CST.

## Control checks

- Valuation date: November 12, 2026.
- Equity hurdle: 9.5100%.
- Diluted shares: 152.357158 million.
- Excess assets: $385.959717 million.
- Debt/invested-capital share: 28.30190852%.
- Ten-period discount factor: 2.480491765341.
- Probability sum: exactly 1.0000000000.
- The baseline was not changed by refute or compare and therefore required no restatement.

## Applied-finding source audit

C4’s central correction is supported. Intellia estimates approximately 7,500 treated U.S. adults with type I/II HAE in its [November 12 HAE Investor Event presentation, slide 48](https://ir.intelliatx.com/static-files/9dc3d61f-3772-4cf4-82a4-3bbf9f68c1e7). At Intellia’s official [March 9 Leerink event](https://ir.intelliatx.com/events/event-details/leerink-global-healthcare-conference), management said successful treatment should shrink the eligible population and described it as a prevalent pool with few new patients; see the [full transcript, market-durability Q&A](https://ng.investing.com/news/transcripts/intellia-therapeutics-at-leerink-global-healthcare-conference-gene-editing-prospects-93CH-2382328).

The 60-patient sustainable flow remains a judgment, not a sourced incidence figure. It derives from 3,612,012 U.S. births reported by [CDC/NCHS, “Births in the United States, 2025,” key findings and Figure 1](https://www.cdc.gov/nchs/products/databriefs/db571.htm), multiplied by 1.62 diagnosed type I/II HAE cases per 100,000 from [Craig et al., “Prevalence and Incidence of Hereditary Angioedema,” Diagnosed Prevalence results](https://pmc.ncbi.nlm.nih.gov/articles/PMC13585417/). Because the latter is pooled prevalence rather than U.S. birth incidence, this limitation is retained as unapplied finding V2.

The timing was rechecked. The 7,500-person estimate concerns adults, while the 60-person proxy is a birth cohort. Starting that flow in T19 is consistent with an approximately 18-year maturation period; adding newborns immediately to the adult treatment pool would overstate capacity. Actual aging-in and treatment eligibility remain unreported.

C5 is supported as a management expectation. At the same official event, Intellia’s CFO described relatively simple chemistry and expected gross margin above 95% at prices equal to two to five times existing annual therapy costs of $650,000–$700,000. The modeled $2.0–$2.25 million prices fall within the resulting $1.3–$3.5 million range. See the [transcript, manufacturing and margin Q&A](https://ng.investing.com/news/transcripts/intellia-therapeutics-at-leerink-global-healthcare-conference-gene-editing-prospects-93CH-2382328). This is a forward management statement, not a reported commercial margin.

## Recomputed finite-pool schedules

Cash is the allocated HAE owner cash for the stated tail period. PV is measured at T10, November 12, 2036.

### O1 — Dual franchise

| Period end | HAE patients | HAE owner cash | Discount factor from T10 | PV at T10 |
|---|---:|---:|---:|---:|
| 2037-11-12 | 380 | 76.134400 | 1.095100000 | 69.522783 |
| 2038-11-12 | 380 | 77.276416 | 1.199244010 | 64.437608 |
| 2039-11-12 | 380 | 78.435562 | 1.313292115 | 59.724384 |
| 2040-11-12 | 380 | 79.612096 | 1.438186196 | 55.355903 |
| 2041-11-12 | 380 | 80.806277 | 1.574957703 | 51.306951 |
| 2042-11-12 | 380 | 82.018371 | 1.724736180 | 47.554155 |
| 2043-11-12 | 380 | 83.248647 | 1.888758591 | 44.075853 |
| 2044-11-12 | 145 | 32.242420 | 2.068379533 | 15.588251 |
| 2045-11-12 onward | 60 | 13.541816 first-year cash | 2.068379533 | 81.736149 terminal PV |

O1’s nex-z/collaboration terminal component has $129.780940 of T11 owner cash and a $1,620.236450 value at T10. HAE represents 36.973642% of combined terminal owner cash based on terminal revenue share.

### O2 — HAE franchise

| Period end | HAE patients | HAE owner cash | Discount factor from T10 | PV at T10 |
|---|---:|---:|---:|---:|
| 2037-11-12 | 380 | 75.782597 | 1.095100000 | 69.201532 |
| 2038-11-12 | 380 | 76.161510 | 1.199244010 | 63.507935 |
| 2039-11-12 | 380 | 76.542318 | 1.313292115 | 58.282782 |
| 2040-11-12 | 380 | 76.925029 | 1.438186196 | 53.487532 |
| 2041-11-12 | 380 | 77.309655 | 1.574957703 | 49.086813 |
| 2042-11-12 | 380 | 77.696203 | 1.724736180 | 45.048167 |
| 2043-11-12 | 380 | 78.084684 | 1.888758591 | 41.341802 |
| 2044-11-12 | 145 | 29.944449 | 2.068379533 | 14.477251 |
| 2045-11-12 onward | 60 | 3.902651 first-year cash | 2.068379533 | 20.941353 terminal PV |

### Valuation recomputation

| Outcome | Explicit-period PV | Corrected terminal value at T10 | PV of terminal value | Excess assets | Unfloored equity | Compare value | Review value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 591.066561 | 2,109.538488 | 850.451720 | 385.959717 | 1,827.477998 | 11.994697 | **11.994697** |
| O2 | (77.489569) | 415.375165 | 167.456781 | 385.959717 | 475.926929 | 3.123758 | **3.123758** |
| O3 | (988.574608) | 39.432177 | 15.896919 | 385.959717 | (586.717972) | 0.000000 | **0.000000** |

The sub-millionth O1/O2 differences from the previously printed six-decimal values are display rounding, not valuation changes.

## Corrected C5 expense schedules

COGS applies 5% to HAE revenue and, in O1, retains the prior 25% nex-z COGS assumption. R&D and SG&A are residual allocations around independently specified EBIT, so owner cash is unchanged.

| ID | T | End date | Revenue | COGS | R&D | SG&A | EBIT | Owner cash |
|---|---:|---|---:|---:|---:|---:|---:|---:|
| O1 | 1 | 2027-11-12 | 132.500 | 5.625 | 340.388 | 246.488 | (460.000) | (495.354) |
| O1 | 2 | 2028-11-12 | 703.500 | 34.425 | 521.116 | 397.959 | (250.000) | (311.800) |
| O1 | 3 | 2029-11-12 | 1,447.353 | 78.430 | 813.783 | 655.139 | (100.000) | (184.705) |
| O1 | 4 | 2030-11-12 | 1,999.601 | 139.743 | 952.083 | 807.775 | 100.000 | 22.385 |
| O1 | 5 | 2031-11-12 | 2,259.041 | 221.794 | 890.866 | 796.380 | 350.000 | 292.133 |
| O1 | 6 | 2032-11-12 | 2,473.494 | 318.272 | 800.939 | 754.283 | 600.000 | 546.391 |
| O1 | 7 | 2033-11-12 | 2,624.590 | 400.761 | 764.962 | 758.867 | 700.000 | 651.777 |
| O1 | 8 | 2034-11-12 | 2,700.447 | 453.426 | 805.394 | 841.628 | 600.000 | 562.071 |
| O1 | 9 | 2035-11-12 | 2,735.933 | 476.357 | 861.358 | 948.218 | 450.000 | 421.303 |
| O1 | 10 | 2036-11-12 | 2,763.602 | 484.540 | 902.416 | 1,046.646 | 330.000 | 306.018 |
| O2 | 1 | 2027-11-12 | 132.500 | 5.625 | 340.388 | 246.488 | (460.000) | (495.354) |
| O2 | 2 | 2028-11-12 | 703.500 | 34.425 | 521.116 | 397.959 | (250.000) | (310.366) |
| O2 | 3 | 2029-11-12 | 1,414.540 | 70.227 | 789.069 | 635.244 | (80.000) | (159.668) |
| O2 | 4 | 2030-11-12 | 1,798.789 | 89.539 | 870.604 | 738.645 | 100.000 | 42.139 |
| O2 | 5 | 2031-11-12 | 1,712.831 | 85.242 | 722.087 | 645.502 | 260.000 | 238.720 |
| O2 | 6 | 2032-11-12 | 1,498.509 | 74.525 | 563.402 | 530.582 | 330.000 | 320.988 |
| O2 | 7 | 2033-11-12 | 1,274.933 | 63.347 | 457.616 | 453.970 | 300.000 | 294.989 |
| O2 | 8 | 2034-11-12 | 1,106.431 | 54.922 | 396.828 | 414.681 | 240.000 | 235.050 |
| O2 | 9 | 2035-11-12 | 1,036.131 | 51.407 | 383.049 | 421.676 | 180.000 | 170.664 |
| O2 | 10 | 2036-11-12 | 1,029.804 | 51.090 | 397.585 | 461.129 | 120.000 | 106.859 |
| O3 | 1 | 2027-11-12 | 30.000 | 0.500 | 260.710 | 188.790 | (420.000) | (446.750) |
| O3 | 2 | 2028-11-12 | 95.800 | 4.040 | 222.128 | 169.632 | (300.000) | (315.895) |
| O3 | 3 | 2029-11-12 | 214.020 | 10.201 | 223.716 | 180.103 | (200.000) | (223.269) |
| O3 | 4 | 2030-11-12 | 337.696 | 16.485 | 227.875 | 193.336 | (100.000) | (124.862) |
| O3 | 5 | 2031-11-12 | 403.430 | 19.771 | 218.411 | 195.247 | (30.000) | (148.625) |
| O3 | 6 | 2032-11-12 | 323.303 | 15.765 | 158.382 | 149.156 | 0.000 | 10.019 |
| O3 | 7 | 2033-11-12 | 220.304 | 10.615 | 101.248 | 100.441 | 8.000 | 23.450 |
| O3 | 8 | 2034-11-12 | 158.099 | 7.505 | 69.728 | 72.866 | 8.000 | 18.331 |
| O3 | 9 | 2035-11-12 | 137.943 | 6.497 | 59.712 | 65.734 | 6.000 | 10.023 |
| O3 | 10 | 2036-11-12 | 137.055 | 6.453 | 58.154 | 67.448 | 5.000 | 6.133 |

## Audited inherited change log

Every outcome altered by compare appears below. No probability changed.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| C4 | O1 | 20% → 20% | $13.2150 → $11.9947 |
| C4 | O2 | 32% → 32% | $4.2502 → $3.1238 |
| C4 | Weighted | — | $4.0448 → $3.4402 |
| C5 | O1 | 20% → 20% | $11.9947 → $11.9947 |
| C5 | O2 | 32% → 32% | $3.1238 → $3.1238 |
| C5 | O3 | 20% → 20% | $0.0000 → $0.0000 |
| C5 | Weighted | — | $3.4402 → $3.4402 |

## JSON and aggregation check

The final JSON:

- Parses successfully.
- Contains six objects.
- Has exactly `name`, `probability`, and `fair_value` in every object.
- Sums to probability 1.0000000000.
- Matches the cents-only outcome table.
- Produces a weighted value of $3.4380, or **$3.44** to the cent.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual franchise | 20% | $11.99 |
| O2 | HAE franchise | 32% | $3.12 |
| O3 | HAE niche | 20% | $0.00 |
| O4 | ATTR rescue | 8% | $0.52 |
| O5 | Funded reset | 14% | $0.00 |
| O6 | Distressed exit | 6% | $0.00 |

**Weighted fair value: $3.44 per share**

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | C5 was applied in the compare narrative, but the retained full income schedules continued to display 18% HAE COGS in O1/O2 and 22% in O3. All O1–O3 rows are corrected to the 5% cap, with the reduction reallocated to residual R&D/SG&A. Before: old COGS presentation. After: schedules printed above. | Confirmed | Yes | O1–O6 and weighted value **$0.0000**; EBIT and owner cash are unchanged. |
| V2 | Assumption | The 60-patient sustainable flow is \(3,612,012\times1.62/100,000\), using pooled diagnosed prevalence as a birth-cohort proxy. It is not a reported U.S. birth-incidence or treatment-eligibility figure, and the systematic review is not primary cohort evidence. The adult-pool maturation timing is also a judgment. | Unresolved | No | Zero-flow lower bound: O1 **−$0.2163**, O2 **−$0.0554**, O3–O6 $0; weighted **−$0.0610** to $3.3792. |

```json
[
  {"name": "Dual franchise", "probability": 0.20, "fair_value": 11.99},
  {"name": "HAE franchise", "probability": 0.32, "fair_value": 3.12},
  {"name": "HAE niche", "probability": 0.20, "fair_value": 0.00},
  {"name": "ATTR rescue", "probability": 0.08, "fair_value": 0.52},
  {"name": "Funded reset", "probability": 0.14, "fair_value": 0.00},
  {"name": "Distressed exit", "probability": 0.06, "fair_value": 0.00}
]
```