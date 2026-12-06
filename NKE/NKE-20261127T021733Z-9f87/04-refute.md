# NIKE, Inc. — Refute

The analysis survives independent recomputation. I found no reproducible calculation error or primary-source contradiction that justifies changing an outcome, probability, assumption or value. The corrected probability-weighted value remains **$34.56 per share**.

All sources were retrieved November 26, 2026. Calculations were rebuilt independently with `[decimal]` arithmetic and repeated discount-factor division in `04-refute-recompute.ps1`; the known check produced `$100 / 1.10² = $82.644628`.

## Findings

### Historical baseline and constants

The filing inputs independently reproduce the research baseline:

| USDm | Independent calculation | Result |
|---|---:|---:|
| Revenue | 46,398 − 11,720 + 11,213 | 45,891 |
| Operating income | 3,797 − 927 + 888 | 3,758 |
| Net income | 3,108 − 727 + 712 | 3,093 |
| D&A | 747 − 190 + 193 | 750 |
| Capex | 684 − 207 + 199 | 676 |
| Working-capital investment | 1,678 − 897 + 846 | 1,627 |
| SBC | 715 − 185 + 158 | 688 |
| Other reinvestment | 65 − 0 + 0 | 65 |

The annual inputs are from Nike’s FY2026 statements, and the quarterly bridge is from Q1 FY2027. [NIKE, FY2026 Form 10-K, financial statements pp. 55–58](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm); [NIKE, Q1 FY2027 Form 10-Q, financial statements pp. 1–5](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

The discount rate also reproduces exactly:

`4.85% + 4.41% = 9.26%`.

Treasury’s November 25 row shows 4.85% in the nominal ten-year column. Damodaran’s November 1 update reports a 4.41% trailing-12-month adjusted-payout ERP. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 25, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premium update, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

The probabilities sum exactly to 1.00.

### Independent valuation reconstruction

I rebuilt segment revenue from each stated growth vector, calculated income from operating margin rather than copying the income schedule, rolled working capital from its opening balance, recomputed debt and owner cash flow, and rebuilt the discount factors independently.

| Outcome | P1 owner cash flow | PV P1–P10 | Terminal value at P10 | PV terminal value | Excess assets | Recomputed per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 2,030.4 | 25,463.4 | 110,726.6 | 45,670.9 | 6,378.27 | 52.225216 |
| O2 | 1,870.2 | 16,830.9 | 54,673.0 | 22,550.7 | 6,378.27 | 30.831361 |
| O3 | 1,080.7 | 5,524.0 | 22,874.0 | 9,434.7 | 6,378.27 | 14.376077 |
| O4 | — | — | — | — | — | 0.000000 |

Differences from the displayed model values are only rounding: -$0.004784 for O1, +$0.001361 for O2 and -$0.003923 for O3. None changes a reported cent.

The recovery calculation also reproduces:

- Recoverable assets: $20,024.20 million.
- Claims including administration: $23,963.42 million.
- Unfloored common recovery: -$3,939.22 million, or -$2.65 per share.
- Floored O4 value: $0.

### Period 1

Q1 FY2027 annualized revenue was $44,852 million, but management subsequently reaffirmed a high-single-digit FY2027 decline, approximately 6% adjusted operating margin, and pressure extending into FY2028. The modeled P1 spans approximately December 2026 through November 2027, so a simple annualization of Q1 would be the wrong comparator. [NIKE, Q1 FY2027 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm); [NIKE, 2026 Investor Day transcript, David Denton FY2027 guidance](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript).

- O1’s -8.51% revenue growth and 6.0% margin follow management’s near-term path.
- O2’s -10.92% and 5.5% reflect a longer cleanup without broad product renewal.
- O3’s -16.01% and 3.0% deliberately depart from guidance because failure of the consumer and product moats is that outcome’s cause.

The different P1 figures therefore follow the outcome definitions rather than conflicting assumptions.

### Outcomes and probabilities

The four outcomes remain mutually distinguishable by cause:

- O1 depends on renewed product demand and consumer affinity.
- O2 depends on cost and working-capital discipline without full consumer renewal.
- O3 depends on sustained competitive share loss but ordinary financing access.
- O4 requires the additional event of formal financial or operational distress.

O4 is not merely a more severe numeric tail of O3 because the stage rules require restructuring or default to be valued as a separate recovery state. Rapid recovery and stronger margins remain tails within O1 rather than separate outcomes.

The evidence still supports uncertainty on both sides: Nike reported Running momentum, wholesale resilience and logistics savings, but companywide footwear units, Direct, China and Converse remained weak. No rationale is missing, and no source establishes a superior probability set. [NIKE, Q1 FY2027 Form 10-Q, MD&A pp. 22–31](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm); [NIKE, Investor Day transcript, strategy and financial-framework sections](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript).

### Moats and terminal return

Nike’s trademarks are legal barriers, but the model does not use trademarks alone to justify excess terminal returns. O1’s `R = 15%` depends on the outcome-specific renewal of consumer affinity, product-creation know-how, sport relationships and scale across the principal NIKE Brand geographies. Those segments represent nearly all current revenue, so the assumed moat is large enough to carry the terminal return.

Nike has registrations in more than 190 jurisdictions, specialist research and product teams, athlete testing and multiple patented technologies. The same filing says patents expire at different times and competition depends on innovation, consumer affinity, price and distribution. That supports the research stage’s outcome-dependent classification rather than a structural product moat. [NIKE, FY2026 Form 10-K, Business pp. 3–5, “Competition” and “Trademarks and Patents”](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

The 15% benchmark is below Nike’s reported FY2026 ROIC of 18.7% and FY2025 ROIC of 20.2%. Reported ROIC is an average return rather than a direct observation of returns on new capital and includes leases as debt, so it is imperfect evidence. It nevertheless supports rather than contradicts 15%; there is no sourced figure with which to replace it. O2 and O3 correctly set `R = r` because their surviving trademarks and distribution do not protect excess new-investment returns. [NIKE, FY2026 Form 10-K, ROIC reconciliation pp. 29–30](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

### Margins and reinvestment

Each operating margin recomputes exactly as gross margin less demand creation and overhead:

- O1: 6.0% in P1, 13.4% in P5 and 15.8% in P10.
- O2: 5.5%, 10.1% and 11.2%.
- O3: 3.0%, 3.8% and 7.5%.

O1’s recovery contains high incremental operating margins while cost ratios normalize. That is aggressive, but it is not hidden: management expects $2.5 billion of annual Pace savings by FY2031, split approximately equally between gross margin and overhead, with less than 20% reinvested. O1 reaches 13.4% around the FY2031 period, within management’s 12%–14% framework. O2 and O3 remain below it. The pre-fade sensitivities quantify failure to complete the later margin recovery. [NIKE, Investor Day transcript, Pace and margin bridge](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript).

Capex, D&A and other reinvestment were independently recomputed from revenue ratios. SBC remains inside operating overhead in every period and is never added back.

The P1 working-capital releases of $894 million, $850 million and $815 million are substantial but arise from declining revenue plus inventory cleanup. They are not larger than the reduction in the corresponding operating balances, and management itself targets approximately $1 billion of working-capital release by FY2031. The timing is judgmental, but no filing disproves it.

### Terminal-year calculations

The terminal reinvestment formula is correctly applied to P11 NOPAT, not balance-sheet invested capital:

| Outcome | P11 NOPAT | `g / R` | Independently computed P11 net investment |
|---|---:|---:|---:|
| O1 | 7,385.7489 | 25.3333% | 1,871.0564 |
| O2 | 4,214.2589 | 41.0367% | 1,729.3935 |
| O3 | 1,935.7323 | 41.0367% | 794.3610 |

Each equals `(g / R) × P11 NOPAT` to the displayed precision. Terminal owner cash flow then deducts that investment and adds `L × net investment`.

The independent rate, no-borrowing and P6-ratio-hold sensitivities reproduce every reported value. In the no-borrowing case, positive borrowing is prohibited while debt repayment from negative net investment remains allowed.

### Balance sheets

Every independently rebuilt balance sheet has a zero balance error in all 30 going-concern years. The largest difference between independently calculated total assets and the model’s displayed one-decimal totals was $0.049 million, entirely presentation rounding.

The equity line is a residual in an operating balance sheet, not a forecast of GAAP retained earnings. That convention was explicit and is not a calculation error.

### Taxes

The tax filing presents two genuine uncertainties:

- A tax holiday contributed $254 million in FY2026 and generally expires in 2031, but it may be extended or terminated early.
- Nike disclosed $96 million of tax-effected state and foreign loss carryforwards, some of which expire and some of which are subject to valuation allowances.

[NIKE, FY2026 Form 10-K, income-tax note pp. 71–74](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

The model raises effective rates after P5 but does not assume the full $254 million benefit disappears without offsets. The filing cannot establish the post-2031 effective rate because the holiday’s extension and interaction with foreign tax credits and U.S. cross-border provisions are unresolved. Nor does it establish that the $96 million loss asset can be monetized independently of the modeled rates. A tax-rate correction would therefore substitute one unsupported judgment for another.

### Debt, excess assets and funding

The excess-assets bridge reproduces:

`$6,903 cash + $1,465 short-term investments − $613 October dividend payment − $1,376.73 minimum operating cash = $6,378.27 million`.

The November dividend is correctly retained as a cum-dividend owner claim because its December 1 record date follows the November 26 valuation date. [NIKE, Q1 FY2027 Form 10-Q, balance sheet and shareholders’ equity](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm); [NIKE, November 19, 2026 dividend declaration](https://investors.nike.com/news-events/press-releases/detail/579/nike-inc-declares-0-41-quarterly-dividend).

No available filing explains whether the November 1, 2026 note was repaid or refinanced. Management said maturities would be handled through repayment and possible refinancing while maintaining market access. The model follows the required refinancing convention and carries the unresolved fact into O4’s financing condition; it does not claim the settlement is known. [NIKE, Investor Day transcript, capital-allocation remarks](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript).

The 3% minimum cash balance remains unsupported by a company requirement, but it is openly labeled judgment. No primary source establishes a different required balance, so it cannot be corrected evidentially.

### Evidence after the valuation date

The valuation and retrieval dates are both November 26, 2026. Nike’s official filing list contained no filing after November 23, and its latest press release was November 20. Therefore no post-valuation company evidence existed to change an outcome. [NIKE, official SEC filing list](https://investors.nike.com/sec-filings/all-sec-filings); [NIKE, official press-release list](https://investors.nike.com/news-events/press-releases).

## Corrections

None. No finding met the standard for an applied correction.

Probabilities remain 0.40, 0.35, 0.20 and 0.05. Per-share values remain $52.23, $30.83, $14.38 and $0.00. The independently recomputed probability-weighted value is $34.556278, which rounds to the model’s $34.56.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The objection that the TTM baseline, `r` or probabilities were miscomputed is rejected: filing bridges reproduce $45,891 revenue and the other baseline lines, Treasury and Damodaran reproduce 9.26%, and probabilities sum to 1.00. | Rejected | $0.00 |
| R2 | Calculation error | The objection that owner cash flow, discounting, terminal value, recovery or sensitivities contain arithmetic errors is rejected by the independent decimal rebuild. | Rejected | $0.00 |
| R3 | Calculation error | The objection that terminal reinvestment uses balance-sheet capital is rejected: each outcome exactly uses `(g / R) × P11 NOPAT`, and all balance sheets balance. | Rejected | $0.00 |
| R4 | Assumption | The objection that P1 conflicts with guidance is rejected: O1 follows the high-single-digit decline and 6% margin framework, while O2 and O3 depart for their stated outcome-specific causes. [Nike Investor Day, FY2027 guidance] | Rejected | $0.00 |
| R5 | Assumption | The objection that the four outcomes overlap or omit a supported alternative is rejected: O1–O3 have different operating causes, and O4 is the required distinct formal-distress state. [Nike Q1 10-Q; Investor Day] | Rejected | $0.00 |
| R6 | Assumption | The objection that O1’s 15% `R` lacks a qualifying moat or benchmark is rejected: the assumed renewed barriers cover the principal NIKE Brand business and 15% is below reported 18.7% ROIC, while O2/O3 correctly use `R = r`. [Nike 10-K, Business and ROIC reconciliation] | Rejected | $0.00 |
| R7 | Assumption | The objection that margins, working capital or post-2031 taxes are demonstrably wrong is rejected: the paths reconcile to explicit cost lines, while filings do not determine future sell-through, tax-holiday extension or usable loss timing. [Nike 10-K tax note; Investor Day Pace framework] | Rejected | $0.00 |
| R8 | Assumption | The objection that excess assets or debt treatment ignore a known post-balance-sheet event is rejected: the October dividend is removed, the November dividend is cum-dividend, and the debt-maturity settlement remains undisclosed and is treated under the required refinancing convention. [Nike Q1 10-Q; dividend release; Investor Day] | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $52.23 | $52.225216 → **$52.23** |
| O2 | $30.83 | $30.831361 → **$30.83** |
| O3 | $14.38 | $14.376077 → **$14.38** |
| O4 | $0.00 | **$0.00** |
| Probability-weighted | $34.56 | $34.556278 → **$34.56** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $63.71 | $44.31 | $47.51 | $48.93 |
| O2 | $35.86 | $27.17 | $26.58 | $29.69 |
| O3 | $16.41 | $12.89 | $12.47 | $11.15 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Performance renewal | 0.40 | **$52.23** |
| O2 | Managed maturity | 0.35 | **$30.83** |
| O3 | Brand erosion | 0.20 | **$14.38** |
| O4 | Forced reset | 0.05 | **$0.00** |
| **Probability-weighted conclusion** | **Fair value per share** | **1.00** | **$34.56** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| No applied findings | — | No change | No change |