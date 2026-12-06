# UBER review

No errors require correction. All five refute-adjusted outcomes independently reproduce within half a cent; Compare made no outcome changes.

The applied findings were revalidated against their original sources:

- **R1:** Delivery Hero’s debt maturities on page 33 total `€6m + €750m + €500m + €1,000m + €1,616m + €1,226m = €5.098bn`. At the research-stage exchange rate, this is **$5,595.055 million**. Uber’s financing agreement explicitly permits refinancing Delivery Hero debt. Sources: Delivery Hero, [November 2026 Company Presentation, p. 33](https://ir.deliveryhero.com/media/document/c3b3cce7-9a8c-467b-8e57-1f4c35108e92/assets/26-11-09_Company_Presentation.pdf?disposition=inline); Uber, [July 16, 2026 Form 8-K, Item 1.01, Bridge Credit Agreement](https://www.sec.gov/Archives/edgar/data/1543151/000155278126000382/e26302_uber-8k.htm), line 116. Retrieved November 26, 2026.
- **R2:** Uber reported $98 million attributable to NCI on $3,267 million of nine-month consolidated net income. `98 / 3,267 = 2.999694%`, supporting the applied 3.00%. Source: Uber, [Q3 2026 Form 10-Q, Consolidated Statements of Operations](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000041/uber-20260930.htm), lines 247–252. Retrieved November 26, 2026.

The independent recomputation in `06-review-final.ps1` confirmed:

- Acquired debt produces no period-1 interest and begins accruing interest in period 2: **$251.7775 million** in O1–O4 and **$265.7651 million** in O5.
- Every operating balance sheet balances exactly.
- Period-11 reinvestment remains `(g/R) × NOPAT`.
- Recomputed terminal values are $468,118.5 million, $306,947.6 million, $120,327.7 million, $70,653.0 million and $127,957.1 million for O1–O5.
- R1’s weighted effect reproduces at **−$1.2718 per share**; R2’s incremental effect reproduces at **−$1.0380**.
- Probabilities sum exactly to **1.00** and comply with the weigh-stage increments.
- Each refute change appears in its prior change log; Compare adopted no changes.
- The raw weighted value from the printed outcome values is **$99.5050**. PowerShell decimal midpoint-to-even rounding gives **$99.50**, matching the exact-schedule value of $99.5044 rounded to cents.
- The final JSON parses and contains exactly `name`, `probability` and `fair_value` for each outcome.

No schedules are reprinted because none changed.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Orchestrator | 0.30 | $151.85 |
| O2 | Hybrid Marketplace | 0.35 | $109.74 |
| O3 | Regulated Network | 0.15 | $51.38 |
| O4 | Autonomy Bypass | 0.15 | $36.47 |
| O5 | Acquisition Repair | 0.05 | $47.27 |

**Weighted fair value: $99.50 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Platform Orchestrator","probability":0.30,"fair_value":151.85},
  {"name":"Hybrid Marketplace","probability":0.35,"fair_value":109.74},
  {"name":"Regulated Network","probability":0.15,"fair_value":51.38},
  {"name":"Autonomy Bypass","probability":0.15,"fair_value":36.47},
  {"name":"Acquisition Repair","probability":0.05,"fair_value":47.27}
]
```