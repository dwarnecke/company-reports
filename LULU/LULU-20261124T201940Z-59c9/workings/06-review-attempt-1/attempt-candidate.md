# LULU review — valuation date November 24, 2026

No errors require fixing. The final probability-weighted fair value remains **$100.29 per share**.

The independent calculation is in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261124T201940Z-59c9/workings/06-review-recompute.ps1:1). It reconstructs the changed outcomes from their revenue drivers and operating ratios without importing the earlier valuation functions, uses `[decimal]` arithmetic and repeated discounting, and passes `100 / 1.10 / 1.10 = 82.644628099174`.

## Scope

Refute changed W1–W3 through finding R1’s discount-rate correction. R2 changed W3’s rate sensitivities but not its base value; R3 changed the normalized historical baseline but not any forecast. Compare adopted no findings and changed no outcome. W4 was unchanged, but its recovery was rechecked for final-table integrity.

No schedules are reprinted because no outcome schedule changed in review.

## Applied-finding audit

### R1 — discount rate

Treasury’s November 24 row reports **4.91% sourced** in the 10-year column, and Damodaran reports a **4.41% sourced** November 1 implied U.S. ERP on the trailing-12-month adjusted-payout basis. Thus:

`r = 0.0491 + 0.0441 = 0.0932`, or **9.32% derived**.

Sources: [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 24 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), retrieved November 24, 2026; [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 estimate](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text), retrieved November 24, 2026.

Independent reproduction:

- W1: **$149.019810 → $149.238638**, effect **+$0.218827**.
- W2: **$108.384311 → $108.536912**, effect **+$0.152601**.
- W3: **$48.356842 → $48.401346**, effect **+$0.044505**.
- Weighted value: **$100.148878 → $100.286693**, effect **+$0.137815**, which supports refute’s reported **+$0.14 per share**.

The recomputed explicit cash-flow PVs, period-11 investment, terminal values, terminal PVs, equity values, and per-share values reproduce refute to within $0.000001 per share.

### R2 — W3 sensitivity return

The original model set W3’s `R` once to the base discount rate and then changed only `r` in its sensitivity calls. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261124T201940Z-59c9/workings/03-model-dcf.ps1:170) confirms the copied input and subsequent rate changes.

Recomputing W3 with `R` equal to each sensitivity rate reproduces:

- `r−100 bp`: **$53.383702**
- `r+100 bp`: **$44.371328**
- No borrowing: **$48.401346**
- Pre-fade ratios held: **$48.171140**

R2 therefore remains supported and has no base-value effect. W1 and W2 sensitivities also reproduce refute within $0.000001.

### R3 — normalized baseline

The filing states **$24.8 million sourced** of proxy-contest costs in the first two quarters of FY2026, including $13.4 million in Q2. [SEC, LULU Q2 FY2026 Form 10-Q, MD&A pp. 23 and 27](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), filed September 3 and retrieved November 24, 2026.

Applying the normalization consistently reproduces:

- Normalized TTM operating income: **$1,889.375 derived/judgment**
- Normalized TTM net income: **$1,352.435 derived/judgment**
- Normalized owner cash flow: **$1,401.485 derived/judgment**

The add-back remains a normalization judgment, but R3 correctly fixed an inconsistency in applying that judgment. These figures do not enter the forecast DCF.

## Final integrity checks

- Probabilities total exactly **1.0000000000** and are all in 0.05 increments.
- Every outcome has a unique ID, name, probability, and value.
- All outcomes changed by R1—W1, W2, and W3—appear in refute’s change log.
- W4 recovered assets of $3,026.112 less $3,144.091 of claims produce **$(1.065451) per share unfloored**, correctly floored at zero.
- Period 1 contains 365 days; its fiscal bridge weights remain `0.245041571 + 0.758561981 = 1.003603553`, reflecting the one-day difference from a 364-day fiscal year.
- Owner-cash-flow identities hold within $0.000000000001.
- Using the displayed outcome values gives  
  `0.30×149.24 + 0.40×108.54 + 0.25×48.40 + 0.05×0 = $100.288`, which rounds to **$100.29**.
- Using unrounded outcome values gives **$100.286693**, also rounding to **$100.29**.
- The final JSON parses as a bare four-object array, has exactly `name`, `probability`, and `fair_value` in every object, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Product renewal | 0.30 | $149.24 |
| W2 | Regional franchise | 0.40 | $108.54 |
| W3 | Brand commoditization | 0.25 | $48.40 |
| W4 | Formal retrenchment | 0.05 | $0.00 |

**Weighted fair value: $100.29 per share.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Product renewal", "probability": 0.30, "fair_value": 149.24},
  {"name": "Regional franchise", "probability": 0.40, "fair_value": 108.54},
  {"name": "Brand commoditization", "probability": 0.25, "fair_value": 48.40},
  {"name": "Formal retrenchment", "probability": 0.05, "fair_value": 0.00}
]
```