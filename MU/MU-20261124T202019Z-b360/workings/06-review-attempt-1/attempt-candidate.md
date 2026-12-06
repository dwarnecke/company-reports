# Micron Technology, Inc. (MU) — Review stage

The final model passes review unchanged. Every refute-adjusted outcome reproduces to the previously reported cent; Compare adopted no changes. The probability-weighted fair value remains **$809.16 per share**.

Unless stated otherwise, monetary amounts are USD millions. **[S]** denotes sourced, **[D]** derived and **[J]** an inherited judgment. Sources were reopened November 24, 2026.

## Findings

No review-stage error was found.

The independent calculation in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261124T202019Z-b360/workings/06-review-final.ps1:1) reimplements the valuation with `[decimal]` arithmetic and repeated division. Its control calculation reproduces the present value of $100 discounted twice at 10% as $82.64462809917355371900826446.

### Recalculation

Period 1 ends November 24, 2027, cash is discounted at each period end, and the ten-period schedules use the final corrected rate of 9.32%. Terminal investment was independently calculated as `(g/R) × period-11 NOPAT`.

| ID | Before R1 [D] | After R1 [D] | Final after R2 [D] | Previously printed final |
|---|---:|---:|---:|---:|
| A | $1,462.253335 | $1,466.395772 | $1,468.816235 | $1,468.82 |
| B | $852.525499 | $856.681099 | $857.896067 | $857.90 |
| C | $272.344336 | $276.525823 | $276.819451 | $276.82 |
| D | $365.257916 | $369.452242 | $369.869180 | $369.87 |

The terminal values independently reproduce as $2,148,418.9 for A, $1,046,764.7 for B, $332,984.3 for C and $477,917.3 for D [D]. Each value adds unchanged excess assets of $48,706 [D/J] and divides by 1,150 million shares [J].

Outcome E’s recovery waterfall recomputes to **negative $19,847.3 million before the equity floor**, leaving common equity at $0.00 [D].

### Applied-finding checks

- **R1:** Micron reported $3,319 of government-incentive receivables and $8,618 of PP&E-related accounts payable. Removing both capital-related balances from operating working capital reproduces corrected opening NWC of:

  `(36,197 − 3,319) + 10,372 + 1,067 − (22,605 − 8,618) − 4,386 − 12,895 = 13,049` [D].

  The resulting weighted-value increase is $4.078767, or **$4.08**. [Micron Technology, *FY2026 Form 10-K*, Note 5 p. 76, Note 8 p. 77 and Note 15 p. 86, SEC filing](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

- **R2:** Treasury’s November 24, 2026 row reports a 4.91% nominal ten-year par yield, while Damodaran reports a 4.41% November 1 trailing-12-month adjusted-payout premium. Thus `r = 0.0491 + 0.0441 = 0.0932` [D]. The weighted effect after R1 is $1.197865, or **$1.20**. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/24/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, *Damodaran Online*, “Equity Risk Premiums” banner](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

- **R3:** The original owner-capital roll gaps reproduce at $1,026, $1,086, $1,226 and $981 in A–D’s first periods; later-period gaps equal negative other reinvestment. The corrected analytical presentation therefore remains necessary. It has no valuation effect because neither the owner-capital plug nor displayed PP&E determines owner cash flow. Micron’s accounting policy confirms that capital incentives reduce PP&E when earned and that incentive cash is classified in investing activities. [Micron Technology, *FY2026 Form 10-K*, Government Incentives accounting policy pp. 70–71 and Note 15 p. 86](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

- **R4:** Micron’s release supplies FQ1 FY2027 guidance—$61.5 billion revenue, approximately 85.95% GAAP gross margin and $2.31 billion operating expenses—but no subsequent-quarter revenue guidance. Relabeling period 1 as an outcome-specific twelve-month forecast remains the supportable correction and has no numerical effect. [Micron Technology, *FY2026 earnings release*, Business Outlook p. 3, SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm).

The prior Refute change log contains all eight required A–D rows for R1 and R2, with reproduced before-and-after values. Compare adopted no discrepancy, so it introduced no additional value or probability change.

### Integrity checks

- Probabilities total exactly 1.00, within the required `1e-9`.
- Probabilities comply with the permitted increments: A–C use 0.05 steps; D and E are below 0.10 and use 0.01 steps.
- Every outcome has an ID, name, probability and nonnegative value.
- Using the values exactly as printed:

  `0.25 × 1,468.82 + 0.40 × 857.90 + 0.25 × 276.82 + 0.08 × 369.87 + 0.02 × 0.00 = 809.1596`, which rounds to **$809.16** [D].

- The probability-weighted value using unrounded outcome calculations is $809.156883 [D].
- The final JSON parses, contains exactly `name`, `probability` and `fair_value` in each object, and matches the outcome table.

## Corrections

None. No outcome probability, value, schedule or sensitivity requires correction, so no review-stage findings, change-log rows or sensitivity rows are added.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Architectural memory | 0.25 | $1,468.82 |
| B | Contracted oligopoly | 0.40 | $857.90 |
| C | Commodity reset | 0.25 | $276.82 |
| D | Execution displacement | 0.08 | $369.87 |
| E | Restructuring | 0.02 | $0.00 |

**Weighted fair value: $809.16 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Architectural memory", "probability": 0.25, "fair_value": 1468.82},
  {"name": "Contracted oligopoly", "probability": 0.40, "fair_value": 857.90},
  {"name": "Commodity reset", "probability": 0.25, "fair_value": 276.82},
  {"name": "Execution displacement", "probability": 0.08, "fair_value": 369.87},
  {"name": "Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```