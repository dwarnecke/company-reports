# Review

No review-stage fixes were necessary. The independently rebuilt model reproduces every corrected outcome and all 16 sensitivities to the cent. The final probability-weighted fair value remains **$169.83 per share**.

Figures below are labeled implicitly as sourced (`S`), derived (`D`), or judgment (`J`).

## Applied-finding audit

- **R1—terminal growth:** CBO’s February 2026 dataset reports **3.522% nominal GDP growth for 2056 (S)**. Selecting that final forecast year as perpetual growth remains a judgment. Recomputing all outcomes reproduced the recorded changes—IC $216.37→$209.66, CO $124.04→$121.11, CF $172.70→$167.68, and RU $98.28→$96.26—and an exact weighted effect of **$(5.045386) per share (D)**, or $(5.05). [CBO, *The Long-Term Budget Outlook Data: 2026 to 2056*](https://www.cbo.gov/publication/62044), economic-data section; [CBO Open Data, `rates_2026-02.csv`](https://raw.githubusercontent.com/US-CBO/cbo-data/main/data/economic/long_term_economic/rates_2026-02.csv), row `2056,nominal_gdp_growth,3.522`; retrieved November 24, 2026.

- **R2—financing debt:** Amazon reports $173.125 billion long-term debt and $6.827 billion current debt, $14.495 billion present-value finance-lease liabilities, and $0.426 billion current plus $9.300 billion long-term financing obligations (all S). Thus financing debt is **$204.173 billion (D)** and `L = $204.173bn / $424.9021bn = 48.051775% (D)`. Recalculation reproduced IC $209.66→$209.58, CO $121.11→$121.10, CF $167.68→$167.62, and RU $96.26→$96.24, with an exact weighted effect of **$(0.056454) per share (D)**, or $(0.06). [Amazon.com, Inc., Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), consolidated balance sheet p.6; Note 3 lease-liability table p.14; Note 4 commitments footnote (1) p.15; Note 5 debt table p.18; retrieved November 24, 2026.

Compare adopted no discrepancy, so it introduced no further change requiring source or effect verification.

## Independent recomputation

The separate decimal calculation in [06-review-outcomes.ps1](C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261124T210022Z-6ce3/workings/06-review-outcomes.ps1) independently rebuilt:

- Period 1 from 37/92 of Q4 2026 and 328/365 of FY2027.
- All ten years of segment revenue, income, reinvestment, borrowing, owner cash flow, and discounting.
- Forty annual operating balance sheets; every one balanced.
- Every owner-cash-flow identity, including SBC remaining an expense.
- Period-11 reinvestment as `(g/R) × NOPAT`.
- Terminal values, excess assets, equity values, and per-share values.
- All four sensitivities for each outcome.

Exact recomputed per-share values were:

- IC: $209.576106318813
- CO: $121.095508139726
- CF: $167.619250185899
- RU: $96.236270209557

All sixteen sensitivities matched Refute’s published figures to the cent, so no schedule is reprinted or changed.

## Final-table checks

- Probabilities total **1.000000000000** and are all in 0.05 increments.
- Every outcome has a unique ID, name, probability, and value.
- Refute’s change log contains R1 and R2 rows for every affected outcome; Compare made no changes.
- Using the displayed outcome values:

`0.50×209.58 + 0.25×121.10 + 0.15×167.62 + 0.10×96.24 = 169.832`, which rounds to **$169.83**.

- Using unrounded schedules gives $169.828444743178, which also rounds to **$169.83**.
- The final JSON parses, contains exactly `name`, `probability`, and `fair_value`, and matches the table.

The review preserves the earlier limitations: the scenario probabilities are judgments; using CBO’s last projected nominal growth rate as a perpetual rate is a judgment; private-investment recoveries remain uncertain; and no public balance-sheet bridge establishes cash movements between September 30 and the November 24, 2026 valuation date.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| IC | Integrated compounding | 0.50 | $209.58 |
| CO | Cloud overbuild | 0.25 | $121.10 |
| CF | Commerce fragmentation | 0.15 | $167.62 |
| RU | Mandated unbundling | 0.10 | $96.24 |

**Weighted fair value: $169.83 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Integrated compounding", "probability": 0.5, "fair_value": 209.58},
  {"name": "Cloud overbuild", "probability": 0.25, "fair_value": 121.10},
  {"name": "Commerce fragmentation", "probability": 0.15, "fair_value": 167.62},
  {"name": "Mandated unbundling", "probability": 0.1, "fair_value": 96.24}
]
```