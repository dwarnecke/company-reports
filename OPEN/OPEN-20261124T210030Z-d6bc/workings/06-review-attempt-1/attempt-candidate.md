# OPEN review

**Conclusion:** The corrected model passes the final review. No error requires fixing, so there are no V findings, change-log additions, changed schedules or restated sensitivities. Probability-weighted fair value remains **$1.13 per share**.

All sources were reopened and calculations rerun on November 24, 2026. The independent recomputation is in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261124T210030Z-d6bc/workings/06-review-recompute.ps1).

## Independent recomputation

The touched baseline independently reproduces:

- Operating NWC: **$271 million**.
- Financing debt: **$714 million**.
- Debt share `L`: **0.546707504**.
- Constant diluted shares: **1,168.965919 million**.
- Excess assets: **$537.364 million**.
- Discount rate: **9.32%**.
- Two-period 10% discount-factor check: **0.826446**.

Using the original drivers, November-to-November timing, repeated-multiplication discount factors and a separately written valuation engine:

- O1 recomputes to **$4.482547**, exactly matching refute. PV forecast cash flow is $778.578 million, PV terminal value is $3,924.003 million, and terminal value is $9,565.894 million.
- O2 recomputes to **$0.000000**, with **$(0.438492)** unfloored, exactly matching refute. PV forecast cash flow is $(1,227.210) million and PV terminal value is $177.264 million.
- O3 recomputes to **$0.056695**, exactly matching refute. PV forecast cash flow is $(843.661) million and PV terminal value is $372.571 million.
- O4 recomputes to **$0.000000**, with **$(0.175057)** unfloored. Liquidation assets of $3,071.764 million remain below $3,276.400 million of claims.

P11 net investment also reproduces `(g/R) × NOPAT`: $186.733 million for O1, $37.255 million for O2 and $45.510 million for O3. All annual operating balance sheets balance.

Because none of these schedules changed, they are not reprinted.

## Applied findings checked

R1 is supported by the filing: total interest payable is $6 million, of which $4 million belongs to financing VIEs. The resulting $271 million operating NWC and $2 million non-VIE financing payable reproduce R1’s weighted effect of **−$0.000606 per share**. Source: SEC, [Opendoor Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), balance sheet and footnote 2, page 3; VIE table, pages 47–48.

R2 is supported by Note 5: the convertibles have $712 million principal, $14 million unamortized discount and $698 million carrying value. The 2030-A notes carry a 7% cash coupon and the 2030-B notes a zero coupon; the filing separately reports contractual interest and discount amortization. Using principal and cash interest reproduces R2’s weighted effect of **+$0.002327 per share**. Source: same Form 10-Q, Note 5, pages 19–21.

R3 reproduces as stated. Crediting 25% tax on O2’s negative terminal pretax income changes its pre-R4 held-ratios unfloored value from $(0.800680) to the erroneous $(0.764302). The corrected final held-ratios sensitivity is $(0.922231). The no-loss-benefit treatment is supported by Opendoor’s full valuation allowance. Source: SEC, [Opendoor 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm), income-tax note, pages 108–109.

R4 is supported by the filing’s settlement terms. The gross denominator assumed full conversion shares even though the forecast refinances the same $712 million principal as debt. Removing 39.500510 million 2030-A shares and 137.960290 million 2030-B shares reproduces the corrected denominator and R4’s **+$0.149196** weighted effect. The filing says the 2030-B notes may settle in cash, shares or both and that the displayed dilution assumes full share settlement; capped calls cover approximately 138 million shares. Source: Q3 2026 Form 10-Q, Notes 5 and 13, pages 20–21 and 26–27.

The sequential bridge independently reproduces:

`$0.981059 − $0.000606 + $0.002327 + $0.149196 = $1.131976`.

Compare applied no findings, so it introduced no outcomes, probability changes or values requiring another correction.

## Final checks

- Probabilities total **1.000000000** and remain in permitted 0.05 steps.
- All four outcomes have an ID, name, probability and value.
- Every refute-stage changed outcome appears in its change log with before and after values.
- Using the cent-rounded outcome values, `0.25 × $4.48 + 0.45 × $0.00 + 0.20 × $0.06 + 0.10 × $0.00 = $1.132`, which rounds to **$1.13**.
- The exact weighted value, $1.131976, also rounds to **$1.13**.
- The final JSON parses as a bare four-object array, contains exactly `name`, `probability` and `fair_value`, and matches the final table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scaled platform | 0.25 | $4.48 |
| O2 | Cyclical merchant | 0.45 | $0.00 |
| O3 | Asset-light pivot | 0.20 | $0.06 |
| O4 | Capital restructuring | 0.10 | $0.00 |

**Weighted fair value: $1.13 per share**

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
  {"name": "Scaled platform", "probability": 0.25, "fair_value": 4.48},
  {"name": "Cyclical merchant", "probability": 0.45, "fair_value": 0.00},
  {"name": "Asset-light pivot", "probability": 0.20, "fair_value": 0.06},
  {"name": "Capital restructuring", "probability": 0.10, "fair_value": 0.00}
]
```