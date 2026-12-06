# IREN — Refutation

**Valuation date:** 24 November 2026  
**Corrected probability-weighted value:** **$11.10 per share**, versus **$11.32** modeled.  
**Net correction:** **−$0.22 per share**.

Unless identified as sourced (`S`) or judgment (`J`), figures are derived (`D`). Valuation outputs are derived; outcome probabilities and forecast paths remain judgments. All linked sources were retrieved 24 November 2026.

The recomputation is reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261124T202017Z-d8dd/workings/04-refute-recompute.ps1:1). It uses `[decimal]` arithmetic, repeated-multiplication discount factors and verifies the known calculation `$100 / 1.10 = $90.9090909091`.

## Audit scope and evidence cutoff

IREN’s official news and SEC-filing indexes showed no company disclosure later than the 5 November 2026 Q1 release and Form 10-Q as of the valuation date. No post-valuation evidence was used. [IREN, Investor News](https://www.iren.com/investors/news); [IREN, SEC Filings](https://www.iren.com/investors/sec-filings).

The principal primary sources were:

- [IREN Limited, FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm), consolidated statements pp. F-5–F-10, Notes 13–15, 23 and 28, and MD&A pp. 110–121.
- [IREN Limited, Q1 FY2027 Form 10-Q](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817), condensed statements, Notes 4, 13, 19, 21 and 25, and MD&A pp. 45–52.
- [IREN, “Reports Q1 FY27 Results”](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), pp. 1–3 and notes 1–12.

## Baseline recomputation

The trailing baseline independently bridges FY2026 plus Q1 FY2027 less Q1 FY2026. It reproduces the research-stage baseline.

| TTM line, USD millions | Recomputed value | Classification |
|---|---:|---|
| Revenue | 695.007 | D |
| Operating loss | (1,156.714) | D |
| Net loss | (1,350.621) | D |
| D&A | 480.729 | D |
| PP&E capex | 8,877.087 | D |
| Working-capital investment including deferred revenue; negative is a cash source | (2,268.518) | D |
| SBC | 239.023 | D |
| Acquisition cash expenditure, net | 79.483 | D |
| Purchased intangibles | 172.573 | D |
| Other prepayments and deposits | 540.439 | D |
| ROU-asset deposits | 10.184 | D |
| R&D expense | 7.000 | D |
| Cash from operations | 2,487.418 | D |
| Impairment | 624.805 | D |
| Net disposal gain/(loss) input | (16.908) | D |
| Operating loss normalized for impairment and disposal effects | (515.001) | D |

The source figures come from IREN’s FY2026 Form 10-K financial statements and Q1 FY2027 Form 10-Q statements of operations and cash flows. No baseline error was found.

## Corrections

### 1. Capped calls are not independent excess assets

The model added all `$410 million` of derivative assets to equity value. The filing divides these into `$384 million` of capped-call assets and `$26 million` of interest-rate swaps. The capped calls protect against conversion dilution or cash paid above convertible-note principal; the model already treats the convertibles as debt and holds the common-share count constant. Adding their carrying value therefore duplicates protection already embedded in the model conventions.

The `$384 million` capped-call asset is removed. The `$26 million` financing-swap asset is retained as an offset to financing obligations. [IREN Q1 FY2027 Form 10-Q, Note 13, pp. 27–28](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817).

Effect on every unfloored value:

`−$384m / 464.564m shares = −$0.826581 per share (D)`.

Only O1 is above the equity floor, so the weighted effect is:

`−$0.826581 × 0.25 = −$0.206645`, or **−$0.21 per share**.

### 2. Post-quarter ATM proceeds were $630 million, not $700 million

The model inferred approximately `$700 million` from rounded cumulative ATM totals of `$3.7 billion − $3.0 billion`. Note 25 gives the exact subsequent-event amount: 17,374,990 shares for approximately `$630 million` gross proceeds. [IREN Q1 FY2027 Form 10-Q, Note 25, “ATM Facility”](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R31.htm).

The `$70 million` correction reduces every unfloored value by:

`−$70m / 464.564m = −$0.150679 per share (D)`.

Weighted effect: `−$0.150679 × 0.25 = −$0.037670`, or **−$0.04 per share**.

The corrected DCF excess-assets bridge is:

| Excess-assets component, USD millions | Amount | Classification |
|---|---:|---|
| September unrestricted cash | 3,522 | S |
| Exact subsequent ATM gross proceeds | 630 | S |
| Minimum operating cash | (500) | J |
| Assets held for sale | 70 | S |
| Financing interest-rate swap asset | 26 | S/D |
| Capped-call asset | — | D; excluded |
| **Corrected excess assets** | **3,748** | **D/J** |

September balance-sheet amounts are from [IREN Q1 balance sheet](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R2.htm).

### 3. The newest Treasury observation changes `r` by one basis point

Treasury has posted the 24 November 2026 curve. Its 10-year nominal par yield is `4.91%`, rather than the model’s 23 November observation of `4.92%`. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 24 November 2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).

