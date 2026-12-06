# UnitedHealth Group — Compare Stage

The outside review produces **no change** to the corrected $350.06 probability-weighted fair value. Outside consensus assumes more near-term earnings than the probability-weighted model but less than Integrated Recovery, principally through margins. That disagreement is already represented by the existing outcome probabilities. No primary evidence establishes that the outside forecasts, fair values or price targets should replace a model driver.

All monetary figures are USD millions except per-share amounts. `[S]` means sourced, `[D]` derived and `[J]` judgment. Sources were retrieved 24 November 2026.

Calculations are reproducible in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261124T202002Z-3730/workings/05-compare-consensus-bridge.ps1). It uses `[decimal]`, verifies repeated multiplication with `1.10 × 1.10 = 1.21`, and reuses the independently checked refute schedules.

## Source-quality ranking

| Rank | Source class | Use in this review |
|---|---|---|
| 1 | SEC filings, company exhibits and regulators | Control source for reported financials, shares, debt, guidance and regulatory facts; not an outside valuation. |
| 2 | Authored institutional equity research | Morningstar’s analyst fair value and moat assessment; relatively high outside quality, although company-specific DCF inputs are proprietary. |
| 3 | Sell-side consensus aggregations | MarketScreener and S&P Global-distributed estimates; useful for identifying the central outside forecast, but contributor bases and accounting conventions can differ. |
| 4 | Transparent automated valuation | Trefis; useful because it states its DCF conventions, but its detailed segment schedules are inaccessible. |
| 5 | Price-target and estimate aggregators | StockAnalysis, Yahoo, Tenet and similar services; useful for identifying ranges and data conflicts, not for choosing model assumptions. |
| 6 | Blogs, forums and AI summaries | Leads only; none was used as evidence. |

Reported facts were checked against the SEC [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm), financial statements pp. 42–45 and Notes 5, 8, 10 and 15, and the [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/unh-20260930.htm), balance sheet p. 1, operations p. 2, cash flows p. 6 and MD&A pp. 17–23.

## Outside views

### Morningstar

