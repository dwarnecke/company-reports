# Reddit, Inc. (NYSE: RDDT) — Refute Stage

## Conclusion

The original $120.46 probability-weighted scenario value was arithmetically reproducible, but it omitted estimated cash earned between the September 30 balance-sheet date and the November 10 valuation date, ignored usable tax attributes, and completed the capex fade only after P10. Correcting those items raises the scenario value to **$121.67 per share**.

Probabilities, outcome definitions, the 9.39% hurdle rate, diluted shares, debt ratio, core moat classification, and operating assumptions otherwise remain unchanged.

All calculations are reproduced in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261110T211344Z-2c76/workings/04-refute-audit.ps1).

Amounts are USD millions except per-share figures.

## Findings

### R1 — Forty-one days of owner cash were omitted

The prior model began future receipts on November 11 but retained the September 30 cash and securities balance without adding owner cash generated from October 1 through November 10. Those 41 days therefore appeared neither in excess assets nor future cash flows.

The filed Q3 cash-flow statement gives:

- net income: $283.264;
- D&A: $4.260;
- capex: $1.229; and
- working-capital investment: $53.938, derived as the negative sum of the five reported operating-asset and liability cash effects.

Thus:

\[
283.264+4.260-1.229-53.938
=\$232.357
\]

Q3 owner cash was 25.9629% of $894.957 million revenue. Applying that margin to the $1.015 billion Q4 guidance midpoint for 41/92 of the quarter gives:

\[
1{,}015 \times 25.9629\% \times \frac{41}{92}
=\boxed{\$117.440}
\]

The corrected valuation-date excess-asset estimate is therefore:

\[
3{,}033.432-500.000+117.440
=\boxed{\$2{,}650.872}
\]

