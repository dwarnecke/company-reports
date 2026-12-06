# UnitedHealth Group — Refute Stage

The corrected probability-weighted fair value is **$350.06 per share**, down **$1.39** from the model’s $351.45. One calculation error was reproduced and corrected: period 1 used an average slice of full-year 2026 rather than the actual remaining weak fourth-quarter stub. The outcome set, probabilities, discount rate, terminal mechanics, balance-sheet arithmetic and moat gates otherwise survived review.

All monetary amounts are USD millions except per-share values. `[S]` means sourced, `[D]` derived and `[J]` judgment. All sources were retrieved 24 November 2026.

## Sources and method

Primary sources used in the recheck were:

- **F25:** SEC, [UnitedHealth Group 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm), cover; Item 1 pp. 1–8; financial statements pp. 42–45; Notes 5, 8, 10 and 15 pp. 49–71.
- **Q326:** SEC, [UnitedHealth Group Form 10-Q for the quarter ended 30 September 2026](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/unh-20260930.htm), balance sheet p. 1, operations p. 2, cash flows p. 6, Notes 4, 7 and 9 pp. 10–16, MD&A pp. 17–23.
- **E326:** SEC Exhibit 99.1, [UnitedHealth Group third-quarter 2026 results](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/earningsrelease3q26unh.htm), pp. 3–16.
- **Treasury:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 24 November 2026 row, 10-year column.
- **ERP:** Aswath Damodaran, [Implied Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), 1 November 2026 trailing-12-month adjusted-payout estimate.
- **Long-run growth:** Federal Reserve, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1, longer-run real GDP and PCE inflation medians.
- **Post-cutoff check:** SEC, [UnitedHealth Group filings](https://www.sec.gov/edgar/browse/?CIK=731766&owner=exclude), and UnitedHealth Group, [press-release archive](https://www.unitedhealthgroup.com/newsroom/press-releases.html), entries available through 24 November 2026.

The independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261124T202002Z-3730/workings/04-refute-recompute.ps1). It re-enters the reported history and model drivers, uses `[decimal]` arithmetic, builds discount factors by repeated multiplication, checks that `1.10 × 1.10 = 1.21`, and does not import the model’s calculated schedules.

## Findings

### R1 — Period-1 timing

The model used:

`1/12 × FY2026 + 11/12 × FY2027`

for the annual period ending 24 November 2027. That treatment is not neutral because FY2026 includes nine strong reported months and a deliberately weak modeled fourth quarter.

The exact period contains 37 days from 25 November through 31 December 2026 and 328 days from 1 January through 24 November 2027. The corrected bridge is therefore:

`37/92 × modeled Q4 2026 + 328/365 × FY2027`

E326 reports nine-month segment results, while the model’s FY2026 bridge adds fourth-quarter segment operating income of $1.000 billion for UnitedHealthcare, $0.300 billion for Optum Health, $1.000 billion for Optum Insight and $1.300 billion for Optum Rx—$3.600 billion in total `[J]`. Full-year bridged operating income was $27.144 billion, so taking one-twelfth of the full-year amount improperly brought part of the stronger first nine months into the remaining stub.

| ID | Modeled P1 revenue `[D]` | Corrected P1 revenue `[D]` | Modeled P1 operating income `[D]` | Corrected P1 operating income `[D]` |
|---|---:|---:|---:|---:|
| 1 | $472,444 | $471,779 | $31,419 | $30,031 |
| 2 | 464,611 | 464,100 | 28,507 | 27,177 |
| 3 | 436,221 | 436,268 | 18,539 | 17,404 |
| 4 | 443,487 | 443,392 | 24,579 | 23,326 |

The correction flows through later segment revenue because each subsequent period grows from period 1. Its probability-weighted effect is:

- ID 1: `−$1.7321 × 0.40 = −$0.6928`.
- ID 2: `−$1.3777 × 0.35 = −$0.4822`.
- ID 3: `−$0.7985 × 0.20 = −$0.1597`.
- ID 4: `−$1.0287 × 0.05 = −$0.0514`.

Total effect: **−$1.3861, rounded to −$1.39 per share `[D]`.**

### Baseline and arithmetic checks

The TTM baseline was independently rebuilt as FY2025 plus 9M2026 less 9M2025 using F25 pp. 42 and 45 and Q326 pp. 2 and 6. It agrees with research and the model:

| TTM line | Recomputed `[D]` |
|---|---:|
| Revenue | $449,662 |
| Operating income | 23,924 |
| Common net income | 15,884 |
| D&A | 4,259 |
| Capex and capitalized software | 3,369 |
| Working-capital investment | (3,832) |
| SBC | 1,019 |
| Acquisitions and other transactions | 1,611 |