Damodaran’s required trailing-12-month adjusted-payout ERP remains `4.41%`, dated 1 November 2026. [Aswath Damodaran, “Equity Risk Premiums,” 1 November 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

Therefore:

`r = 4.91% + 4.41% = 9.32% (D)`, replacing `9.33%`.

This raises O1 by `$0.109903` because its positive terminal cash flow is discounted at the lower rate. The weighted effect is **+$0.03 per share**. It makes O2–O4’s negative unfloored terminal values slightly worse because `r − g` narrows around negative terminal owner cash flow, but those outcomes remain at zero.

### 4. O2 period-one revenue treated ARR as annual GAAP revenue

At 30 September, operating ARR was approximately `$1 billion`. More than `$4 billion` of contracted ARR was targeted to become operational by January 2027 and could extend to February. IREN expressly says revenue begins after commissioning, testing and customer acceptance, and recognized GAAP revenue may be materially lower than ARR. [IREN Q1 FY2027 results, pp. 1–3 and notes 4–5](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm).

O2’s original `$4.0 billion` first-period AI revenue effectively assumed the target run rate for the whole period. It is replaced by `$3.5 billion (J)`, approximating two months at `$1 billion` annualized and ten months at `$4 billion` annualized. With `$25 million (J)` mining revenue, corrected O2 period-one revenue is `$3.525 billion`.

This lowers O2’s unfloored value from `−$27.26` after the other corrections to `−$27.30`, but its floored value and weighted value remain zero. O1 is unchanged because that outcome assumes continuing expansion toward its period-two `$7 billion` revenue; O3 and O4 already contain financing and customer-failure reductions.

## Outcome and probability challenge

No outcome should be merged or added.

- **O1 versus O2:** These are separate because the cause is whether the research-stage outcome-dependent power, deployment and software barriers become a durable customer-retention barrier. O2 assumes current contracts are delivered but that the barrier fails at renewal. IREN identifies recontracting, pricing, utilization and useful-life risks, while specialist-cloud customers can switch after committed terms. [IREN FY2026 Form 10-K, MD&A pp. 110–112](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm); [CoreWeave Q3 2026 Form 10-Q, pp. 76–78](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm).

- **O3:** Its cause is financing availability, not a weaker numerical version of O2. Of `$15 billion` remaining planned FY2027 capex, `$6 billion` depended on target financing, prepayments and other sources subject to market conditions. [IREN Q1 FY2027 results, “Balance sheet and funding,” p. 2](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm).

- **O4:** Its cause is customer, acceptance, reliability or delivery failure. IREN discloses delays, service credits, termination rights, concentration and parent guarantees. [IREN FY2026 Form 10-K, pp. 112 and 119–121](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm).

- **O5:** Default or restructuring is properly separate. Valuable powered sites can survive while common shareholders recover nothing.

The probabilities have evidence on both sides and total exactly `1.00`. The fact that O2–O4 produce zero equity does not merge them: their causes, operating paths and resolution events remain different. No probability rests on an analyst target, consensus or the share price.

## Moat and persistence test

No new moat was found, and O1’s `R = 15%` remains only an outcome-dependent assumption.

The components exist today: Horizon 1 was delivered; IREN reports more than 5 GW of secured power; it operates integrated construction, cooling and compute; and Mirantis adds a software layer. But the broader 35 GW pipeline is expressly speculative, and Mirantis’ historical contribution was immaterial. [IREN Q1 FY2027 results, p. 2 and notes 8–9](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm); [IREN Q1 Form 10-Q, business-combination note](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R9.htm).

Thus:

- The existing AI contracts provide time-boxed customer captivity.
- Energized sites, deployment know-how and software become a structural moat only in O1, where independent wins and renewals demonstrate that the components protect pricing and utilization across hardware cycles.
- O2–O5 correctly receive no terminal moat.
- The terminal business in O1 is entirely AI Cloud, so the conditional moat is in the segment carrying terminal NOPAT.

`R = 15% (J)` is above corrected `r = 9.32%` but below Damodaran’s January 2026 U.S. Computer Services return on capital of `36.37%`. That benchmark is imperfect because the category is less capital-intensive than IREN, but it does not demonstrate that 15% is impossible. [Damodaran, “Margin/ROIC by Sector,” Computer Services row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html).

The period-10 margins also remain within the cited benchmark range: CoreWeave’s Q3 operating margin was `5.65%`, Equinix’s was `23.34%`, and AWS reported `38.7%`. O1’s `25%` is demanding but bracketed; O2’s `15%`, O3’s `8%` and O4’s `6%` are not contradicted by the comparables. [CoreWeave Q3 2026 Form 10-Q, statements of operations](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); [Equinix Q3 2026 Form 10-Q, statements of operations](https://www.sec.gov/Archives/edgar/data/1101239/000110123926000180/eqix-20260930.htm); [Amazon Q3 2026 earnings release, AWS supplemental table](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm).

## Economics and schedule recomputation

SBC remains expensed and is never added back. The Q1 filing reports `$106 million` of SBC and substantial unrecognized awards, supporting continued forecast expense. [IREN Q1 Form 10-Q, Note 21](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R27.htm).

Opening debt, coupons and financing balances reconcile to Note 19. The evidence does not establish that lenders would provide exactly the model’s `L = 66.61446098%` share of every future investment, particularly for uncommitted development. This is a required modeling convention rather than a corrected error; the no-new-borrowing sensitivity shows its effect. [IREN Q1 Form 10-Q, Note 19](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R50.htm).

Corrected owner cash flow, in USD millions:

| Period | O1 Platform compounding | O2 Contract harvest | O3 Funding reset | O4 Customer unwind |
|---:|---:|---:|---:|---:|
| 1 | (5,665.371) | (5,141.038) | (3,893.119) | (3,091.323) |
| 2 | (2,116.604) | (1,613.839) | (1,233.371) | (1,647.824) |
| 3 | (783.382) | (843.924) | (1,160.436) | (1,579.151) |
| 4 | 278.630 | (736.209) | (1,159.458) | (1,489.001) |
| 5 | 1,432.488 | (785.624) | (1,109.586) | (1,452.543) |
| 6 | 1,657.832 | (875.417) | (1,118.610) | (1,439.210) |
| 7 | 1,931.779 | (923.379) | (1,133.495) | (1,439.568) |
| 8 | 2,199.462 | (920.057) | (1,147.449) | (1,437.304) |
| 9 | 2,355.313 | (930.499) | (1,149.667) | (1,437.681) |
| 10 | 2,459.449 | (940.471) | (1,150.614) | (1,437.721) |

The recomputation uses:

`owner cash flow = normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

All 40 annual operating balance sheets balance with zero residual. Interest is charged on opening debt, working capital rolls from the prior closing balance, and all schedule totals recalculate.

Terminal checks:

| ID | P10 operating margin | P11 NOPAT, $m | `R` | P11 NOPAT reinvested | P11 net investment, $m | P11 owner cash flow, $m | Terminal value, $m | Formula residual |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 25.0% | 4,277.886 | 15.00% | 23.33% | 998.173 | 2,578.076 | 44,296.83 | 0 |
| O2 | 15.0% | 438.312 | 9.32% | 37.55% | 164.602 | (915.076) | (15,722.95) | 0 |
| O3 | 8.0% | 240.260 | 9.32% | 37.55% | 90.226 | (1,136.914) | (19,534.61) | 0 |
| O4 | 6.0% | 62.707 | 9.32% | 37.55% | 23.549 | (1,435.472) | (24,664.46) | 0 |

Every terminal net-investment amount equals `(g / R) × P11 NOPAT`, with `g = 3.50%`. The company’s normalized trailing ROIC proxy remains `−4.36%`; O1 therefore requires a fundamental improvement rather than extrapolation.

O1’s corrected value is:

`[−$1,290.610m explicit PV + $18,170.900m terminal PV + $3,748m excess assets] / 464.564m shares = $44.403548`.

O2’s corrected unfloored value is:

`[−$9,979.582m − $6,449.675m + $3,748m] / 464.564m = −$27.297116`, floored to zero.

### Restructuring recovery

The capped-call and ATM corrections also apply to O5.

| Recovery item, USD millions | Corrected amount |
|---|---:|
| Unrestricted cash including exact ATM proceeds | 4,152 |
| Restricted/project cash | 2,644 |
| PP&E recovery | 6,172 |
| Receivables recovery | 134 |
| Assets held for sale | 70 |
| Intangibles and goodwill recovery | 91 |
| Financing-swap asset | 26 |
| Capped calls | — |
| **Gross recovery** | **13,289** |
| Claims and restructuring costs | (16,522) |
| **Unfloored common recovery** | **(3,233)** |
| **Unfloored per share** | **($6.96)** |
| **Floored value** | **$0.00** |

## Remaining limitations

The corrected `$3.748 billion` excess-assets estimate remains potentially high because no balance sheet exists for 24 November: ATM fees and October–November construction spending are not disclosed. There is no source-supported amount with which to make a further correction.

The fixed `464.564 million` share count, owners funding shortfalls without issuance and borrowing at the historic debt share are policy conventions. They are not predictions of IREN’s likely financing behavior; the company’s recent ATM use shows actual shares can rise.

O1’s terminal moat, 25% margin and 15% return on new capital remain judgments. Their uncertainty is contained in O1’s 0.25 probability and the sensitivity tests, not resolved by current operating history.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The model added the `$384m` capped-call asset despite already treating converts as debt and holding shares constant; IREN Q1 Form 10-Q Note 13, pp. 27–28. | Confirmed, applied | **−$0.21** |
| R2 | Calculation error | Exact post-quarter ATM proceeds were `$630m`, not the `$700m` inferred from rounded cumulative figures; IREN Q1 Form 10-Q Note 25. | Confirmed, applied | **−$0.04** |
| R3 | Calculation error | Treasury’s 24 November 2026 row reports a `4.91%` 10-year yield, making `r = 9.32%`, not `9.33%`; U.S. Treasury daily par-yield curve and Damodaran 1 November ERP. | Confirmed, applied | **+$0.03** |
| R4 | Assumption | O2’s `$4.0bn` first-period AI revenue treated a January/February operating-ARR target too much like full-period GAAP revenue; IREN Q1 results pp. 1–3 and notes 4–5. | Partly confirmed, applied | **$0.00** |
| R5 | Assumption | The five outcomes might overlap or omit a material alternative, but each has a distinct moat, financing, customer-performance or default cause supported by IREN’s 10-K and Q1 filings. | Rejected | $0.00 |
| R6 | Assumption | O1’s `R > r` might lack a qualifying moat, but O1 is explicitly the outcome in which today’s power, deployment and software barriers become durable and the AI segment carries all terminal NOPAT. | Rejected | $0.00 |
| R7 | Calculation error | Independent decimal reconstruction found no other owner-cash-flow, discounting, terminal-reinvestment, balance-sheet or addition error; [refute script](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261124T202017Z-d8dd/workings/04-refute-recompute.ps1:1). | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform compounding | $45.27 | **$44.40** |
| O2 Contract harvest | $0.00 (`−$26.24` unfloored) | **$0.00** (`−$27.30` unfloored) |
| O3 Funding reset | $0.00 (`−$29.28` unfloored) | **$0.00** (`−$30.31` unfloored) |
| O4 Customer unwind | $0.00 (`−$36.22` unfloored) | **$0.00** (`−$37.26` unfloored) |
| O5 Restructuring | $0.00 (`−$5.98` unfloored) | **$0.00** (`−$6.96` unfloored) |
| **Probability-weighted** | **$11.32** | **$11.10** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $57.81 | $35.09 | $21.26 | $23.51 |
| O2 | $0.00 | $0.00 | $0.00 | $0.00 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |
| O5 | n/a—recovery outcome | n/a—recovery outcome | n/a—recovery outcome | n/a—recovery outcome |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 0.25 | **$44.40** |
| O2 | Contract harvest | 0.40 | **$0.00** |
| O3 | Funding reset | 0.20 | **$0.00** |
| O4 | Customer unwind | 0.10 | **$0.00** |
| O5 | Restructuring | 0.05 | **$0.00** |
| **Probability-weighted result** |  | **1.00** | **$11.10** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.25 → 0.25 | $45.27 → $44.44 |
| R1 | O2 | 0.40 → 0.40 | $0.00 (`−$26.24`) → $0.00 (`−$27.06`) |
| R1 | O3 | 0.20 → 0.20 | $0.00 (`−$29.28`) → $0.00 (`−$30.11`) |
| R1 | O4 | 0.10 → 0.10 | $0.00 (`−$36.22`) → $0.00 (`−$37.05`) |
| R1 | O5 | 0.05 → 0.05 | $0.00 (`−$5.98`) → $0.00 (`−$6.81`) |
| R2 | O1 | 0.25 → 0.25 | $44.44 → $44.29 |
| R2 | O2 | 0.40 → 0.40 | $0.00 (`−$27.06`) → $0.00 (`−$27.21`) |
| R2 | O3 | 0.20 → 0.20 | $0.00 (`−$30.11`) → $0.00 (`−$30.26`) |
| R2 | O4 | 0.10 → 0.10 | $0.00 (`−$37.05`) → $0.00 (`−$37.20`) |
| R2 | O5 | 0.05 → 0.05 | $0.00 (`−$6.81`) → $0.00 (`−$6.96`) |
| R3 | O1 | 0.25 → 0.25 | $44.29 → $44.40 |
| R3 | O2 | 0.40 → 0.40 | $0.00 (`−$27.21`) → $0.00 (`−$27.26`) |
| R3 | O3 | 0.20 → 0.20 | $0.00 (`−$30.26`) → $0.00 (`−$30.31`) |
| R3 | O4 | 0.10 → 0.10 | $0.00 (`−$37.20`) → $0.00 (`−$37.26`) |
| R4 | O2 | 0.40 → 0.40 | $0.00 (`−$27.26`) → $0.00 (`−$27.30`) |