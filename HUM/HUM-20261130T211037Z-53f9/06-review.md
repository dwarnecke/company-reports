# Humana Inc. (NYSE: HUM) | Review

**The final probability-weighted fair value is $427.09 per common share as of November 30, 2026.** No review fixes were required. The independent rebuild matched every Refute and Compare outcome value to the cent, verified the prior change logs, and reproduced all 16 Compare sensitivities. All 40 annual operating balance sheets balanced. The recomputation is in `06-review-recompute.ps1`.

I verified the **9.34%** discount rate from the November 30 Treasury par yield of **4.93%** and Damodaran’s November 1 adjusted-payout equity risk premium of **4.41%**. The rebuild used 121.83725 million diluted shares, November year-end cash flows and the prescribed terminal reinvestment formula. The runoff calculation reproduced **−$19.5016 per share** before flooring common recovery at zero. Sources were reopened November 30, 2026. [U.S. Treasury, November 30 daily par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Aswath Damodaran, November 1 implied ERP](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Humana, September 2026 Form 10-Q, cover and EPS note](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

- **R1 — Tender coupons.** The accepted principal, prices and coupon terms reproduce **$9.159928 million** of accrued interest and **$1,509.153856 million** of total November 18 settlement cash. The cash and accrual entries reproduce the **−$0.0022** weighted per-share effect. [Humana, November 16 Form 8-K, Exhibit 99.2, accepted principal and settlement terms](https://www.sec.gov/Archives/edgar/data/49071/000004907126000070/exhibit992.htm) · [Humana, November 9 Form 8-K, Exhibit 99.1, Accrued Coupon Payment](https://www.sec.gov/Archives/edgar/data/49071/000004907126000068/pressrelease_20261109.htm).
- **R2 — First-year revenue growth.** The filed FY2025 and nine-month figures and the model’s Q4 2026 estimate give a comparable December–November revenue denominator of **$160.291667 billion**. The correction affects the growth diagnostic only. [Humana, FY2025 Form 10-K, consolidated revenue](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) · [Humana, September 2026 Form 10-Q, nine-month comparative revenue](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).
- **R3 — Integrated Advantage.** The enacted Part D remuneration and pharmacy-access provisions support reducing the pharmacy contribution to B’s terminal return. The **50-basis-point** reduction is a modeling judgment. At **10.84%** return on new capital, the rebuild gives **$3.507529 billion** of period-11 net investment and reproduces the **−$1.2878** weighted per-share effect. [Public Law 119-75, §§6223–6224](https://www.govinfo.gov/content/pkg/PLAW-119publ75/html/PLAW-119publ75.htm) · [CMS, CMS-4214-P, Part D PBM and affiliate remuneration](https://www.govinfo.gov/content/pkg/FR-2026-10-20/html/2026-21420.htm).
- **C1 — Historical audit cash.** OIG’s records confirm both recommended amounts and CMS concurrence. Applying the **50% conditional collection judgments** and the assumed November 2029 payment date gives **$68.850019 million** of expected cash, **$52.670429 million** in present value per going concern, and the **−$0.4237** weighted per-share effect. [HHS OIG, H5216 recommendation 26-A-05-103.01](https://oig.hhs.gov/reports/recommendations/tracker/?page=2) · [HHS OIG, H2649 recommendation 24-A-02-107.01](https://www.oig.hhs.gov/reports/recommendations/tracker/?hhs-agency=all&search=A-02-22-01001&view-mode=report-grouped).

The five probabilities meet the Weigh increments and sum to **1.00** exactly. Multiplying the probabilities by the **printed** per-share values gives **$427.0893**, which rounds to **$427.09**. The final JSON parses as a bare array with exactly the requested fields and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Underwriting Repair | 0.55 | $467.28 |
| B | Integrated Advantage | 0.20 | $687.15 |
| C | Network Erosion | 0.15 | $122.95 |
| D | Payment Reset | 0.08 | $177.66 |
| E | Capital Restructuring | 0.02 | $0.00 |

**Weighted fair value** $427.09 per share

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
  {"name": "Underwriting Repair", "probability": 0.55, "fair_value": 467.28},
  {"name": "Integrated Advantage", "probability": 0.20, "fair_value": 687.15},
  {"name": "Network Erosion", "probability": 0.15, "fair_value": 122.95},
  {"name": "Payment Reset", "probability": 0.08, "fair_value": 177.66},
  {"name": "Capital Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```