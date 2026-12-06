# Salesforce (CRM) — Review

**No errors require fixing.** Compare applied no changes, while Refute changed O1–O4 through findings R1–R3. Each changed outcome was recomputed from its drivers, and every value, sensitivity sequence, finding effect, and change-log entry reproduced.

The final check is reproducible in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261124T202012Z-0a32/workings/06-review-final-check.ps1). It uses `[decimal]` arithmetic and repeated division for discount factors. The control calculation \(100/1.10/1.10\) returned 82.64.

## Recalculation results

No baseline item was changed by Refute or Compare, so no baseline schedule required correction. The four changed going-concern outcomes recomputed as follows:

| ID | Earlier corrected value | Recomputed value | Explicit-period PV | Terminal value at period 10 | Terminal-value PV | Difference |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $355.88 | $355.88 | $90,496.95m | $428,972.67m | $175,967.88m | $0.00 |
| O2 | 211.93 | 211.93 | 59,851.91m | 226,586.86m | 92,947.67m | 0.00 |
| O3 | 88.80 | 88.80 | 29,511.06m | 63,518.24m | 26,055.67m | 0.00 |
| O4 | 177.89 | 177.89 | 53,817.89m | 175,766.42m | 72,100.73m | 0.00 |

O5’s $30,487.8 million recovery assets remain below $39,921 million financing debt. Its unfloored value recomputes to **−$11.95 per share**, so the zero floor remains correct.

For every going concern, the review independently checked:

- Segment revenue from the FY2027 starting values and outcome-specific growth.
- Annual owner-cash-flow identities.
- Period-end timing and repeated-decimal discounting.
- Periods 6–10 reinvestment transition.
- Period-11 reinvestment as \((g/R)\times\text{NOPAT}\).
- Terminal owner cash flow, terminal value, and its period-10 present value.
- Debt, owners’ capital, and balance-sheet equality.
- Excess assets and the constant 789.637 million share count.

All balance and formula differences were below $0.000001 million.

## Applied-finding checks

**R1 — reinvestment fade.** The corrected schedules retain periods 1–5 and move periods 6–10 linearly toward the terminal reinvestment requirement. Period 10 now exactly equals \((g/R)\times\text{period-10 NOPAT}\), while period 11 grows consistently from it. Salesforce’s filing confirms material economic reinvestment outside property capex through capitalized contract-acquisition costs and acquisitions. See [Salesforce FY2027 Q2 Form 10-Q, Note 2, lines 566–572, and Note 6](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm) (reopened 24 November 2026). The staged weighted effect reproduces at **−$8.26 per share**.

**R2 — discount rate.** Treasury’s 24 November 2026 row reports **4.91%** in the 10-year column, while Damodaran reports a **4.41%** trailing-12-month adjusted-payout ERP on 1 November 2026. The corrected rate is therefore exactly **9.32%**. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 24 November row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) (reopened 24 November 2026). The staged weighted effect reproduces at **+$0.35 per share**.

**R3 — O4 return on new capital.** O4’s defining cause is recurring acquisition capital earning inadequate returns. Assigning 12% to that same terminal capital would contradict the outcome. Salesforce states that acquisitions are a continuing use of cash and debt and may include large-scale transactions; Braze added a $5.66 billion enterprise-value transaction. Sources: [Salesforce FY2026 Form 10-K, Item 1, “Mergers and Acquisitions and Strategic Investments,” lines 297–303](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm) and [Salesforce/Braze acquisition release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000119312526425881/d516983dex991.htm) (reopened 24 November 2026). O4’s \(R=r=9.32\%\) remains supported, and its weighted effect reproduces at **−$0.37 per share**.

The staged change log also reproduced every before-and-after value:

- R1 changed O1–O4 to $355.23, $211.59, $88.70, and $182.18.
- R2 changed them to $355.88, $211.93, $88.80, and $182.46.
- R3 changed O4 from $182.46 to $177.89.

## Integrity checks

- Probabilities sum to exactly **1.000000**, within \(10^{-9}\).
- O1–O3 use 0.05 probability steps; the sub-0.10 outcomes O4 and O5 use permitted 0.01 steps.
- Every outcome has an ID, name, probability, and nonnegative value.
- Every refute-stage outcome change appears in its change log; Compare applied none.
- From the displayed two-decimal values:

\[
0.25(355.88)+0.40(211.93)+0.25(88.80)+0.08(177.89)+0.02(0)=210.1732
\]

This rounds to **$210.17**.

- The unrounded DCF values also produce **$210.17**.
- The final JSON parses, contains exactly `name`, `probability`, and `fair_value`, and matches the outcome table row for row.

No schedule changed during Review, so none is reprinted.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic control plane | 0.25 | $355.88 |
| O2 | Durable incumbent | 0.40 | $211.93 |
| O3 | Interface erosion | 0.25 | $88.80 |
| O4 | Acquisition drag | 0.08 | $177.89 |
| O5 | Severe impairment | 0.02 | $0.00 |

**Weighted fair value: $210.17 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Agentic control plane", "probability": 0.25, "fair_value": 355.88},
  {"name": "Durable incumbent", "probability": 0.40, "fair_value": 211.93},
  {"name": "Interface erosion", "probability": 0.25, "fair_value": 88.80},
  {"name": "Acquisition drag", "probability": 0.08, "fair_value": 177.89},
  {"name": "Severe impairment", "probability": 0.02, "fair_value": 0.00}
]
```