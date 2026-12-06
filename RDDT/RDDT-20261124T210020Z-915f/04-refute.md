# Reddit, Inc. — Refute stage

**Conclusion:** corrected probability-weighted fair value is **$127.03 per share**, versus **$127.61** in the model stage. Outcome probabilities remain unchanged. Two valuation corrections have a net effect of **negative $0.58 per share**: adding the omitted valuation-date cash-flow stub contributes $0.83, while replacing the mismatched return-on-new-capital benchmark removes $1.41.

Unless otherwise noted, figures are USD millions; **[S]** means sourced, **[D]** derived, and **[J]** judgment. All cited sources were retrieved November 24, 2026. Calculations are reproduced in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261124T210020Z-915f/workings/04-refute-recompute.ps1).

## Findings

### Evidence and subsequent-event check

The SEC company page showed no Reddit financial or operating filing after the October 30 Q3 10-Q through the November 24 valuation date; subsequent filings were ownership or insider filings. Reddit’s investor-relations release list likewise ended with the October 29 Q3 results. I found no post-Q3 event requiring a new outcome or probability. ([SEC, Reddit EDGAR entity page](https://www.sec.gov/edgar/browse/?CIK=1713445), filings through November 10, 2026; [Reddit Investor Relations, 2026 news releases](https://investor.redditinc.com/news-events/news-releases/).)

### Baseline reconstruction

The TTM baseline was independently rebuilt as FY2025 plus nine months ended September 2026 less nine months ended September 2025:

- Revenue: `2,202.506 + 2,363.273 − 1,476.899 = 3,088.880 [D]`.
- Operating income: `441.984 + 676.214 − 210.156 = 908.042 [D]`.
- Net income: `529.721 + 740.093 − 278.118 = 991.696 [D]`.
- D&A: `15.948 + 12.728 − 11.797 = 16.879 [D]`.
- Capex: `6.706 + 3.453 − 3.542 = 6.617 [D]`.
- SBC: `343.180 + 300.594 − 258.002 = 385.772 [D]`.
- Working-capital investment: **174.029 [D]**, reconstructed from the filed accounts-receivable, prepaid, accounts-payable and accrued-liability cash-flow movements.
- Raw historical owner cash flow: `991.696 + 16.879 − 6.617 − 174.029 = 827.929 [D]`. This diagnostic includes investment income in reported net income; the forecast correctly removes income from excess financial assets.

The underlying results appear in Reddit’s consolidated statements and Note 13 in its [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), lines 1671 and 1726–1735, and stock-compensation table at lines 2955–2964; and the [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), balance sheet at lines 258–284, cash-flow statement at lines 434–477, and stock-compensation table at lines 929–938.

### Discount rate, probabilities and arithmetic

The discount rate is confirmed:

`r = 0.0491 + 0.0441 = 0.0932 [D]`.

The 4.91% component is Treasury’s November 24 nominal ten-year par yield; the 4.41% component is Damodaran’s November 1 trailing-12-month adjusted-payout implied U.S. ERP. ([U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), table header at lines 562–568 and November 24 row at line 793; [Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), line 13.)

The probabilities independently add to exactly 1.00.

Before correcting assumptions, the rebuilt per-share values were:

`O1 174.789369; O2 110.694821; O3 181.156192; O4 56.156574; O5 26.757128; O6 45.598959; O7 0`, producing **$127.608714 weighted [D]**. These agree with the model’s reported values to rounding.

Other arithmetic checks also passed:

- The period-one bridge uses the remaining `37/92` of Q4 2026 plus `328/365` of FY2027. The $1.015 billion Q4 midpoint agrees with management’s $1.000–$1.030 billion guidance. ([Reddit Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), p. 11, line 92.)
- P1 revenue independently recomputes to $4,330.509, $4,092.496, $4,234.453, $3,641.603, $2,972.478 and $3,542.814 for O1–O6, respectively.
- SBC remains an expense and is never added back.
- Every operating balance sheet balances exactly; maximum residual is zero.
- With funded debt of zero, `L = 0`, so the no-new-borrowing sensitivity properly equals the base result before other corrections.
- Every period-11 net investment uses `(g/R) × period-11 NOPAT`.
- The discount factors were rebuilt by repeated division, with period-end cash timing.
- O7 independently produces negative $4.120213 per share unfloored and zero after the required equity floor.

### R1 — omitted valuation-date cash stub

The model used September 30 cash and securities at a November 24 valuation date but began period-one cash flows after November 24. Consequently, operating cash generated during the intervening 55 days was in neither excess assets nor forecast cash flow. This is a reproduced timing omission.

Because no November 24 balance sheet exists, the correction is an estimate rather than reported cash:

- Q4 revenue midpoint: $1,015.000 [S].
- Q4 Adjusted EBITDA midpoint: $495.000 [S].
- Estimated Q4 SBC and related taxes: `$1,015.000 × ($136.419 / $894.957) = $154.717 [D/J]`, using Q3’s filed ratio.
- Estimated Q4 D&A: $4.260 [J], the Q3 run rate.
- Estimated Q4 GAAP operating income: `495.000 − 154.717 − 4.260 = 336.023 [D]`.
- Estimated cash tax: `$336.023 × 20% × 25% = $16.801 [D/J]`, retaining the model’s NOL convention.
- Q4 working-capital investment: `$44.432 [D/J]`, using the model’s 15.3534% working-capital/revenue ratio and FY2026 revenue of $3,378.273.
- Capex: $1.229 [S], the Q3 run rate.
- Estimated full-Q4 operating owner cash flow: `$336.023 − $16.801 + $4.260 − $1.229 − $44.432 = $277.821 [D/J]`.
- After-tax interest income: `$26.814 × 95% = $25.473 [D/J]`.
- Estimated 55-day increase in required operating cash: $8.650 [D/J], because estimated valuation-date TTM revenue is $173.007 higher than the September TTM base.
- Net excess-asset correction: `($277.821 + $25.473) × 55/92 − $8.650 = $172.667 [D/J]`.
- Per-share correction: `$172.667 / 206.3 = $0.836970 [D]`.

The corrected excess assets are therefore **$3,051.655**, versus $2,878.988 previously.

The Q3 reconciliation and cash-flow inputs are in Reddit’s [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), lines 975–985, 1151–1165 and 1192–1199. Management cautioned that it could not reconcile forward Adjusted EBITDA to GAAP without unreasonable effort, making the SBC, D&A and cash-tax components judgments. The estimate also excludes undisclosed post-quarter repurchases, employee-option proceeds and share-settlement taxes. Q3 itself included $100.369 million of repurchases and $14.249 million of share-settlement tax payments, demonstrating that financing flows can materially alter the eventual cash balance.

The stub adds **$0.8286**, or **$0.83**, to weighted value because it benefits the six going-concern outcomes, whose probabilities total 0.99.

### R2 — return-on-new-capital benchmark

The model set `R = 20%` in O1 and O3 using Meta’s approximately 40% historical ROIC as its benchmark. That compares an average historical return with the required **return on new capital**.

A directly comparable incremental Meta calculation is:

- 2025 incremental NOPAT: `(83,276 − 69,380) × (1 − 21%) = 10,977.840 [D]`.
- 2025 operating invested capital: `217,243 equity + 58,744 debt − 81,590 cash and securities = 194,397 [D]`.
- 2024 operating invested capital: `182,637 + 28,826 − 77,810 = 133,653 [D]`.
- Incremental capital: `194,397 − 133,653 = 60,744 [D]`.
- Incremental return: `10,977.840 / 60,744 = 18.0723% [D]`.

Inputs are from Meta’s [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm), consolidated operating income at lines 1812–1817, balance sheet at lines 2278–2302 and liquidity figures at lines 1576–1578.

I therefore replace O1 and O3’s 20% `R` with **18.0% [J]**, a rounded figure anchored to the directly relevant peer metric. The moat gate itself remains satisfied: O1 retains the whole-company community network, and O3 retains both that network and a successful controlled-access corpus in the outcome where paid access becomes durable.

The terminal corrections are:

- O1: P11 NOPAT remains $3,354.027; reinvestment rises from $670.805 to `$3,354.027 × 4% / 18% = $745.339`; owner cash flow falls to $2,608.688; terminal value becomes $49,035.481. Value before the cash-stub correction becomes $172.0036 per share.
- O3: P11 NOPAT remains $3,491.720; reinvestment rises from $698.344 to $775.938; owner cash flow falls to $2,715.783; terminal value becomes $51,048.544. Value before the stub becomes $178.2560 per share.

This reduces weighted value by **$1.4100**, or **$1.41 per share**. The benchmark is still imperfect: Meta’s one-year capital increase includes large AI, infrastructure and Reality Labs investments that may not yet earn mature returns. It is nevertheless a closer match to `R` than average historical ROIC.

### R3 — historical Reddit ROIC timing

The model’s displayed 113.409% historical ROIC averaged December 31, 2025 invested capital with September 30, 2026 invested capital while applying TTM earnings ending September 30, 2026. The opening capital should be September 30, 2025.

The corrected calculation is:

- September 2025 TTM revenue: `1,300.205 + 1,476.899 − 872.498 = 1,904.606 [D]`.
- Minimum operating cash: `$1,904.606 × 5% = $95.230 [J/D]`.
- September 2025 invested capital: `$2,610.663 equity − ($2,225.823 cash/securities − $95.230 operating cash) = $480.070 [D]`.
- September 2026 invested capital: $702.720 [D].
- Average invested capital: $591.395 [D].
- TTM NOPAT: `$908.042 × 79% = $717.353 [D]`.
- Corrected historical ROIC: `$717.353 / $591.395 = 121.2985% [D]`.

The September 2025 balance sheet is in Reddit’s [Q3 2025 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344525000227/rddt-20250930.htm), lines 211–228 and 244–248; the nine-month comparative revenue appears at lines 264–270. FY2024 revenue is in the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), lines 1667–1673.

This correction has no valuation effect because the model explicitly did not use Reddit’s historical ROIC to set terminal `R`. Both figures are distorted upward by expensed R&D, user-created content, volunteer moderation and the low book capital base.

### Outcome and probability test

No outcome or probability changes are supported.

O1 and O3 are not duplicate bull cases: O1 leaves licensing ancillary, while O3 requires paid data access to become a defining second engine. A future with stronger or weaker advertising inside either mechanism is a tail rather than a separate outcome. O4 is distinguished by failure to capture AI economics, O5 by loss of the human supply network, O6 by regulatory loss of operating freedom, and O7 by financial failure. Normal advertising cycles remain conditions inside the outcomes.

The current primary evidence continues to support uncertainty in both directions: direct and app users are more engaged, while U.S. DAUq fell and search changes reduced referrals. ([Reddit Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), lines 1058–1085; [Q3 shareholder letter](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), pp. 3–5 and 15.) The probability rationales therefore remain evidentially two-sided and sum to one without rescaling.

### Moat test

The established community network remains a current whole-company barrier: Reddit reported more than 100,000 active communities, while also disclosing that a small number of prolific users create much of the content and that moderator loss can disrupt communities. ([Reddit 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), Item 1 at line 246; Item 1A at lines 535–540 and 695–708.)

One wording correction is required in O2: the archive is not independently **structural**. Research correctly classified the continually refreshed corpus as outcome-dependent because scraping, privacy restrictions or contribution decline can end its exclusivity. O2’s 15% `R` remains permissible because the established whole-company community network, rather than archive exclusivity, supplies the period-10 moat gate.

The other gates stand:

- O1: established community network, with captivity and first-party signals holding in this outcome; corrected `R = 18%`.
- O2: established community network; archive utility is not treated as structural; `R = 15%`.
- O3: community network plus successful controlled-access corpus; corrected `R = 18%`.
- O4: a smaller but surviving live-community network; `R = 12%`.
- O5: all economically useful moats fail; `R = r`.
- O6: the community network survives but regulation limits its benefit; `R = 12%`.

The period-10 margins survive the refutation. O1’s 36% and O3’s 39.5% remain below Meta’s approximately 41% consolidated FY2025 operating margin; O5’s 12% remains near Yelp’s 12.6% FY2025 result. These are margin benchmarks only—the moat test gates `R`, not the margin.

### Other challenged assumptions

The September NOL estimate is weak but cannot be replaced with a better sourced point estimate. Reddit disclosed $1.7 billion of federal NOLs at December 2025, an 80% taxable-income limit, possible Section 382 restrictions and material differences between book income and taxable income from SBC, R&D credits and valuation allowances. Its September 2026 filing did not disclose an updated NOL balance and specifically says realization depends on pretax income adjusted for permanent differences and deductible SBC. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), Note 15 at lines 3016–3033 and 3081–3098; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), Note 12 at lines 939–944.) The model’s $1,098.710 estimate remains explicitly a judgment because the evidence does not establish a superior replacement.

