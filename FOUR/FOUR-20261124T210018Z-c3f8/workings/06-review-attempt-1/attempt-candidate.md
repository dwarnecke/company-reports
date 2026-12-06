# Review — Shift4 Payments, Inc. (NYSE: FOUR)

## Conclusion

The corrected model passes the final review. No error required fixing, so there are no V findings, new change-log entries or restated sensitivities. Compare adopted no findings; the only applied changes were Refute findings R1–R3.

The final probability-weighted fair value remains **$52.29 per share**.

The independent review is reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261124T210018Z-c3f8/workings/06-review-final.ps1). It uses decimal arithmetic, repeated discount-factor division and imports no prior calculation script.

## Applied-finding verification

- **R1:** The reopened 2025 Form 10-K confirms that the $633 million convertible bears a **0.50% cash coupon**, matures August 1, 2027 and has a **0.90% effective rate**. The model already used 0.90%, so correcting the copied coupon produces no value change. ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Debt Note pp. 104–105, retrieved November 24, 2026.)

- **R2:** The reopened Q3 filing still reports the full $633 million as outstanding at September 30, 2026 and says the new term-loan proceeds may be used for repayment—it does not report repayment. The issuer’s release index through November 24 lists Paramount’s closing as the latest release and no convertible repayment. The timing correction remains supported. ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Debt Note 5 pp. 12–13; [Shift4 press-release index](https://investors.shift4.com/news-events/press-releases), entries through November 24, 2026; retrieved November 24, 2026.)

- **R3:** The Q3 filing confirms $15 million of existing cash-settled contingent liabilities and Paramount consideration of up to $174 million. The $87 million Paramount midpoint remains a disclosed judgment rather than a reported liability. ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), contingent-liability disclosure p. 35 and Paramount disclosure p. 24, retrieved November 24, 2026.)

## Independent recomputation

The cash and financing bridge reproduces:

- Continuing debt: `1,990 + 1,650 + 1,266 = $4,906 million`.
- Total opening principal after R2: `$4,906 + $633 = $5,539 million`.
- Convertible stub interest: `$633 × 0.90% × 250/365 = $3.902055 million`.
- Excess assets before R2: negative $263 million.
- Excess assets after R2: positive $370 million.
- The $633 million period-1 repayment returns ending debt to the same path as the original model.

The independent outcome values are:

| Outcome | Before applied correction | Independently recomputed corrected value | Earlier corrected value |
|---|---:|---:|---:|
| O1 | $99.340776 | $99.906630 | $99.91 |
| O2 | $40.484853 | $41.049925 | $41.05 |
| O3 | $3.951443 | $4.509082 | $4.51 |
| O4 | $0.00; unfloored −$5,850.15m | $0.00; unfloored −$5,952.15m | $0.00; unfloored −$5,952.15m |

For the going-concern outcomes:

- O1: `$2,865.518712 explicit PV + $5,793.542671 terminal PV + $370 excess assets = $99.906630/share`.
- O2: `$1,085.379627 + $2,254.507207 + $370 = $41.049925/share`.
- O3: `−$461.196633 + $498.704895 + $370 = $4.509082/share`.

Period-11 net investment independently equals `(g/R) × NOPAT` in every outcome:

- O1: `$209.217581 = 3% / 17% × $1,185.566294`.
- O2: `$198.670597 = 3% / 9.32% × $617.203322`.
- O3: `$91.312804 = 3% / 9.32% × $283.678444`.

All 30 operating balance sheets balance to less than $0.000001. R2’s weighted effect independently reproduces **+$0.5356 per share**, rounded to +$0.54. R3 changes O4’s unfloored recovery but not its zero common-equity value.

## Final checks

- Probabilities total exactly `1.0000000000` and each is in 0.05 steps.
- Every outcome has an ID, name, probability and value.
- Every outcome changed by Refute appears in Refute’s change log.
- The printed table gives `0.35×99.91 + 0.40×41.05 + 0.20×4.51 + 0.05×0.00 = 52.2905`, which rounds to **$52.29**.
- The unrounded model gives $52.2891, also rounding to $52.29.
- The final JSON parses, contains exactly `name`, `probability` and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 0.35 | $99.91 |
| O2 | Processor Equilibrium | 0.40 | $41.05 |
| O3 | Roll-up Retrenchment | 0.20 | $4.51 |
| O4 | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value: $52.29 per share**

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
  {"name":"Platform Flywheel","probability":0.35,"fair_value":99.91},
  {"name":"Processor Equilibrium","probability":0.40,"fair_value":41.05},
  {"name":"Roll-up Retrenchment","probability":0.20,"fair_value":4.51},
  {"name":"Financial Restructuring","probability":0.05,"fair_value":0.00}
]
```