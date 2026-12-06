# RDDT — Review

Valuation date: **November 10, 2026**. Security: **Reddit, Inc. Class A common stock (NYSE: RDDT)**. Schedule units are USD millions except per-share values.

The corrected valuations reproduce to the cent. Probabilities total exactly 1.00, and the probability-weighted value is **$121.67 per share**. No valuation, probability, or schedule correction is required.

One larger problem remains unapplied: the revised partition is exclusive but not fully exhaustive because O3’s residual rule retains a viability qualifier. Certain late-onset impairment paths therefore receive no outcome.

## Constants and source verification

- Equity hurdle: **9.39% = 4.98% Treasury 10-year yield + 4.41% implied ERP**, without intermediate rounding. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 10, 2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Aswath Damodaran, “Damodaran Online,” November 1, 2026 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444). Sourced facts, retrieved 2026-11-10 19:35 CST.
- Diluted shares: **206.270303 million**, consistent with the reported 206.3 million fully diluted count and filed outstanding awards. [Reddit, “Reddit Reports Third Quarter 2026 Results,” “Managed Share Count and Dilution”](https://investor.redditinc.com/news-events/news-releases/news-details/2026/Reddit-Reports-Third-Quarter-2026-Results/); [Q3 2026 Form 10-Q, Note 10, pp. 18–19](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm). Derived count, reopened 2026-11-10 20:02 CST.
- Base excess assets: **$2,533.432 million**; valuation-date stub owner cash: **$117.440 million**; corrected excess assets: **$2,650.872 million**.
- Discount factors independently rebuilt by repeated decimal multiplication: `DF1 = 1.093900000`, `DF10 = 2.453444416`, and `DF11 = 2.683822847`.

## Recheck of applied changes

### R1 — Valuation-date stub

The filed Q3 figures reproduce:

- Working-capital investment:  
  `−(−80.007 + 10.186 − 0.998 + 18.927 − 2.046) = $53.938 million`
- Q3 owner cash:  
  `$283.264 + $4.260 − $1.229 − $53.938 = $232.357 million`
- Guided Q4 midpoint revenue earned over 41/92 days:  
  `$1,015 × 41/92 = $452.337 million`
- Estimated stub owner cash:  
  `$1,015 × ($232.357 / $894.957) × 41/92 = $117.440 million`

The first three inputs are sourced facts; the stub is a derived estimate because November 10 cash and intervening financing activity were not reported. [Reddit Q3 2026 Form 10-Q, pp. 10–11, three-month cash-flow column](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm); [Q3 results, “Financial Outlook”](https://investor.redditinc.com/news-events/news-releases/news-details/2026/Reddit-Reports-Third-Quarter-2026-Results/). Reopened 2026-11-10 20:02 CST.

The reproduced effect is **+$0.569350** for O1–O5, zero for O6 after the equity floor, and **+$0.563656 weighted**.

### R2 — Federal NOL

The valuation-date NOL estimate reproduces as:

`$1,700 − $751.612 − (41/92 × $495) = $727.790174 million`

The $1.7 billion federal NOL, 80% federal taxable-income limitation, and possible Section 382 restriction are filed facts. The valuation-date balance and its modeled availability are judgments; state NOLs and R&D credits remain excluded. [Reddit 2025 Form 10-K, Note 15, pp. 93–95](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm); [Q3 2026 Form 10-Q, Note 12, p. 20](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm). Reopened 2026-11-10 20:02 CST.

Reproduced per-share effects:

| Outcome | NOL effect |
|---|---:|
| O1 | +$0.677347 |
| O2 | +$0.677347 |
| O3 | +$0.677347 |
| O4 | +$0.673541 |
| O5 | +$0.545323 |
| O6 | $0.000000 |
| Weighted | **+$0.662081** |

### R3–R5 and C2

- Applying the terminal capex rate in P10 reproduces effects of **−$0.039005 O1, −$0.025080 O2, −$0.013401 O3, and −$0.004347 O4**, or **−$0.016423 weighted**.
- The corrected pre-fade sensitivities reproduce: O1 $366.1376→$368.3363; O2 $191.3773→$192.3871; O3 $102.5115→$102.9323; O4 $43.3289→$43.4844; O5 $10.9038→$10.9383.
- Every representative outcome passes its intended first-match test. O5 also meets the raw O4 test, but first-match precedence assigns it exclusively to O5.
- The compare-stage Shopify, Smartly, HubSpot, CRM and measurement topic is supported by primary company announcements but does not establish company-wide advertiser retention or incremental returns; its $0 valuation effect remains appropriate. [Shopify integration](https://redditinc.com/news/building-shopping-momentum-with-shopify-ga-new-retail-research), [Max/Smartly integration](https://redditinc.com/news/performance-unlocked-reddit-max-campaigns-are-now-available-to-all-advertisers), [lead generation/HubSpot](https://redditinc.com/news/reddit-launches-enhanced-capabilities-for-lead-generation). Reopened 2026-11-10 20:02 CST.

## Period-1 timing

Period 1 ends November 10, 2027. Revenue is reconstructed from the remaining 51/92 of guided Q4 2026, the next Q1–Q3, and 41/92 of the next Q4.

| ID | Q4 2026 remainder | Q1 2027 | Q2 2027 | Q3 2027 | Q4 2027 stub | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 562.663 | 928.775 | 1,086.622 | 1,163.444 | 578.991 | **4,320.496** |
| O2 | 562.663 | 895.605 | 1,046.377 | 1,127.646 | 560.898 | **4,193.188** |
| O3 | 562.663 | 849.166 | 990.033 | 1,073.948 | 533.758 | **4,009.568** |
| O4 | 562.663 | 716.484 | 853.199 | 939.705 | 470.430 | **3,542.482** |
| O5 | 562.663 | 597.070 | 724.415 | 805.461 | 407.103 | **3,096.712** |

## Changed schedule rows

Only rows changed by the NOL correction or P10 capex fade are reprinted.

| ID | Period end | Revenue | Operating income | NOL shield | Cash tax | Net income | D&A | Capex | WC investment | Owner cash |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 P1 | 2027-11-10 | 4,320.496 | 1,296.149 | 152.836 | 119.355 | 1,176.793 | 21.602 | 9.505 | 148.975 | **1,039.916** |
| O1 P10 | 2036-11-10 | 15,184.222 | 7,136.585 | 0 | 1,784.146 | 5,352.438 | 53.145 | 83.513 | 41.866 | **5,280.204** |
| O2 P1 | 2027-11-10 | 4,193.188 | 1,216.025 | 152.836 | 102.529 | 1,113.495 | 20.966 | 9.225 | 130.134 | **995.103** |
| O2 P10 | 2036-11-10 | 10,577.003 | 4,442.341 | 0 | 1,110.585 | 3,331.756 | 37.020 | 52.885 | 34.686 | **3,281.204** |
| O3 P1 | 2027-11-10 | 4,009.568 | 1,122.679 | 152.836 | 82.927 | 1,039.752 | 20.048 | 8.821 | 102.958 | **948.021** |
| O3 P10 | 2036-11-10 | 6,781.660 | 2,237.948 | 0 | 559.487 | 1,678.461 | 23.736 | 30.517 | 7.897 | **1,663.782** |
| O4 P1 | 2027-11-10 | 3,542.482 | 850.196 | 142.833 | 35.708 | 814.487 | 15.941 | 6.376 | 47.999 | **776.053** |
| O4 P2 | 2028-11-10 | 3,664.636 | 806.220 | 10.003 | 175.427 | 630.792 | 15.391 | 6.596 | 22.232 | **617.355** |
| O4 P10 | 2036-11-10 | 4,399.417 | 703.907 | 0 | 175.977 | 527.930 | 10.999 | 13.198 | 6.872 | **518.858** |
| O5 P1 | 2027-11-10 | 3,096.712 | 464.507 | 78.037 | 19.509 | 444.998 | 12.387 | 4.645 | 5.016 | **447.724** |
| O5 P2 | 2028-11-10 | 2,801.220 | 140.061 | 23.530 | 5.883 | 134.178 | 9.804 | 4.202 | −19.267 | **159.047** |
| O5 P8 | 2034-11-10 | 2,041.079 | 40.822 | 6.858 | 1.715 | 39.107 | 3.062 | 2.449 | −7.301 | **47.021** |
| O5 P9 | 2035-11-10 | 2,021.203 | 80.848 | 13.582 | 5.013 | 75.836 | 3.032 | 2.830 | −3.578 | **79.615** |
| O5 P10 | 2036-11-10 | 2,021.203 | 101.060 | 16.978 | 8.287 | 92.773 | 3.032 | 3.032 | 0 | **92.773** |

## Terminal-value recomputation

Terminal owner cash is `net income + D&A − capex − working-capital investment`. Terminal value is `terminal owner cash / (r − g)` and is discounted by `DF10 = 2.453444416`.

| ID | Terminal revenue | Net income | D&A | Capex | WC investment | Owner cash | Terminal value | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 15,715.670 | 5,539.774 | 55.005 | 86.436 | 63.774 | 5,444.569 | 92,437.498 | **37,676.622** |
| O2 | 10,894.313 | 3,431.709 | 38.130 | 54.472 | 39.664 | 3,375.703 | 52,827.909 | **21,532.140** |
| O3 | 6,951.202 | 1,720.422 | 24.329 | 31.280 | 22.040 | 1,691.431 | 24,549.069 | **10,005.961** |
| O4 | 4,443.411 | 533.209 | 11.109 | 13.330 | 7.039 | 523.949 | 6,244.917 | **2,545.367** |
| O5 | 2,021.203 | 75.795 | 3.032 | 3.032 | 0 | 75.795 | 807.190 | **329.003** |

O5 also has a finite P11 NOL-shield present value of **$5.161 million**; it is not capitalized into terminal value.

## Per-share recomputation

| Outcome | PV owner cash | PV terminal | P11 shield | Excess assets | Unfloored equity | Earlier value | Recomputed value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 17,971.063 | 37,676.622 | 0 | 2,650.872 | 58,298.557 | $282.63 | **$282.631847** |
| O2 | 12,441.473 | 21,532.140 | 0 | 2,650.872 | 36,624.485 | $177.56 | **$177.555782** |
| O3 | 7,962.447 | 10,005.961 | 0 | 2,650.872 | 20,619.279 | $99.96 | **$99.962424** |
| O4 | 3,558.215 | 2,545.367 | 0 | 2,650.872 | 8,754.454 | $42.44 | **$42.441660** |
| O5 | 424.775 | 329.003 | 5.161 | 2,650.872 | 3,409.810 | $16.53 | **$16.530787** |
| O6 | −2,847.917 | 0 | 0 | 2,650.872 | −197.045 | $0.00 | **$0.000000 after floor** |

The full-precision weighted result is **$121.668480846**. Using the displayed two-decimal outcome values gives **$121.6682**; both round to **$121.67**.

The prior change logs cover every changed outcome: O1–O5 appear in R1–R3 with sequential before-and-after values; O6 appears with its unchanged floored value. R4 changed only a sensitivity, R5 changed only the assignment rule, and C2 changed only topic coverage.

## JSON validation

The final JSON parses successfully; all six IDs are unique; probabilities and fair values are numeric; probabilities total exactly **1.00**; and every ID, name, probability and fair value matches the final table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Data Tollgate | 8% | **$282.63** |
| O2 | Direct Habit | 28% | **$177.56** |
| O3 | Profitable Core | 42% | **$99.96** |
| O4 | Distribution Trap | 15% | **$42.44** |
| O5 | Platform Erosion | 6% | **$16.53** |
| O6 | Corporate Failure | 1% | **$0.00** |

**Weighted fair value: $121.67 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Assumption | The amended partition remains incomplete. A non-formal future with stable network measures, failed O1/O2/O4 tests, positive owner cash through P8, and permanent negative owner cash only at P9–P10 fails O5 because it has fewer than three consecutive non-positive endpoints. If it is also nonviable, unrecovered and non-positive at P10, it fails O3’s qualified residual. First-match ordering makes assigned paths exclusive, but this counterexample proves the set is not jointly exhaustive. | Confirmed; larger partition defect left unchanged under the Review rules | No | Not computable: the omitted future has no assigned probability or representative operating path, so neither an outcome nor weighted per-share effect can be derived. |

```json
[
  {
    "id": "O1",
    "name": "Data Tollgate",
    "description": "Long-duration AI data licensing becomes a distinct cash engine while ads remain healthy and Reddit retains pricing leverage over access.",
    "probability": 0.08,
    "fair_value": 282.63
  },
  {
    "id": "O2",
    "name": "Direct Habit",
    "description": "Direct visits and advertiser automation compound together, sustaining content, monetization and positive owner cash without search dependence.",
    "probability": 0.28,
    "fair_value": 177.56
  },
  {
    "id": "O3",
    "name": "Profitable Core",
    "description": "Advertising tools and data licensing improve monetization, but Reddit remains a mixed-channel platform with moderate growth and margins.",
    "probability": 0.42,
    "fair_value": 99.96
  },
  {
    "id": "O4",
    "name": "Distribution Trap",
    "description": "Search, answer engines and avoidance capture discovery and constrain pricing while Reddit remains cash-generative at a lower level.",
    "probability": 0.15,
    "fair_value": 42.44
  },
  {
    "id": "O5",
    "name": "Platform Erosion",
    "description": "Engagement or economics deteriorate enough that owner cash remains impaired without a formal corporate failure.",
    "probability": 0.06,
    "fair_value": 16.53
  },
  {
    "id": "O6",
    "name": "Corporate Failure",
    "description": "A formal insolvency, restructuring or liquidation event leaves common equity with no recovery after pre-event cash flows.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```