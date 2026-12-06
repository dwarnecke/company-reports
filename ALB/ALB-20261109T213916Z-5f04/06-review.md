# Albemarle Corporation — final review

The corrected probability-weighted scenario value is **$75.71 per share**. One source-input error and one presentation inconsistency were fixed. Outcomes, probabilities, operating drivers, and the partition remain unchanged.

Values are derived amounts unless identified as sourced facts or judgments. Calculations are reproduced in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/ALB/ALB-20261109T213916Z-5f04/workings/06-review-recompute.ps1).

## Findings

### V1 — hurdle rate corrected to 9.29%

The refute stage used a 4.86% November 6 Treasury yield and 4.20% October ERP, producing 9.06%. Reopening the recorded sources shows that the newest values applicable on the November 9, 2026 valuation date are:

- Treasury nominal ten-year par yield: **4.88%**, sourced fact from the November 9 row and 10-year column of the [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Implied U.S. ERP: **4.41%**, sourced fact for November 1, trailing twelve months with adjusted payout, from [Aswath Damodaran/NYU Stern, *Equity Risk Premiums*](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Equity Risk Premiums” line.

Therefore:

`r = 0.0488 + 0.0441 = 0.0929`, or **9.29%**.

The sources were re-opened November 9, 2026 at 16:54–16:56 CT. This factual correction satisfies the policy’s change rule and reduces the weighted value by **$2.25 per share**.

### V2 — prior displayed outcome values did not reproduce the stated total

The Compare table’s displayed outcome cents weighted to **$77.97**, while its total was **$77.96**, which came from unrounded outcome values. The final revised values do not retain that inconsistency:

- Unrounded-value calculation: **$75.710241**, rounding to **$75.71**.
- Displayed-cents calculation:  
  `29% × $118.37 + 43% × $72.52 + 18% × $25.49 + 8% × $70.12 + 2% × $0 = $75.708700`, also rounding to **$75.71**.

## Applied-finding source audit

| Finding | Reopened evidence and reproduction | Review disposition |
|---|---|---|
| R1 | Treasury November 9 is 4.88%, and Damodaran’s November 1 ERP is 4.41%. The prior 9.06% rate is not the newest-published pair required by the model policy. | Overturned and replaced by V1 |
| R2 | [SEC, Albemarle Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm), balance sheet p. 6 and equity roll-forward p. 7: September Albemarle shareholders’ equity is $10,541.570m; $10,533.854m is the June total-equity balance. `1,881.352 debt + 10,541.570 equity − 1,345.999 excess assets = 11,076.923 invested capital`; `L = 16.984428%`. Prior weighted effect of −$0.0080 reproduces. | Confirmed |
| R3 | Same 10-Q, balance sheet p. 6 and Note 7 pp. 14–15: $96.373m current deferred revenue is reported within accrued expenses. Correct NWC is `606.375 + 145.065 + 1,392.595 − 684.046 − 330.110 − 530.903 = $598.976m`. Prior weighted effect of +$0.6751 reproduces. | Confirmed |
| R4 | Same 10-Q, Note 9 pp. 16–17: 2.299769m preferred shares, $18.125 quarterly dividend, payable through March 1, 2027. Two post-valuation payments equal `2.299769 × 18.125 × 2 = $83.366626m`. Prior weighted effect of −$0.2121 reproduces. | Confirmed |
| R5 | [SEC, Albemarle 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm), Note 25 pp. 143–146: Specialties had $2,067.191m of assets, $105.390m of D&A, and $1,366.435m of revenue. Scaling to modeled P3 revenue of $1,623m produces estimated sold assets of $2,455.332m: $1,604.850m PP&E, $131.463m NWC, and $719.019m other assets. The prior O4 effect of +$2.7538 and weighted effect of +$0.2203 reproduce at the prior rate. | Confirmed; estimate remains labeled |
| R6 | Recomputed incremental O1 owner cash versus O2 is $(36.318)m in P4, then $306.818m, $618.319m, $665.805m, $660.527m, $648.860m, and $625.810m in P5–P10. The O1 representative path therefore passes its twelve-month positive-cash test beginning in P5. | Confirmed; $0 value effect |
| R7 | [SEC, *Greenbushes 2025 Technical Report Summary*](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex961greenbushes2025trs.htm), §3.2/Table 3-1, and [IGO, *Greenbushes CY25 Resources and Reserves*](https://www.igo.com.au/site/pdf/d540636a-0924-4769-8efa-8616529286d2/Greenbushes-CY25-Resources-and-Reserves.pdf?Platform=ListPage), p. 46: operating-area leases M01/06 and M01/07 expire December 27, 2026; IGO says Talison has no reason to expect non-renewal. Time-boxed pending renewal remains the supported classification. | Confirmed; central value remains conditional on renewal |
| C5 | [Zimbabwe state post-Cabinet briefing](https://www.zbcnews.co.zw/full-sixteenth-post-cabinet-press-briefing-june-10-2025/), §3.0, states lithium-concentrate exports will no longer be allowed from January 2027. Albemarle’s [Q3 2026 call transcript](https://stockanalysis.com/stocks/alb/transcripts/726142-q3-2026/), RBC Q&A, records implementation and plant-readiness uncertainty. It remains a cross-cutting supply/price condition, not an Albemarle-specific outcome. | Confirmed; $0 central effect |

No applied finding other than R1 failed its source or calculation check.

## Constants and baseline check

**Constants:** `r = 9.29%`; valuation date **November 9, 2026**; diluted shares **137.136849m**; excess assets **$1,345.999m**; opening invested capital **$11,076.923m**; debt **$1,881.352m**; `L = 16.984428%`. Schedules are in USD millions except per-share values.

The TTM baseline was independently re-added and was not changed:

| Line | Recomputed TTM |
|---|---:|
| Revenue | $6,153.172 |
| Common net income | $514.881 |
| D&A | $645.720 |
| Capex | $406.166 |
| Working-capital investment | $(172.748) |
| SBC expense | $36.443 |
| Net borrowing | $(1,732.949) |
| Owner cash before other reinvestment and borrowing | $927.183 |
| Owner cash after reported net borrowing | $(805.766) |

## Value changes

| ID | Compare-stage value | Review value | Exact signed effect |
|---|---:|---:|---:|
| O1 | $122.392008 | $118.370417 | $(4.021591) |
| O2 | $74.505203 | $72.521640 | $(1.983563) |
| O3 | $26.050042 | $25.493179 | $(0.556863) |
| O4 | $71.807938 | $70.121788 | $(1.686150) |
| O5 | $0.000000 | $0.000000 | $0.000000 |
| **Weighted** | **$77.964562** | **$75.710241** | **$(2.254321)** |

## Changed discount schedules

Operating schedules, owner-cash bridges, and balance sheets did not change. Only the discount factors, present values, terminal values, and per-share values changed, so only those schedules are reprinted.

### O1 — Resource expansion

| P | End date | Owner cash | Receipt | Discount factor | PV |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | $982.392 | $0 | 1.092900 | $898.886 |
| 2 | 2028-11-09 | 789.793 | 0 | 1.194430 | 661.230 |
| 3 | 2029-11-09 | 697.296 | 0 | 1.305393 | 534.166 |
| 4 | 2030-11-09 | 668.994 | 0 | 1.426664 | 468.922 |
| 5 | 2031-11-09 | 994.187 | 0 | 1.559201 | 637.626 |
| 6 | 2032-11-09 | 1,301.599 | 0 | 1.704051 | 763.827 |
| 7 | 2033-11-09 | 1,361.376 | 0 | 1.862357 | 730.996 |
| 8 | 2034-11-09 | 1,371.104 | 0 | 2.035370 | 673.639 |
| 9 | 2035-11-09 | 1,354.052 | 0 | 2.224456 | 608.711 |
| 10 | 2036-11-09 | 1,333.869 | 0 | 2.431108 | 548.667 |

### O2 — Core harvest

| P | End date | Owner cash | Receipt | Discount factor | PV |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | $888.477 | $0 | 1.092900 | $812.954 |
| 2 | 2028-11-09 | 721.271 | 0 | 1.194430 | 603.862 |
| 3 | 2029-11-09 | 714.311 | 0 | 1.305393 | 547.200 |
| 4 | 2030-11-09 | 705.313 | 0 | 1.426664 | 494.379 |
| 5 | 2031-11-09 | 687.369 | 0 | 1.559201 | 440.847 |
| 6 | 2032-11-09 | 683.281 | 0 | 1.704051 | 400.974 |
| 7 | 2033-11-09 | 695.571 | 0 | 1.862357 | 373.490 |
| 8 | 2034-11-09 | 710.577 | 0 | 2.035370 | 349.114 |
| 9 | 2035-11-09 | 705.192 | 0 | 2.224456 | 317.018 |
| 10 | 2036-11-09 | 708.059 | 0 | 2.431108 | 291.250 |

### O3 — Conversion retreat

| P | End date | Owner cash | Receipt | Discount factor | PV |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | $44.514 | $0 | 1.092900 | $40.731 |
| 2 | 2028-11-09 | (8.818) | 0 | 1.194430 | (7.382) |
| 3 | 2029-11-09 | 148.192 | 0 | 1.305393 | 113.523 |
| 4 | 2030-11-09 | 221.039 | 0 | 1.426664 | 154.934 |
| 5 | 2031-11-09 | 206.883 | 0 | 1.559201 | 132.685 |
| 6 | 2032-11-09 | 194.411 | 0 | 1.704051 | 114.088 |
| 7 | 2033-11-09 | 201.090 | 0 | 1.862357 | 107.976 |
| 8 | 2034-11-09 | 183.343 | 0 | 2.035370 | 90.078 |
| 9 | 2035-11-09 | 179.590 | 0 | 2.224456 | 80.734 |
| 10 | 2036-11-09 | 196.708 | 0 | 2.431108 | 80.913 |

### O4 — Portfolio transaction

| P | End date | Owner cash | Receipt | Discount factor | PV |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | $888.477 | $0 | 1.092900 | $812.954 |
| 2 | 2028-11-09 | 763.197 | 0 | 1.194430 | 638.963 |
| 3 | 2029-11-09 | (1,219.694) | 2,600.000 | 1.305393 | 1,057.387 |
| 4 | 2030-11-09 | 707.611 | 0 | 1.426664 | 495.990 |
| 5 | 2031-11-09 | 621.459 | 0 | 1.559201 | 398.575 |
| 6 | 2032-11-09 | 591.764 | 0 | 1.704051 | 347.269 |
| 7 | 2033-11-09 | 591.392 | 0 | 1.862357 | 317.550 |
| 8 | 2034-11-09 | 576.312 | 0 | 2.035370 | 283.149 |
| 9 | 2035-11-09 | 555.449 | 0 | 2.224456 | 249.701 |
| 10 | 2036-11-09 | 526.274 | 0 | 2.431108 | 216.475 |

### O5 — Financial restructuring

| P | End date | Owner cash | Common recovery | Discount factor | PV |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | $(570.290) | $0 | 1.092900 | $(521.814) |
| 2 | 2028-11-09 | (1,046.112) | 0 | 1.194430 | (875.825) |

## Terminal and equity-value recomputation

| ID | Explicit PV | P11 terminal cash | Terminal value | PV terminal | Equity incl. excess assets | Unfloored per share | Reported per share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $6,526.670 | $1,380.050 | $20,324.738 | $8,360.277 | $16,232.946 | $118.3704 | **$118.37** |
| O2 | 4,631.087 | 655.057 | 9,647.373 | 3,968.303 | 9,945.389 | 72.5216 | **72.52** |
| O3 | 908.279 | 235.172 | 3,018.892 | 1,241.776 | 3,496.054 | 25.4932 | **25.49** |
| O4 | 4,818.013 | 611.838 | 8,392.839 | 3,452.269 | 9,616.281 | 70.1218 | **70.12** |
| O5 | (1,397.639) | — | — | — | (51.640) | (0.3766) | **0.00 floor** |

The calculation independently re-added each period’s segment revenue, income, owner-cash bridge, debt movement, operating-capital roll-forward, explicit PV, terminal reinvestment, terminal cash, terminal value, excess assets, and share division. All assertions passed.

## Probability, partition, and JSON checks

- Probabilities sum to **1.0000000000** without rescaling.
- There are five unique IDs, and each has a name, numeric probability, and numeric value.
- The final JSON parses into five objects, has five unique IDs, and matches the outcome table.
- No outcome or probability changed.

The ordered partition remains:

1. O5 Financial restructuring.
2. O4 Portfolio transaction.
3. O1 Resource expansion.
4. O3 Conversion retreat.
5. O2 Core harvest as the residual.

Pairwise exclusivity remains intact: O5 overrides every operating or transaction path; O4 precedes operating outcomes; O1 requires successful expansion and precedes O3; O3 requires qualifying retreat in the absence of O1/O4/O5; and O2 contains every remaining future. Zimbabwe and other cross-cutting shocks are assigned according to the business mechanism they ultimately cause. The residual O2 test preserves joint exhaustiveness.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 29% → 29% | $122.39 → **$118.37** |
| V1 | O2 | 43% → 43% | $74.51 → **$72.52** |
| V1 | O3 | 18% → 18% | $26.05 → **$25.49** |
| V1 | O4 | 8% → 8% | $71.81 → **$70.12** |
| V1 | O5 | 2% → 2% | $0.00 → **$0.00** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Resource expansion | 29% | **$118.37** |
| O2 | Core harvest | 43% | **$72.52** |
| O3 | Conversion retreat | 18% | **$25.49** |
| O4 | Portfolio transaction | 8% | **$70.12** |
| O5 | Financial restructuring | 2% | **$0.00** |

**Weighted fair value: $75.71 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute used 4.86% Treasury plus 4.20% ERP. The official November 9 Treasury table reports 4.88%, and Damodaran reports a November 1 trailing adjusted-payout ERP of 4.41%; required `r` is 9.29%. Corrected all discount factors and terminal values. | Confirmed | Yes | O1 **−$4.02**; O2 **−$1.98**; O3 **−$0.56**; O4 **−$1.69**; O5 **$0.00** after floor; weighted **−$2.25**, exact after rounding |
| V2 | Calculation error | Compare’s displayed outcome cents weighted to $77.97, not the stated $77.96. The revised displayed cents weight to $75.708700 and the unrounded values to $75.710241; both round to $75.71. | Confirmed | Yes | O1–O5 **$0.00**; prior displayed weighted total **+$0.01** correction; no additional effect on the revised $75.71 total |

```json
[
  {
    "id": "O1",
    "name": "Resource expansion",
    "description": "Existing resources ramp, then at least one qualifying expansion adds at least 25 kt of annual capacity and completes twelve consecutive months of positive project owner cash.",
    "probability": 0.29,
    "fair_value": 118.37
  },
  {
    "id": "O2",
    "name": "Core harvest",
    "description": "Albemarle harvests current resources and preserves conversion capacity without a qualifying expansion, retreat, transaction, or restructuring.",
    "probability": 0.43,
    "fair_value": 72.52
  },
  {
    "id": "O3",
    "name": "Conversion retreat",
    "description": "Albemarle permanently abandons additional material lithium-conversion capacity and stabilizes around resource and Specialties cash flows.",
    "probability": 0.18,
    "fair_value": 25.49
  },
  {
    "id": "O4",
    "name": "Portfolio transaction",
    "description": "A solvent change of control, core-segment separation, or disposal of at least 25% of the reference assets or revenue occurs.",
    "probability": 0.08,
    "fair_value": 70.12
  },
  {
    "id": "O5",
    "name": "Financial restructuring",
    "description": "A qualifying default, coercive restructuring, bankruptcy, liquidation, or emergency equity issuance occurs and existing common receives no recovery.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```