The working-capital release is not perpetuated in the central forecasts. SBC remains an operating expense and is never added back.

The 24 November Treasury yield is 4.91% `[S]`, and the 1 November implied ERP is 4.41% `[S]`; their unrounded decimal sum is `r = 9.32% [D]`. The probabilities add to exactly 1.00. Terminal growth remains `g = 1.02 × 1.02 − 1 = 4.04% [D]`.

For all four corrected outcomes:

- Interest is charged on opening debt.
- Net borrowing equals `L × net investment`, except in the no-borrowing sensitivity.
- Every annual operating balance sheet has a zero balance check.
- Period-11 net investment equals exactly `(g/R) × period-11 NOPAT`.
- Discount factors are accumulated by repeated multiplication.
- No equity floor binds.

### Owner cash flow and terminal recomputation

Owner cash flow was independently calculated as:

`common net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`

| ID | Corrected P1 owner cash flow `[D]` | PV, periods 1–10 `[D]` | P11 NOPAT `[D]` | P11 net investment `[D]` | P11 owner cash flow `[D]` | Terminal-value PV `[D]` |
|---|---:|---:|---:|---:|---:|---:|
| 1 | $19,439.518 | $196,421.420 | $46,430.701 | $17,491.491 | $31,795.301 | $247,020.381 |
| 2 | 16,125.613 | 124,276.852 | 30,159.950 | 12,184.620 | 18,484.332 | 143,606.335 |
| 3 | 7,448.773 | 71,777.936 | 22,665.714 | 9,825.052 | 11,935.481 | 92,727.760 |
| 4 | 8,564.238 | 99,736.533 | 29,186.308 | 11,791.268 | 17,335.668 | 134,682.272 |

Terminal reinvestment is 37.6723% of NOPAT in ID 1, 40.40% in IDs 2 and 4, and 43.3476% in ID 3 `[D]`.

### Outcomes and probabilities

No missing or overlapping outcome was established:

- **Integrated Recovery** depends on durable repricing, execution recovery and continued integrated-platform economics.
- **Regulated Utility** depends on industry-wide regulation compressing economics while leaving a viable going concern.
- **Execution Relapse** depends on company-specific underwriting, reserve, care-delivery or control failures.
- **Structural Separation** requires an ownership-changing legal, regulatory or voluntary event and is not merely a worse margin case.

Default or restructuring remains unsupported as a present outcome. At the latest balance sheet the group was operating cash-flow positive, while F25 Note 10 reports $43.1 billion of regulated subsidiary capital against approximately $23.2 billion required. Negative parent-debt outlooks and restricted cash are risks, but not evidence of current insolvency. The original 0.40/0.35/0.20/0.05 probabilities therefore remain judgments rather than contradicted estimates.

Because the valuation date and review date are both 24 November 2026, there is no elapsed post-valuation period. The SEC filing list and company release archive contained no later filing or release requiring an outcome change.

### Moats and terminal returns

The current barriers used to gate `R > r` remain supported:

- F25 Item 1 describes the state and federal licensing, government contracting and regulatory-capital infrastructure required for UnitedHealthcare.
- F25 Item 1 reports multiyear Optum Insight arrangements and $31.1 billion of backlog, including $18.2 billion external `[D]`, supporting workflow captivity while also showing significant affiliated demand.
- F25 Item 1 reports Optum Rx’s approximately 64,000-pharmacy network and $188 billion of pharmaceutical spend managed in 2025, supporting scale rather than treating market share alone as a moat.
- These barriers reside in UnitedHealthcare, Optum Insight and Optum Rx—segments large enough to influence consolidated terminal economics.

Thus ID 1 can retain `R = 10.724073%`, IDs 2 and 4 can retain `R = 10.00%`, and ID 3 correctly uses `R = r = 9.32%`. The moat gate affects `R`, not the terminal margin.

The label “normalized TTM ROIC” is too strong. Q326 Note 4 reports approximately $1.440 billion of favorable prior-year reserve development in 9M2026, while E326 also reports portfolio gains and restructuring effects. Applying a normalized 20% tax rate does not normalize the operating-income numerator. The 10.724073% calculation is therefore relabeled **TTM after-tax operating return on average debt plus equity**. Selectively removing the reserve development without consistently normalizing offsetting items would not produce a better benchmark, so the numerical `R` is unchanged.

### Margins, reinvestment and excess assets

The corrected period-10 margins are 7.60%, 5.52%, 4.76% and 5.88% `[D]`. They remain within the cited operating record:

- FY2024: `32,287 / 400,278 = 8.07% [D]`.
- FY2023: `32,358 / 371,622 = 8.71% [D]`.
- FY2025 stressed result: `18,964 / 447,567 = 4.24% [D]`.
- Q3 2026: `6,563 / 112,694 = 5.82% [D]`.

Those benchmarks do not prove the future margins, but they do reject the claim that the selected terminal margins are outside demonstrated economics.

The $0 excess-assets amount remains a conservative policy convention, not a sourced fact. F25 Note 10 shows substantial statutory capital above stated requirements, but it also shows that subsidiary distributions are regulated and that the parent supplied a net $535 million to regulated subsidiaries in 2025 after receiving $9.2 billion in 2024. Q326 discloses only approximately $1.2 billion available for general corporate use. No current subsidiary-level statutory statements or approved dividend capacity establish a distributable amount at 24 November 2026, so no excess-asset correction can be supported.

Unresolved legal loss ranges, final 2026 statutory capital, and company-specific separation costs remain unavailable. They are already represented as outcome conditions or explicit judgments; the evidence does not support adding a separate deterministic charge.

## Corrections applied

1. Period 1 now uses the exact Q4/FY2027 day-weighted bridge. All later revenue, owner cash flow, terminal values and four sensitivities were rerun.
2. “Normalized TTM ROIC” is relabeled “TTM after-tax operating return on average debt plus equity.” No numerical assumption changes.
3. No outcome, probability, terminal moat, `R`, share count, debt share or excess-asset convention changes.
4. Corrected probability-weighted value: **$350.06 per share `[D]`**.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Period 1 used one-twelfth of full-year 2026 instead of the actual remaining Q4 stub despite the weak Q4 bridge documented from E326 pp. 9–16. | Confirmed; applied | **−$1.39/share** |
| R2 | Calculation error | The TTM baseline was alleged to contain bridge errors, but FY2025 + 9M2026 − 9M2025 reconciles every material line to F25 pp. 42, 45 and Q326 pp. 2, 6. | Rejected | $0.00/share |
| R3 | Calculation error | Discounting, probability addition, terminal reinvestment or balance-sheet totals were alleged to be wrong, but the independent decimal recomputation reproduced them and all balance checks equal zero. | Rejected | $0.00/share |
| R4 | Assumption | The 10.724073% benchmark was called normalized even though Q326 Note 4 and E326 show reserve development and other one-offs in its numerator. | Confirmed; applied to label only | $0.00/share |
| R5 | Assumption | The outcomes were alleged to overlap or omit a presently supported default case, but their causes remain distinct and Q326/F25 do not establish current insolvency. | Rejected | $0.00/share |
| R6 | Assumption | Above-`r` terminal returns were alleged to lack current, sufficiently large moats, but F25 Item 1 supports licensing/capital, workflow and pharmacy-scale barriers in material segments. | Rejected | $0.00/share |
| R7 | Assumption | F25’s statutory-capital surplus was alleged to prove excess assets above zero, but F25 Note 10 and Q326 do not establish a presently distributable amount. | Rejected | $0.00/share |
| R8 | Assumption | Period-10 margins were alleged to exceed demonstrated economics, but F25 and E326 place them within the company’s FY2023–FY2025 and Q3 2026 range. | Rejected | $0.00/share |
| R9 | Assumption | A post-valuation filing or release was alleged to require new outcomes, but the valuation and review dates coincide and the SEC/company archives contain no later source. | Rejected | $0.00/share |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| 1 — Integrated Recovery | $493.35 | **$491.62** |
| 2 — Regulated Utility | 298.37 | **296.99** |
| 3 — Execution Relapse | 183.18 | **182.38** |
| 4 — Structural Separation | 260.92 | **259.89** |
| **Probability-weighted** | **$351.45** | **$350.06** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| 1 | $599.05 | $417.79 | $428.03 | $524.36 |
| 2 | 359.71 | 253.81 | 251.66 | 316.57 |
| 3 | 214.68 | 158.35 | 145.64 | 166.48 |
| 4 | 318.30 | 219.79 | 213.70 | 246.82 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| 1 | Integrated Recovery | 0.40 | $491.62 |
| 2 | Regulated Utility | 0.35 | 296.99 |
| 3 | Execution Relapse | 0.20 | 182.38 |
| 4 | Structural Separation | 0.05 | 259.89 |
|  | **Probability-weighted fair value** | **1.00** | **$350.06** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---:|---:|---:|
| R1 | 1 | 0.40 → 0.40 | $493.35 → $491.62 |
| R1 | 2 | 0.35 → 0.35 | $298.37 → $296.99 |
| R1 | 3 | 0.20 → 0.20 | $183.18 → $182.38 |
| R1 | 4 | 0.05 → 0.05 | $260.92 → $259.89 |