Similarly, no company disclosure establishes that the 5% minimum operating-cash assumption is wrong. It remains a labeled judgment, not a sourced requirement.

The constant 206.3 million diluted share count, zero debt share and owners-fund-shortfalls conventions remain policy requirements rather than findings. Actual repurchases, future awards and option exercises would change real dilution.

## Corrections

Applied changes are:

1. Add $172.667 million of estimated valuation-date excess assets, increasing every going-concern value by $0.836970 per share and weighted value by $0.83.
2. Reduce O1 and O3 terminal `R` from 20% to 18%, reducing weighted value by $1.41.
3. Correct displayed historical Reddit ROIC from 113.4090% to 121.2985%; no valuation effect.
4. Correct O2’s moat description so the archive remains outcome-dependent; no valuation effect.

No probabilities, operating paths, revenue forecasts, period-10 margins, terminal growth rates, tax rate, working-capital ratios or outcome definitions change.

The final weighted value is:

`$127.608714 + $0.828600 − $1.410045 = $127.027269`, rounded to **$127.03 per share [D]**.

The main remaining limitations are the absence of an actual November 24 balance sheet, unknown post-Q3 financing flows, the one-year nature of the Meta incremental-return benchmark, the undisclosed September NOL balance, and the policy-mandated constant share count. A $100 million error in valuation-date excess assets would change weighted value by approximately `$100 / 206.3 × 0.99 = $0.48 per share [D]`.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | September 30 excess assets plus post-November 24 cash flows omit the 55-day valuation-date stub; Q4 guidance and the Q3 reconciliation support a $172.667 million estimate. Reddit Q3 letter p. 11 and Q3 10-Q lines 975–985 and 1151–1199. | Confirmed; applied | **+$0.83** |
| R2 | Assumption | O1/O3’s 20% return on new capital was benchmarked to Meta’s average historical ROIC rather than its 18.0723% incremental NOPAT/incremental-capital return. Meta 2025 10-K lines 1812–1817 and 2278–2302. | Confirmed; applied | **−$1.41** |
| R3 | Calculation error | Historical Reddit ROIC mismatched a December 2025 opening capital balance with September 2026 TTM earnings; date-matched ROIC is 121.2985%, not 113.4090%. Reddit Q3 2025 10-Q lines 211–270. | Confirmed; applied | $0.00 |
| R4 | Assumption | O2 called the archive structural even though the research moat was outcome-dependent; the structural community network still supports O2’s `R`. Reddit 2025 10-K lines 246, 535–540 and 695–708. | Confirmed; applied | $0.00 |
| R5 | Assumption | Suspected overlap or a missing combined O1/O3 outcome is not supported because the outcomes are separated by the dominant economic mechanism and combinations are tails. | Rejected | None |
| R6 | Assumption | The objection that the $1,098.710 NOL estimate must be numerically replaced is not established because no September NOL balance or superior point estimate is disclosed. Reddit 2025 10-K Note 15 and Q3 2026 10-Q Note 12. | Rejected | None |
| R7 | Calculation error | Suspected DCF, discounting, terminal-reinvestment, owner-cash-flow or balance-sheet arithmetic errors were not reproduced; independent values match before the applied assumptions. | Rejected | None |
| R8 | Assumption | The 5% minimum operating-cash judgment has no company-sourced required balance, but the evidence also does not establish that it is wrong. | Rejected | None |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $174.79 | **$172.84** |
| O2 | $110.69 | **$111.53** |
| O3 | $181.16 | **$179.09** |
| O4 | $56.16 | **$56.99** |
| O5 | $26.76 | **$27.59** |
| O6 | $45.60 | **$46.44** |
| O7 | $0.00 | **$0.00** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $210.28 | $147.19 | $172.84 | $163.17 |
| O2 | $131.54 | $97.34 | $111.53 | $107.96 |
| O3 | $218.06 | $152.40 | $179.09 | $164.70 |
| O4 | $63.87 | $51.84 | $56.99 | $55.52 |
| O5 | $29.47 | $26.10 | $27.59 | $21.94 |
| O6 | $51.51 | $42.64 | $46.44 | $45.23 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct Community | 0.35 | **$172.84** |
| O2 | Hybrid Open Utility | 0.25 | **$111.53** |
| O3 | Paid Data Gateway | 0.15 | **$179.09** |
| O4 | AI Extraction | 0.15 | **$56.99** |
| O5 | Community Fracture | 0.05 | **$27.59** |
| O6 | Regulatory Enclosure | 0.04 | **$46.44** |
| O7 | Financial Failure | 0.01 | **$0.00** |
| — | **Probability-weighted fair value** | **1.00** | **$127.03** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 0.35 → 0.35 | $174.79 → $175.63 |
| R1 | O2 | 0.25 → 0.25 | $110.69 → $111.53 |
| R1 | O3 | 0.15 → 0.15 | $181.16 → $181.99 |
| R1 | O4 | 0.15 → 0.15 | $56.16 → $56.99 |
| R1 | O5 | 0.05 → 0.05 | $26.76 → $27.59 |
| R1 | O6 | 0.04 → 0.04 | $45.60 → $46.44 |
| R2 | O1 | 0.35 → 0.35 | $175.63 → $172.84 |
| R2 | O3 | 0.15 → 0.15 | $181.99 → $179.09 |