This is an estimate rather than a reported November 10 balance. Unreported repurchases, option proceeds, RSU withholding, or working-capital seasonality could change it. Nevertheless, assigning zero to a period known to include positive guided revenue and a strongly cash-generative current run rate was an unsupported downward assumption. [Reddit, Form 10-Q for September 30, 2026, pp. 10–11, three-month cash-flow column](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm); [Reddit, “Reddit Reports Third Quarter 2026 Results,” financial outlook](https://investor.redditinc.com/news-events/news-releases/news-details/2026/Reddit-Reports-Third-Quarter-2026-Results/); retrieved 2026-11-10 19:35 CST.

Effect: **+$0.5693** per share in O1–O5, zero in O6 because its equity floor still binds, and **+$0.5637 weighted**.

### R2 — The model ignored federal NOLs and tax credits

The model charged 21% cash tax from P1 and reached 25% by P4. That normalized terminal treatment is reasonable, but immediate full cash taxation contradicts the disclosed tax attributes:

- $1.7 billion of gross federal NOLs at December 31, 2025;
- $806.1 million of state NOLs;
- $199.017 million of R&D-credit deferred-tax assets; and
- an immaterial 9M2026 tax provision despite $751.612 million of pretax income.

Federal NOL utilization is limited to 80% of taxable income and may face Section 382 limitations. The filing does not quantify the actual limitation, so the correction is necessarily a judgment. [Reddit, 2025 Form 10-K, Note 15, pp. 93–95, especially the deferred-tax table and NOL discussion](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm); [Reddit, Q3 2026 Form 10-Q, Note 12, p. 20](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm); retrieved 2026-11-10 19:35 CST.

I estimated the valuation-date federal NOL conservatively as:

\[
1{,}700
-751.612
-\left(\frac{41}{92}\times495\right)
=\boxed{\$727.790}
\]

Here $495 million is the Q4 adjusted-EBITDA guidance midpoint. Using adjusted EBITDA as the stub deduction likely removes more NOL than pretax income would; the calculation also ignores further tax-deductible SBC and the R&D credits. Against that conservatism, an unknown Section 382 limitation could restrict use.

For each positive-income period, the correction deducts the lesser of the remaining NOL and 80% of modeled operating income, saving 21% of that deduction. It leaves any modeled state or foreign tax component intact.

| Outcome | P1 original tax | P1 NOL shield | P1 corrected tax | Corrected P1 owner cash |
|---|---:|---:|---:|---:|
| O1 | 272.191 | 152.836 | 119.355 | 1,039.916 |
| O2 | 255.365 | 152.836 | 102.529 | 995.103 |
| O3 | 235.763 | 152.836 | 82.927 | 948.021 |
| O4 | 178.541 | 142.833 | 35.708 | 776.053 |
| O5 | 97.546 | 78.037 | 19.509 | 447.724 |
| O6 | — | — | — | (482.755) |

O4 consumes the remaining $10.003 million tax shield in P2. O5 consumes shields of $23.530 million in P2, $6.858 million in P8, $13.582 million in P9, and $16.978 million in P10. Its remaining $65.952 million NOL produces a finite $13.850 million P11 tax saving, with $5.161 million present value; that finite benefit is not capitalized into the perpetuity.

Effect: O1–O3 **+$0.6773**, O4 **+$0.6735**, O5 **+$0.5453**, O6 zero; **+$0.6621 weighted**, all estimates.

### R3 — Capex was not fully faded inside P1–P10

The model said growth, margins, and capex were faded within ten periods, but O1–O4 retained lower P10 capex ratios and introduced the terminal ratios only in P11.

| Outcome | P10 revenue | Original P10 capex | Corrected P10 capex | Increase |
|---|---:|---:|---:|---:|
| O1 | 15,184.222 | 63.774 | 83.513 | 19.739 |
| O2 | 10,577.003 | 40.193 | 52.885 | 12.692 |
| O3 | 6,781.660 | 23.736 | 30.517 | 6.782 |
| O4 | 4,399.417 | 10.999 | 13.198 | 2.200 |
| O5 | 2,021.203 | 3.032 | 3.032 | — |

The correction applies the terminal capex ratio in P10. It reduces O1 by $0.0390 per share, O2 by $0.0251, O3 by $0.0134, O4 by $0.0043, and the weighted value by $0.0164.

### R4 — The pre-fade sensitivity did not hold all P5 ratios

The sensitivity claimed to hold P5 D&A and capex ratios through P10, but its terminal cash flow switched to the normalized terminal D&A and capex ratios. This was a reproduced formula error.

| Outcome | Reported sensitivity | Corrected sensitivity | Change |
|---|---:|---:|---:|
| O1 | 366.14 | **368.34** | +2.20 |
| O2 | 191.38 | **192.39** | +1.01 |
| O3 | 102.51 | **102.93** | +0.42 |
| O4 | 43.33 | **43.48** | +0.15 |
| O5 | 10.90 | **10.94** | +0.04 |
| O6 | 0.00 | **0.00** | — |

This changes only the disclosed sensitivity, not the outcome table or weighted value.

### R5 — The residual partition could assign a persistently unprofitable business to O3

The original second O5 test required:

- non-positive owner cash for three consecutive endpoints; **and**
- P10 revenue below P1.

A future with stable content, rising revenue, no formal event, no data/direct/distribution test, and negative owner cash throughout would fail O5 solely because revenue grew. It would then fall into O3 even though O3 is defined as a viable, owner-cash-positive franchise.

The corrected O5 cash test is:

> Owner cash flow is non-positive for three consecutive endpoints and, at P10, either revenue is below P1 revenue or owner cash flow remains non-positive.

All other assignment tests and their order remain unchanged. This preserves mutual exclusivity and joint exhaustiveness while preventing O3 from absorbing a persistently loss-making residual future.

No representative schedule changes classification: O1 passes its data test at P6, O2 its direct-user test at P5, O3 remains the viable residual, O4 passes at P5 and P10, O5 passes its network-erosion test at P3, and O6 is overridden by its formal event at P4. Probabilities and values therefore do not change from this rule correction.

## Reverification that did not produce corrections

### Baseline and owner-cash bridge

The independently re-derived TTM figures agree exactly:

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 2,202.506 | 2,363.273 | 1,476.899 | **3,088.880** |
| Net income | 529.721 | 740.093 | 278.118 | **991.696** |
| D&A | 15.948 | 12.728 | 11.797 | **16.879** |
| Capex | 6.706 | 3.453 | 3.542 | **6.617** |
| Working-capital investment | 176.805 | 110.111 | 106.682 | **180.234** |
| SBC, already expensed | 343.180 | 300.594 | 258.002 | **385.772** |

\[
991.696+16.879-6.617-180.234
=\boxed{\$821.724}
\]

No SBC add-back, debt flow, acquisition, or other TTM reinvestment correction was warranted.

### Rate

The November 10, 2026 nominal ten-year par yield was 4.98%, and Damodaran’s November 1, 2026 trailing-twelve-month adjusted-payout implied ERP was 4.41%. The model’s common hurdle remains:

\[
r=0.0498+0.0441=\boxed{0.0939}
\]

[U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 10, 2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Aswath Damodaran, “Damodaran Online,” November 1, 2026 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444); retrieved 2026-11-10 19:35 CST.

### P1 timing and run-rate test

P1 still consists of 51/92 of Q4 2026, Q1–Q3 2027, and 41/92 of Q4 2027. The latest-quarter annualized revenue run rate is $3,579.828 million, while annualizing the Q4 guidance midpoint gives $4,060 million.

| ID | P1 revenue | Versus Q3 run rate | Versus guide annualized | Operating margin | D&A | Capex |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 4,320.496 | +20.69% | +6.42% | 30.0% | 21.602 | 9.505 |
| O2 | 4,193.188 | +17.13% | +3.28% | 29.0% | 20.966 | 9.225 |
| O3 | 4,009.568 | +12.00% | (1.24%) | 28.0% | 20.048 | 8.821 |
| O4 | 3,542.482 | (1.04%) | (12.75%) | 24.0% | 15.941 | 6.376 |
| O5 | 3,096.712 | (13.50%) | (23.73%) | 15.0% | 12.387 | 4.645 |
| O6 | 2,279.188 | (36.33%) | (43.86%) | (25.0%) | 9.117 | 2.279 |

O1 and O2 exceed annualized guidance because P1 contains most of 2027 and explicitly assumes continued advertising/data or direct-user execution. O4–O6 are below the current run rate because their mechanisms require distribution pressure, platform erosion, or failure. No arithmetic contradiction was found.

### Shares, debt, and operating balance sheet

Reddit reported 206.3 million fully diluted shares at September 30. The model’s 206.270303 million count is consistent with the company disclosure and with basic shares plus outstanding awards. No denominator correction was made. [Reddit, Q3 results, “Managed Share Count and Dilution”](https://investor.redditinc.com/news-events/news-releases/news-details/2026/Reddit-Reports-Third-Quarter-2026-Results/); [Reddit Q3 Form 10-Q, Note 10, pp. 18–19](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm); retrieved 2026-11-10 19:35 CST.

Debt remains zero and `L=0/548.276=0`. Each independently reconstructed operating balance sheet satisfied:

\[
IC_t=IC_{t-1}+\text{capex}_t-\text{D\&A}_t+\Delta NWC_t
\]

The maximum reproduced roll-forward error was zero to nine decimal places.

### Terminal returns and competitive advantages

The terminal NOPAT and reinvestment calculations were reproduced:

| ID | Terminal revenue | Terminal NOPAT | Net reinvestment | Reinvestment rate | `g / reinvestment` | Balance-sheet incremental NOPAT return |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 15,715.670 | 5,539.774 | 95.205 | 1.72% | 203.66% | 196.77% |
| O2 | 10,894.313 | 3,431.709 | 56.005 | 1.63% | 183.82% | 178.47% |
| O3 | 6,951.202 | 1,720.422 | 28.992 | 1.69% | 148.36% | 144.74% |
| O4 | 4,443.411 | 533.209 | 9.261 | 1.74% | 57.58% | 57.01% |
| O5 | 2,021.203 | 75.795 | — | — | — | — |

These returns are extreme but not arithmetic errors. The denominator excludes accumulated product development and cloud infrastructure because those costs are expensed. The DCF margins nevertheless continue to expense those costs.

The installed community network still meets the moat test: it provides retained demand and low direct content-acquisition cost; its barrier is the installed communities, contributors, voting history, moderators, and norms; and its erosion conditions include contributor departure, substitution, login friction, and rival community density. It remains the named structural support for O1–O4 terminal excess returns. The organized archive remains outcome-dependent and supports terminal economics only in O1. No product-merit or market-opportunity item was improperly promoted into a separate terminal moat.

## Corrected partition rule

Apply the following tests in order and stop at the first satisfied:

1. **O6 Corporate Failure:** formal insolvency, restructuring, liquidation, winding-up, receivership, or an uncured going-concern qualification.
2. **O5 Platform Erosion:** either:
   - direct users and content are each at least 20% below their preceding three-period peaks for two consecutive endpoints, with declining advertising revenue; or
   - owner cash is non-positive for three consecutive endpoints and, at P10, either revenue is below P1 or owner cash remains non-positive.
3. **O1 Data Tollgate:** data/access revenue is at least 15% of revenue for two consecutive endpoints ending at P5 or later and is protected by at least three years of contract duration, enforceable access control, or an equivalent recurring mechanism.
4. **O2 Direct Habit:** from P5 onward, direct users are at least 70% of activity, their preceding three-year growth is at least 5%, P10 content is at least its P5 level, and owner cash is positive.
5. **O4 Distribution Trap:** at P5 or P10, external/paid distribution supplies at least 30% of sessions or is necessary to avoid a user decline exceeding 10%, while O2 and the earlier tests fail.
6. **O3 Profitable Core:** every remaining viable, recovered or owner-cash-positive future.

Cross-cutting macroeconomic, regulatory, legal, cyber, acquisition, or international developments continue to be assigned by the resulting end state.

## Evidence limitations

- The $117.440 million valuation-date stub is estimated, not a reported November 10 cash balance. Post-quarter financing activity is unknown.
- The NOL correction assumes the estimated NOL can be used subject to the statutory 80% limit. The amount of any Section 382 limitation is undisclosed.
- R&D credits and state NOLs are excluded from the correction, so they provide possible additional upside.
- Advertiser retention, direct-user conversion, data-license renewal economics, and cloud unit costs remain undisclosed. The refute stage found no primary evidence sufficient to replace the outcome assumptions or probabilities.
- No market price, target, consensus forecast, outside valuation, or reverse DCF entered any correction.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | The model excluded the 41-day September 30–November 10 owner-cash stub from both assets and future receipts. Filed Q3 inputs derive $232.357 million quarterly owner cash; applying its 25.9629% margin to guided Q4 midpoint revenue for 41/92 gives $117.440 million. Recommend adding it to valuation-date excess assets, subject to unreported financing activity. | Partly confirmed: omission confirmed; amount estimated | Yes | O1–O5 **+$0.5693 each estimate**; O6 $0 because floor binds; weighted **+$0.5637 estimate** |
| R2 | Assumption | Immediate 21%–25% cash taxation ignored $1.7 billion federal NOLs, state NOLs and R&D credits. Recommend a federal shield using an estimated $727.790 million valuation-date NOL, the 80% income limitation and 21% federal rate; Section 382 capacity remains unknown. | Partly confirmed | Yes | O1–O3 **+$0.6773 each estimate**; O4 **+$0.6735 estimate**; O5 **+$0.5453 estimate**; O6 $0; weighted **+$0.6621 estimate** |
| R3 | Assumption | O1–O4 introduced terminal capex ratios only after P10 despite the required ten-period fade. Recommend applying terminal capex ratios in P10. | Confirmed | Yes | O1 **−$0.0390 estimate**; O2 **−$0.0251**; O3 **−$0.0134**; O4 **−$0.0043**; O5/O6 $0; weighted **−$0.0164 estimate** |
| R4 | Calculation error | The pre-fade sensitivity held P5 ratios through P10 but used normalized terminal D&A/capex rather than P5 ratios in terminal cash. Reproduced and corrected. | Confirmed | Yes | Base values and weighted value $0.00; sensitivity effects: O1 +$2.20, O2 +$1.01, O3 +$0.42, O4 +$0.15, O5 +$0.04, O6 $0, exact within the model |
| R5 | Assumption | The residual rule assigned a future with rising revenue but persistent negative owner cash to O3 because O5 required P10 revenue below P1. Recommend adding P10 non-positive owner cash as the alternative persistence condition. | Confirmed | Yes | O1–O6 and weighted value **$0.00 exact**; only the assignment rule changes |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Data Tollgate | $281.42 | **$281.42** |
| O2 Direct Habit | $176.33 | **$176.33** |
| O3 Profitable Core | $98.73 | **$98.73** |
| O4 Distribution Trap | $41.20 | **$41.20** |
| O5 Platform Erosion | $15.42 | **$15.42** |
| O6 Corporate Failure | $0.00 | **$0.00** |
| **Probability-weighted** | **$120.46** | **$120.46** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Data Tollgate | 8% | **$282.63** |
| O2 | Direct Habit | 28% | **$177.56** |
| O3 | Profitable Core | 42% | **$99.96** |
| O4 | Distribution Trap | 15% | **$42.44** |
| O5 | Platform Erosion | 6% | **$16.53** |
| O6 | Corporate Failure | 1% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$121.67** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 8% → 8% | $281.42 → $281.99 |
| R1 | O2 | 28% → 28% | $176.33 → $176.90 |
| R1 | O3 | 42% → 42% | $98.73 → $99.30 |
| R1 | O4 | 15% → 15% | $41.20 → $41.77 |
| R1 | O5 | 6% → 6% | $15.42 → $15.99 |
| R1 | O6 | 1% → 1% | $0.00 → $0.00 |
| R1 | Weighted | 100% → 100% | $120.46 → $121.02 |
| R2 | O1 | 8% → 8% | $281.99 → $282.67 |
| R2 | O2 | 28% → 28% | $176.90 → $177.58 |
| R2 | O3 | 42% → 42% | $99.30 → $99.98 |
| R2 | O4 | 15% → 15% | $41.77 → $42.45 |
| R2 | O5 | 6% → 6% | $15.99 → $16.53 |
| R2 | O6 | 1% → 1% | $0.00 → $0.00 |
| R2 | Weighted | 100% → 100% | $121.02 → $121.68 |
| R3 | O1 | 8% → 8% | $282.67 → $282.63 |
| R3 | O2 | 28% → 28% | $177.58 → $177.56 |
| R3 | O3 | 42% → 42% | $99.98 → $99.96 |
| R3 | O4 | 15% → 15% | $42.45 → $42.44 |
| R3 | O5 | 6% → 6% | $16.53 → $16.53 |
| R3 | O6 | 1% → 1% | $0.00 → $0.00 |
| R3 | Weighted | 100% → 100% | $121.68 → $121.67 |
| R4 | O1–O6 | Unchanged | Outcome-table values unchanged; pre-fade sensitivities corrected |
| R5 | O1–O6 | Unchanged | Values unchanged; partition rule corrected |