Morningstar retained a **$475 fair value**, **narrow moat** and **high uncertainty** after Q3 2026. Its October note raised near-term expectations but did not materially alter fair value. The note postdates Q3 results but predates CMS’s 16 November audit proposal. ([Morningstar, “UnitedHealth Earnings: Margin Improvement Continues in Risk-Taking Operations,” 13 October 2026](https://www.morningstar.com/stocks/unitedhealth-earnings-margin-improvement-continues-risk-taking-operations).)

Morningstar’s general methodology values FCFF using a proprietary DCF and WACC, with company-specific income statement, balance-sheet, reinvestment and moat assumptions. It does not publicly disclose UnitedHealth’s WACC, explicit forecast, residual-return assumptions or balance-sheet bridge. ([Morningstar, Fair Value Estimate methodology](https://www.morningstar.com/investing-terms/fair-value-estimate); [Morningstar Equity Research methodology](https://developer.morningstar.com/content/hidden-from-navigation/morningstar-company-report-inst.pdf), “Research Methodology for Valuing Companies.”)

The narrow-moat view is not a new outcome. The run already recognizes licensing and regulatory capital, network and pharmacy scale, and Insight switching costs, while making the integrated vertical/data moat outcome-dependent. Morningstar’s fair value supplies no independently testable input that would change those gates.

### Trefis

Trefis published a **$474.63** estimate, updated 19 October 2026, using a segment sum-of-the-parts FCFF model, an **8.25% WACC**, **2.00% terminal growth**, and 2027 as its first forecast year. ([Trefis, UnitedHealth valuation](https://www.trefis.com/data/valuation/UNH), model header and methodology definitions.)

The model’s discount rate remains `9.32% = 4.91% Treasury + 4.41% ERP`. The 4.91% is the exact 24 November nominal 10-year Treasury par yield, while Trefis’s 8.25% is an earlier WACC applied to unlevered cash flow. ([U.S. Treasury, Daily Treasury Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 24 November row; [Damodaran, Implied Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), 1 November 2026.)

Trefis also predates CMS’s 16 November proposed RADV changes. Its value therefore cannot establish that the weigh stage underweighted the later regulatory evidence.

### Sell-side forecasts and targets

MarketScreener’s 24 November analyst schedules provide internally aligned revenue and common-net-income estimates:

| Fiscal year | Revenue `[S]` | Common net income `[S]` |
|---|---:|---:|
| 2026 | $448,959 | $17,475 |
| 2027 | 463,147 | 20,174 |
| 2028 | 489,511 | 22,991 |

Its quarterly schedule gives Q4 2026 revenue of $112,395 and net income of $1,757. The historical net-income column reproduces UnitedHealth’s filed common net income, including $12,056 for 2025, so it is preferable to an “adjusted EPS” series for this comparison. ([MarketScreener, Projected Income Statement](https://uk.marketscreener.com/quote/stock/UNITEDHEALTH-GROUP-INC-14750/finances/), annual table lines for net sales and net income and quarterly estimate table; data displayed 24 November 2026.)

S&P Global’s current aggregate, distributed by StockAnalysis, showed 2026 revenue of $448.96 billion, EPS of $20.61, 2027 revenue of $463.15 billion and EPS of $23.47. It also listed a $478.48 average 12-month target, with a $385–$531 range across 26 analysts. Targets do not share a disclosed cash-flow basis, rate or horizon and therefore cannot resolve a model assumption. ([StockAnalysis, UnitedHealth Forecast](https://stockanalysis.com/stocks/unh/forecast/), financial forecast and price-target tables, updated 24 November 2026.)

A lower-tier Intrinio/FMP-derived series reported 2026 revenue near $455 billion. That would require approximately $118.6 billion of Q4 revenue after the filed $336.447 billion for nine months, above the current S&P/Yahoo Q4 high estimate of $115.4 billion. The $455 billion series is therefore rejected as an aggregation inconsistency rather than treated as a second consensus.

## Consensus rebase

The run’s periods do not coincide with fiscal years:

- **Period 1:** 25 November 2026 through 24 November 2027.
- **Period 2:** 25 November 2027 through 24 November 2028.

Consensus was rebased as follows:

- P1: `37/92 × Q4 2026 + 328/365 × FY2027`.
- P2: `37/365 × FY2027 + 329/366 × FY2028`.

Consensus EPS was recomputed as rebased common net income divided by the run’s constant **902 million shares**, rather than using outside EPS or projected buybacks. The 902 million denominator is the Q3 diluted weighted-average count in the SEC earnings schedules. ([SEC Exhibit 99.1, Q3 2026 results](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/earningsrelease3q26unh.htm), earnings and share schedules pp. 9–11.)

Relative to Integrated Recovery:

- P1 consensus revenue is $10,378.89 lower and common net income is $1,396.58 lower.
- P2 consensus revenue is $15,272.24 lower and common net income is $3,184.36 lower.
- The majority of each earnings difference is margin rather than scale.

Relative to the probability-weighted schedules, outside consensus carries higher common net income in both periods. Primary evidence cannot decide which future margin path will occur. The existing outcomes already allocate 0.40 to Integrated Recovery and 0.60 collectively to paths with regulatory compression, execution relapse or separation; no probability rationale is contradicted.

## Gap decomposition

The net-income gap is defined as:

`outside consensus − Integrated Recovery`

Basis is zero because MarketScreener’s historical and forecast series is common net income, and EPS has been recomputed at the run’s 902 million shares. Scale is the revenue gap multiplied by Integrated Recovery’s net margin. Margin is the remainder.

For P1:

- Total gap: `18,835.58 − 20,232.17 = −1,396.58`.
- Scale: `(461,400.19 − 471,779.08) × 4.2885% = −445.10`.
- Margin: `−1,396.58 − 0 − (−445.10) = −951.48`.

For P2:

- Total gap: `22,711.81 − 25,896.16 = −3,184.36`.
- Scale: `(486,974.06 − 502,246.30) × 5.1554% = −787.45`.
- Margin: `−3,184.36 − 0 − (−787.45) = −2,396.91`.

## Regulatory and outcome check

Outside commentary after 16 November focused on CMS’s proposed expansion of Medicare Advantage audit recoveries. The primary CMS proposal would remove the fee-for-service adjuster, expand extrapolated recovery and change the treatment of older payment years, but it remains proposed and describes industry-level effects rather than a quantified UnitedHealth liability. ([CMS, CRUSH proposed-rule fact sheet](https://www.cms.gov/newsroom/fact-sheets/comprehensive-regulations-uncover-suspicious-healthcare-crush-proposed-rule-cms-6098-p), “Medicare Advantage and Part D Program Integrity,” “RADV Program Reforms” and “Estimated Impacts,” 16 November 2026.)

This evidence was already assigned as:

- A driver of **Regulated Utility** when regulation compresses industry economics.
- A condition of **Execution Relapse** if company-specific controls or recoveries prove materially worse.
- A condition of **Integrated Recovery** if the proposal is narrowed or successfully challenged.

It does not create a fifth cause-based outcome, nor does the primary source establish a probability change.

## Outside-method bridge

The bridge is diagnostic and is not applied to the model.

Starting from $350.06:

1. Replacing 9.32% with Trefis’s 8.25% mechanically raises the run to $430.84.
2. Then replacing 4.04% terminal growth with 2.00% reduces it to $372.69.
3. Then converting the run’s levered owner cash flow to FCFF, discounting at 8.25% and subtracting $74.331 billion of debt reduces it to $314.64.
4. Then adding the Q3 $25.845 billion cash-and-equivalents balance, consistent with Trefis’s stated enterprise-to-equity bridge, raises it to $343.29.
5. The remaining $131.34 difference to Trefis cannot be reconstructed without its segment forecasts, explicit horizon, return on new capital, minority-interest treatment and share count.

The FCFF conversion adds after-tax interest, removes net borrowing, discounts the resulting enterprise cash flow and subtracts debt. It retains the run’s forecasts and therefore isolates conventions rather than importing Trefis’s operating assumptions.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | MarketScreener consensus, quality **medium/high aggregator**, has higher P1–P2 net income than the probability-weighted model but lower revenue and net income than ID 1; primary evidence cannot select that future margin path. | Rejected | $0.00/share |
| C2 | Outside discrepancy | Morningstar’s $475 fair value and narrow-moat rating, quality **high authored research**, use a proprietary DCF whose UnitedHealth-specific rate, forecasts and residual assumptions are undisclosed and predate the 16 November CMS proposal. | Rejected | $0.00/share |
| C3 | Outside discrepancy | Trefis’s $474.63 SOTP DCF, quality **medium transparent model**, uses 8.25% WACC and 2.00% growth rather than the run’s dated Treasury-plus-ERP rate and FOMC-derived nominal growth. | Rejected | $0.00/share |
| C4 | Outside discrepancy | S&P Global’s $478.48 average target and $385–$531 range, quality **low for valuation-method comparison**, lack common cash-flow, discount-rate and horizon conventions. | Rejected | $0.00/share |
| C5 | Outside discrepancy | Tenet/MEQIRI’s approximately $455 billion FY2026 revenue series, quality **lower-tier aggregator**, implies Q4 revenue above the current consensus high after the filed nine-month result. | Rejected | $0.00/share |
| C6 | Outside discrepancy | Outside concern that expanded RADV audits require a new outcome is not supported by the primary CMS proposal, which remains proposed and is already represented in IDs 1–3. | Rejected | $0.00/share |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Probability-weighted model | $460,569.75 | $16,977.82 | $18.82 |
| P1 | ID 1 — Integrated Recovery | 471,779.08 | 20,232.17 | 22.43 |
| P1 | Outside consensus, rebased | 461,400.19 | 18,835.58 | 20.88 |
| P2 | Probability-weighted model | 478,904.26 | 20,006.08 | 22.18 |
| P2 | ID 1 — Integrated Recovery | 502,246.30 | 25,896.16 | 28.71 |
| P2 | Outside consensus, rebased | 486,974.06 | 22,711.81 | 25.18 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | $(1,396.58) | $0.00 | $(445.10) | $(951.48) |
| P2 | (3,184.36) | 0.00 | (787.45) | (2,396.91) |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $475 proprietary DCF | No company-specific convention could be changed from the public report | N/C | UnitedHealth WACC, explicit schedules, horizon, moat fade, residual value and balance-sheet adjustments |
| Trefis $474.63 SOTP/FCFF | Starting corrected probability-weighted value | $0.00 | — |
| Trefis $474.63 SOTP/FCFF | Discount rate 9.32% → 8.25% | **+$80.77** | — |
| Trefis $474.63 SOTP/FCFF | Terminal growth 4.04% → 2.00%, after the rate change | **−$58.15** | — |
| Trefis $474.63 SOTP/FCFF | Levered owner cash flow → FCFF; subtract gross debt | **−$58.06** | — |
| Trefis $474.63 SOTP/FCFF | Add $25.845 billion cash and equivalents | **+$28.65** | — |
| Trefis $474.63 SOTP/FCFF | Remaining difference from $343.29 to $474.63 | N/C | **$131.34/share:** segment forecasts, explicit horizon, `R`, SOTP allocation, minority interest and share count |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None — no outcome changed | — | — | — | — |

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
| None adopted | — | — | — |