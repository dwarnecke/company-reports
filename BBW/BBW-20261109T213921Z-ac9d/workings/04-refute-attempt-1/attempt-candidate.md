# BBW — Refute stage

## Findings

The refutation found two applied errors. Correcting them reduces the probability-weighted value from **$24.21 to $24.16 per diluted share**. Outcomes and probabilities remain unchanged.

All primary sources were re-opened on November 9, 2026, approximately 16:30–16:42 CST. The SEC’s filing index showed no company filing after the September 10 Form 10-Q as of the November 9 valuation date. [SEC, Build-A-Bear entity filing page, filings through November 9, 2026](https://www.sec.gov/edgar/browse/?CIK=1113809&owner=include).

### R1 — Segment-baseline transcription error

The earlier weigh and model stages incorrectly used prior-H1 commercial revenue of `$16.260m` and franchise revenue of `$2.158m`. The Form 10-Q reports `$16.251m` and `$2.167m`.

Correct TTM segment revenue is therefore:

- DTC: `485.956 + 220.010 − 234.224 = 471.742`.
- Commercial: `38.750 + 19.034 − 16.251 = 41.533`, not `41.524`.
- Franchise: `5.126 + 1.517 − 2.167 = 4.476`, not `4.485`.
- Total: `471.742 + 41.533 + 4.476 = 517.751`.
- External revenue remains `$46.009m` because the two errors offset.

These are derived amounts from [Build-A-Bear FY2025 Form 10-K, consolidated revenue table and Note 15, pp. 45 and 64–65](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) and [Q2 FY2026 Form 10-Q, statement of operations and Note 11, pp. 5 and 14–15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm).

Because commercial and franchise revenues have different modeled growth paths, the offsetting starting error has a small valuation effect: **+$0.000106 per weighted share**. It does not change any rounded outcome value, probability, or partition assignment.

### R2 — The hurdle rate did not use the newest Treasury observation

The model used the November 6 ten-year Treasury yield of `4.86%`. Treasury’s November 9 table—the valuation date—reports a newer `4.88%` observation. Damodaran’s November 1 trailing-twelve-month adjusted-payout ERP remains `4.41%`.

The corrected rate is:

`r = 0.0488 + 0.0441 = 0.0929 = 9.29%`

This is derived without intermediate rounding from [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 9, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The exact weighted effect is **−$0.051987 per share**, reducing the rounded scenario value by `$0.05`.

### R3 — The latest-quarter run-rate margin cannot be fully cleaned

The model correctly disclosed this limitation, but its `7.60%` latest-quarter annualized net-margin comparator is not fully free of one-offs.

The filing says `$2.8m` of the IEEPA refund was initially carried against inventory and that the remaining inventory-related benefit was recognized as the inventory sold during Q2. It does not disclose the Q2 amount separately. [Q2 FY2026 Form 10-Q, Note 2, p. 8](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm).

Using the entire `$2.8m` as an upper bound and the 24% guided tax rate:

- Reported Q2 net margin: `8.760 / 115.291 = 7.60%`.
- Lower-bound normalized margin:  
  `(8.760 − 2.800 × (1 − 24%)) / 115.291 = 5.75%`.

Thus the clean comparator lies between approximately **5.75% and 7.60%**. No valuation correction is applied because the actual Q2 amount is unavailable and the scenario margins were not mechanically derived from this comparator.

## Corrections and independent recomputation

The corrected calculations are reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261109T213921Z-ac9d/workings/04-refute-recompute.ps1). The decimal test returned `0.1 + 0.2 = 0.3`.

### TTM baseline

USD millions. Filing columns are sourced facts; TTM figures are derived.

| Line | FY2025 | H1 FY2026 | H1 FY2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 529.832 | 240.561 | 252.642 | **517.751** |
| Gross profit | 295.629 | 142.361 | 144.498 | **293.492** |
| Pretax income | 67.227 | 35.511 | 34.949 | **67.789** |
| Net income | 52.203 | 27.059 | 27.686 | **51.576** |
| D&A | 14.952 | 8.114 | 7.368 | **15.698** |
| Capex | 25.545 | 15.421 | 6.328 | **34.638** |
| Working-capital investment | 5.526 | 8.876 | 3.782 | **10.620** |
| Other reinvestment | 0.272 | 0.066 | 0.000 | **0.338** |
| Net borrowing | 0.000 | 0.000 | 0.000 | **0.000** |
| SBC already expensed | 2.930 | (0.189) | 1.172 | **1.569** |

The independently reproduced owner-cash bridge is:

`51.576 NI + 15.698 D&A − 34.638 capex − 10.620 WC − 0.338 other + 0 borrowing = 21.678`

Except for R1’s segment allocation, the research-stage baseline was correct. The underlying statement and cash-flow data are in the [Q2 Form 10-Q, pp. 5–6 and Note 11](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) and [FY2025 Form 10-K, pp. 44–47 and Note 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm).

The historical assumptions were also cross-checked against the five most recent annual reports: [FY2025](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [FY2024](https://www.sec.gov/Archives/edgar/data/1113809/000143774925012234/bbw20241216_10k.htm), [FY2023](https://www.sec.gov/Archives/edgar/data/1113809/000143774924012440/bbw20240123_10k.htm), [FY2022](https://www.sec.gov/Archives/edgar/data/1113809/000143774923010169/bbw20221214_10k.htm), and [FY2021](https://www.sec.gov/Archives/edgar/data/1113809/000143774922008972/bbw20220129_10k.htm), Items 7–8 and the consolidated statements. No additional transcription error was reproduced.

### Other constants

- **Valuation date:** November 9, 2026.
- **Security:** Build-A-Bear Workshop, Inc. common stock, ticker BBW, NYSE; confirmed on the latest 10-Q cover.
- **Diluted shares:** `12.319335m` cover shares plus `0.011154m` latest-quarter incremental dilution = **12.330489m**.
- **Excess assets:** `$0`; unrestricted cash remained below the `$15m` operating-cash judgment.
- **Invested capital:** `$15.000m` operating cash + `$60.429m` working capital + `$79.058m` PP&E + `$5.506m` other operating assets = **$159.993m**.
- **Financial debt and `L`:** `$0 / $159.993m = 0%`.

The filing reports no revolver borrowing and `$39.5m` availability, but unused capacity does not establish a lender-funded share of incremental investment. [Q2 Form 10-Q, balance sheet pp. 4–6 and liquidity pp. 23–24](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm).

## Recomputed DCFs

USD millions except per-share amounts. These values incorporate both R1 and R2.

| ID | Explicit-flow PV | Terminal value at P10 | Terminal-value PV | Unfloored equity | Corrected per share |
|---|---:|---:|---:|---:|---:|
| O1 | 275.344 | 617.287 | 253.912 | 529.256 | **$42.92** |
| O2 | 201.646 | 352.601 | 145.037 | 346.683 | **$28.12** |
| O3 | 162.259 | 324.593 | 133.517 | 295.776 | **$23.99** |
| O4 | 91.954 | 20.462 | 8.417 | 100.371 | **$8.14** |
| O5 | (69.967) | 0.000 | 0.000 | (69.967) | **$0.00 floor** |

The independent implementation exactly reproduced every original modeled value when fed the original segment figures and `r=9.27%`. That isolates the difference to R1 and R2 rather than a second DCF formula.

### Schedule and balance-sheet tests

- Maximum owner-cash bridge residual: **zero**.
- Maximum operating-balance-sheet component residual: **zero**.
- Maximum invested-capital roll residual: less than `$0.00000000000000000000000001m`.
- Probability sum: **1.000000000**.
- SBC remains expensed in net income and is not added back.
- Net borrowing and interest expense remain zero.
- O5’s unfloored value remains negative, so its common-equity floor still binds.

### Period 1

The company’s FY2026 guidance is `$500m–$525m` revenue, adjusted pretax income of `$53m–$61m`, approximately `$25m` capex, `$17m` D&A and a 24% tax rate. The guidance period is not date-matched to P1. [Build-A-Bear, “Fiscal Second Quarter 2026 Results,” 2026 Outlook](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-reports-fiscal-second-quarter-2026-results).

| ID | P1 revenue | Deviation from $512.5m guidance midpoint | Deviation from $461.164m Q2 annualized rate | Net margin | Capex | D&A |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 534.021 | +4.20% | +15.80% | 8.50% | 26.701 | 16.555 |
| O2 | 520.949 | +1.65% | +12.96% | 8.00% | 25.006 | 16.149 |
| O3 | 508.465 | −0.79% | +10.26% | 7.00% | 20.339 | 15.762 |
| O4 | 486.481 | −5.08% | +5.49% | 4.00% | 12.162 | 15.567 |
| O5 | 442.389 | −13.68% | −4.07% | −12.00% | 4.424 | 17.696 |

The original explanations for O1–O3 exceeding the latest-quarter run rate remain internally consistent with their mechanisms and holiday seasonality. R3 nevertheless means the run-rate margin—not revenue—is not fully normalized.

### Terminal fade and reinvestment

With no financial debt or forecast interest income, net income is the model’s after-tax operating profit measure for the NOPAT return test.

For each solvent outcome:

- Terminal growth remains `2%`.
- Terminal reinvestment is `terminal NOPAT × g / r`.
- Flow return on new capital is exactly **9.29%**, equal to the corrected hurdle.
- The balance-sheet incremental return is approximately **9.11%**, or `r / (1+g)`.
- No structural moat is used to support a return on new capital above `r`.

Holding P5 net-margin, D&A, capex, working-capital and other-reinvestment ratios through P10 and perpetuity produces:

| ID | Corrected central value | P5 ratios held |
|---|---:|---:|
| O1 | 42.92 | 57.53 |
| O2 | 28.12 | 37.96 |
| O3 | 23.99 | 29.91 |
| O4 | 8.14 | 14.44 |

The sensitivity confirms that the margin and reinvestment fade materially constrains value. It does not expose a formula error.

## Outcomes, partition, and competitive advantages

### Partition

The ordered rule remains mutually exclusive and exhaustive:

1. O5 has precedence upon a specified default, restructuring or liquidation trigger.
2. O1 and O3 require external share of at least 20%; O3 expressly fails O1’s additive-DTC or cash conditions.
3. O4 requires external share below 20% plus at least two contraction symptoms.
4. O2 is the remaining solvent set.

The corrected representative schedules still classify as intended:

| Forecast | Assigned outcome | P8–P10 external share | P8–P10 real DTC | P8–P10 owner-cash margin |
|---|---|---:|---:|---:|
| O1 | O1 | 20.35% | 600.160 | 5.13% |
| O2 | O2 | 12.02% | 464.740 | 4.00% |
| O3 | O3 | 29.35% | 379.328 | 3.77% |
| O4 | O4 | 9.13% | 284.111 | 0.73% |
| O5 | O5 | Failure trigger | — | — |

Every possible solvent future falls into O1–O4, and every qualifying failure future first enters O5. No probability change is warranted.

### Moat classification

The competitive-advantage classification held up.

The FY2025 10-K identifies patents expiring in 2032–2033 but does not identify their protected earnings. Licensing arrangements are limited-term and terminable, and the filing identifies numerous plush, toy, retail and leisure competitors. [FY2025 Form 10-K, Item 1, “Competition” and “Intellectual Property and Trademarks,” p. 8](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm).

Accordingly:

- Issued patents remain a **time-boxed protected-IP moat** with unquantified benefit.
- Brand, store returns, installed locations, loyalty contacts and partner relationships remain results, product merit, capabilities or contingent distribution—not demonstrated structural moats.
- The model ends patent-supported excess-return potential during P6–P7 and assumes no terminal new-capital return above `r`.
- No moat reclassification or per-share correction is supported.

## Remaining limitations

- The August 1 balance sheet remains the latest measurable proxy for November 9 operating balances; the unreported Q3 cash and working-capital position cannot be established.
- Partner contract terms, concentration, replenishment economics and current store-cohort returns remain undisclosed.
- O5’s zero common recovery is a labeled judgment, not a liquidation appraisal.
- R3 prevents a precise one-off-free Q2 margin comparison.
- These limitations are already represented in outcome uncertainty or disclosed judgments; none supplies evidence for another correction.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Prior-H1 commercial/franchise revenue was transcribed as 16.260/2.158 instead of the filed 16.251/2.167. Correct TTM amounts are 41.533/4.476. | Confirmed | Yes | Exact derived: O1 **+$0.000281**; O2 **+$0.000036**; O3 **+$0.000291**; O4 **−$0.000014**; O5 **$0**; weighted **+$0.000106**. Each rounds to $0.00. |
| R2 | Outside discrepancy | The model used Treasury’s November 6 4.86% yield although the November 9 valuation-date observation was 4.88%. Correct `r` is 9.29%. | Confirmed | Yes | Exact derived: O1 **−$0.103378**; O2 **−$0.060980**; O3 **−$0.054888**; O4 **−$0.006951**; O5 **$0**; weighted **−$0.051987**. |
| R3 | Outside discrepancy | The Q2 run-rate margin includes an undisclosed portion of up to $2.8m of inventory-related IEEPA refund benefit. The model disclosed the limitation but could not remove it. | Partly confirmed | No | Cannot compute a per-share effect: the filing withholds the Q2 amount and scenario margins are not formula-linked to the comparator. The bounded comparator is 5.75%–7.60% net margin. |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 Brand platform | $43.03 | **$42.92** |
| O2 Store engine | $28.18 | **$28.12** |
| O3 External pivot | $24.04 | **$23.99** |
| O4 Managed contraction | $8.15 | **$8.14** |
| O5 Solvency break | $0.00 | **$0.00** |
| **Probability-weighted** | **$24.21** | **$24.16** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand platform | **15%** | **$42.92** |
| O2 | Store engine | **41%** | **$28.12** |
| O3 | External pivot | **18%** | **$23.99** |
| O4 | Managed contraction | **23%** | **$8.14** |
| O5 | Solvency break | **3%** | **$0.00** |
|  | **Scenario-weighted value** | **100%** | **$24.16** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 15% → 15% | $43.03 → $43.03 |
| R1 | O2 | 41% → 41% | $28.18 → $28.18 |
| R1 | O3 | 18% → 18% | $24.04 → $24.04 |
| R1 | O4 | 23% → 23% | $8.15 → $8.15 |
| R1 | O5 | 3% → 3% | $0.00 → $0.00 |
| R1 | Weighted | 100% → 100% | $24.21 → $24.21 |
| R2 | O1 | 15% → 15% | $43.03 → **$42.92** |
| R2 | O2 | 41% → 41% | $28.18 → **$28.12** |
| R2 | O3 | 18% → 18% | $24.04 → **$23.99** |
| R2 | O4 | 23% → 23% | $8.15 → **$8.14** |
| R2 | O5 | 3% → 3% | $0.00 → **$0.00** |
| R2 | Weighted | 100% → 100% | $24.21 → **$24.16** |