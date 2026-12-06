# 06 Review · Cadence Design Systems

**The reviewed fair value is $127.13 per CDNS common share as of November 30, 2026.** I independently rebuilt the four going-concern outcomes changed in Refute. All 40 annual owner cash flows, the terminal schedules, and the per-share values reproduced to the published precision. Every annual operating balance sheet balanced within $0.000000001 million. The restructuring case reproduced at −$4.353273 per share before the zero floor. Compare made no valuation changes. **No further fixes were needed.** [Review calculations and validation](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261130T211345Z-aea9/workings/06-review-recompute.ps1)

The rebuild used the filed trailing revenue of $6,132.096 million and the guided $570 million December revenue stub. It reproduced the 275.909 million diluted share proxy, $1,291.873650 million of estimated excess assets and 32.607969% opening debt share. The exact discount rate remains **9.34%**, from the November 30 Treasury par yield of 4.93% and the November 1 adjusted-payout equity risk premium of 4.41%. I verified that terminal reinvestment uses \((g/R)\times NOPAT\) and discounted each annual cash flow from its November 30 period end. Sources were reopened November 30, 2026. [Cadence, FY2025 Form 10-K, consolidated financial statements](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm) · [Cadence, Q3 2026 Form 10-Q, cover, consolidated financial statements and Note 5](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Cadence, October CFO Commentary, Q4 and FY2026 outlooks](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm) · [U.S. Treasury, November 30 daily par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, NYU Stern, November 1 adjusted-payout premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

The sources and sequential weighted effects of all five applied Refute findings checked out.

- **R1 and R2.** The note and revolver maturities support splitting interest at the contractual dates. The filed undrawn fee range of 0.050%–0.125% supports the modeled midpoint of 0.0875%. Their reproduced effects are **−$0.017330** and **−$0.005878** per share. [Cadence, Q3 2026 Form 10-Q, Note 5, Credit Facility and Senior Notes](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)
- **R3.** The filings support acquisition-related deferred tax runoff, with the **$299.503 million** pool and its allocation remaining estimates. The rebuild reproduces **$8.742 million** of elapsed runoff and the **−$0.682013** per-share effect. [Cadence, Q3 2026 Form 10-Q, Notes 2, 6 and 14](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Cadence, Q2 2026 Form 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/813672/000081367226000092/cdns-20260630.htm)
- **R4 and R5.** The aligned prior November-ended revenue base is **$6,312.020 million**. The display correction has **$0.000000** valuation effect. Filed nine-month results and the CFO outlook imply **$490.238 million** of Q4 pretax income and a **28.92%** December tax rate, reproducing the **−$0.017498** per-share effect. [Cadence, FY2025 Form 10-K, consolidated income statements](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm) · [Cadence, Q3 2026 Form 10-Q, consolidated income statements](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) · [Cadence, October CFO Commentary, Q4 and FY2026 outlooks](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm)

All 16 Refute change-log rows reproduce, including the before and after values and the signed effects calculated before rounding. The five probabilities match Weigh, follow its increments and sum to exactly **1.00**. The printed rows yield **$127.1287**, and the unrounded rebuild yields **$127.131581519**. Both round to **$127.13**. The JSON parses as a bare five-object array and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Qualified Workflows | 0.55 | $131.84 |
| B | Integrated Systems | 0.20 | $185.29 |
| C | Workflow Displacement | 0.15 | $53.62 |
| D | China Access Loss | 0.09 | $105.73 |
| E | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value** $127.13 per share.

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
  {"name": "Qualified Workflows", "probability": 0.55, "fair_value": 131.84},
  {"name": "Integrated Systems", "probability": 0.20, "fair_value": 185.29},
  {"name": "Workflow Displacement", "probability": 0.15, "fair_value": 53.62},
  {"name": "China Access Loss", "probability": 0.09, "fair_value": 105.73},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```