## Review conclusion

No errors required correction. All five outcomes changed by Refute reproduce from their drivers within cent-rounding tolerance; Compare changed no outcomes. The final probability-weighted fair value remains **$427.98 per share**.

Figures are USD billions except per-share amounts. **S** = sourced; **D** = derived; **J** = judgment. The reproducible review is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261124T210026Z-5a15/workings/06-review-final.ps1).

## Applied-finding checks

### R1 — Preferred dividends

The source confirms:

- 287.5 million depositary shares after full exercise, with 20 depositary shares representing one preferred share: 14.375 million preferred shares (S/D).
- First dividend of $19.1389 per preferred share and subsequent quarterly dividends of $16.25 (S).
- Dividend dates produce one initial plus three regular dividends in period 1, four in period 2 and three in period 3 (D).

This gives $2.611059 billion of total preferred dividends and a $2.210944 billion present value at 9.32%, or **-$0.836845 per common share** (D). Its probability-weighted effect across the 99% going-concern probability is **-$0.828476 per share** (D).

Source: Meta Platforms, Inc., *6.50% Series B Mandatory Convertible Preferred Stock prospectus supplement*, cover lines 27–28; Summary lines 278–279; “Dividends,” lines 894–896, [SEC filing](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm), retrieved 2026-11-24. Full exercise is confirmed in Meta Platforms, Inc., *Euro Notes prospectus supplement*, “Recent Developments,” line 275, [SEC filing](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm), retrieved 2026-11-24.

### R2 — Preferred-offering proceeds

The source reports $49.8335 of proceeds per depositary share before offering expenses and approximately $4 million of expenses. Applying those terms to 287.5 million depositary shares gives:

`287.5m × $49.8335 − $4m = $14.32313125bn` (D)

Replacing the prior $14.369 billion model input reduces value by **$0.017361 per common share**, or **$0.017188 probability-weighted** (D).

Source: Meta Platforms, Inc., same preferred-stock prospectus supplement, cover lines 45–52; “Use of Proceeds,” lines 460–461; “Expenses,” lines 2109–2110, [SEC filing](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm), retrieved 2026-11-24.

The combined R1 and R2 reduction is **$0.854206 per going-concern share value** and **$0.845664 probability-weighted** (D), reproducing Refute’s change.

## Recomputed outcomes

Each ten-period calculation was rerun with repeated-multiplication discount factors. Every annual operating balance sheet balanced, period cash flows summed to their reported present value, and period-11 reinvestment equaled `(g / R) × NOPAT`.

| ID | Refute/Compare value | Review recomputation | PV periods 1–10 | PV terminal | Excess assets | Equity value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $698.03 | $698.032035 | $563.056 | $1,131.560 | $149.585 | $1,844.201 |
| O2 | $342.32 | $342.319258 | $162.958 | $591.865 | $149.585 | $904.407 |
| O3 | $285.12 | $285.124400 | $190.774 | $412.940 | $149.585 | $753.299 |
| O4 | $100.80 | $100.796055 | $2.801 | $113.918 | $149.585 | $266.303 |
| O5 | $346.77 | $346.771491 | $349.665 | $416.921 | $149.585 | $916.170 |
| O6 | $0.00 | $0.000000 | Not applicable | Not applicable | Not applicable | $0.000 |

No schedules are reprinted because none changed.

## Final-control checks

- Probability sum: exactly `1.0000000000`.
- Probability increments comply with the Weigh rules: O1–O4 use 0.05 increments; the two sub-0.10 outcomes use 0.01 increments.
- Every outcome has an ID, name, probability and nonnegative value.
- All five Refute-changed outcomes appear in its R1 and R2 change-log rows. Compare made no changes.
- Weighted value from the printed outcome values: `$427.9813`, rounding to **$427.98**.
- Weighted value from unrounded recomputations: `$427.982335`, also rounding to **$427.98**.
- The final JSON parsed successfully, contained exactly `name`, `probability` and `fair_value`, and matched the table row by row.
- Known arithmetic check: $100 discounted twice at 10% produced $82.644628099174.

## Corrections

None. Consequently, there are no Review findings, change-log entries or revised sensitivity rows.

## Final tables

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Reinforcement | 0.35 | $698.03 |
| O2 | Capacity Glut | 0.30 | $342.32 |
| O3 | Regulated Utility | 0.20 | $285.12 |
| O4 | Platform Displacement | 0.10 | $100.80 |
| O5 | Capital Reset | 0.04 | $346.77 |
| O6 | Funding Failure | 0.01 | $0.00 |

**Weighted fair value: $427.98 per share**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"AI Reinforcement","probability":0.35,"fair_value":698.03},
  {"name":"Capacity Glut","probability":0.30,"fair_value":342.32},
  {"name":"Regulated Utility","probability":0.20,"fair_value":285.12},
  {"name":"Platform Displacement","probability":0.10,"fair_value":100.80},
  {"name":"Capital Reset","probability":0.04,"fair_value":346.77},
  {"name":"Funding Failure","probability":0.01,"fair_value":0.00}
]
```