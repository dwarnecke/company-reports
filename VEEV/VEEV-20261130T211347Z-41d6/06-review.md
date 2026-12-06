# 06 Review — Veeva Systems Inc. (NYSE VEEV)

The **November 30, 2026 fair value is $165.54 per Class A share**. The independent rebuild reproduced all five revised going-concern values. Liquidity Failure retains zero common recovery. No Review fixes were required.

## Recalculation and source checks

The [decimal PowerShell rebuild](<C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261130T211347Z-41d6/workings/06-review-recompute.ps1>) used the stated revenue, cost, tax and reinvestment drivers to recalculate each affected outcome. It rebuilt the December–January stub, applied ten annual period-end discount factors and recalculated terminal reinvestment as `g / R × period-11 NOPAT`. The discount rate is exactly **9.34%**, from the November 30 Treasury yield of **4.93%** and the November 1 adjusted-payout premium of **4.41%**. All source links below were reopened November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, Equity Risk Premiums, November 1 trailing twelve months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

- **R1, revenue mix.** Veeva’s published FY2027 subscription guidance of $1,405 million for Commercial and $1,675 million for Development and Quality yields $604.500 million of services at the revenue midpoint. Using reported first-half product sales and the October-quarter assumptions gives $801.061 million of January-quarter subscriptions and $137.528 million of services. The weighted effect reproduces at **+$0.479872 per share**. [Veeva, Q2 FY2027 Prepared Remarks, FY2027 outlook, pp. 5–6](https://s206.q4cdn.com/200001835/files/doc_financials/2027/q2/Veeva-Q2-27-Earnings-Prepared-Remarks.pdf) · [Veeva, Q2 FY2027 Form 10-Q, Note 14, revenue by product](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm)
- **R2, excess assets.** The $1,600 million non-GAAP operating cash flow outlook less $1,366.649 million reported in the first half leaves $233.351 million. Applying the prior-year seasonal weights and the run’s revenue scaling assigns $178.023 million through November. This is a modeled cash estimate. It gives $6,799.705 million of excess assets and a weighted effect of **−$0.506150 per share**. [Veeva, Q2 FY2027 Prepared Remarks, cash flow outlook, p. 6](https://s206.q4cdn.com/200001835/files/doc_financials/2027/q2/Veeva-Q2-27-Earnings-Prepared-Remarks.pdf) · [Veeva, Q2 FY2027 Form 10-Q, Item 2 operating cash flow reconciliation](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm) · [Veeva, Q3 FY2026 Form 10-Q, Item 2 operating cash flow reconciliation](https://www.sec.gov/Archives/edgar/data/1393052/000139305225000078/veev-20251031.htm) · [Veeva, FY2026 Form 10-K, Item 7 operating cash flow reconciliation](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm)
- **R3 and C7, operating evidence.** Veeva’s Form 8-K confirms Dan Rizzo’s October 2 appointment. Yonalink confirms that its team and clinical data connectivity technology joined Veeva Site Solutions, supporting the capability added to Suite Expansion. Neither disclosure supplies a quantified change to cash flows or probabilities. Each recorded effect is **$0.00 per share**. [Veeva, August 20 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1393052/000121390026092096/ea0302765-8k_veeva.htm) · [Henry Fund, Veeva Systems, acquisition discussion](https://henryfund.tippie.uiowa.edu/sites/henryfund.tippie.uiowa.edu/files/2026-04/VEEV-S26.pdf) · [Yonalink, company notice and clinical data streaming description](https://www.yonalink.com/)

All 11 prior change-log rows reconcile to the recomputed before and after values. The six probabilities use Weigh’s increments and sum to **1.00 exactly**. The weighted sum is **$165.539658** before rounding and **$165.540000** using the printed per-share values. The final JSON parsed as a six-object array with exactly the requested fields and values.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Suite Expansion | 0.45 | $183.66 |
| B | Labor Automation | 0.15 | $185.65 |
| C | Commercial Fragmentation | 0.25 | $152.23 |
| D | Workflow Displacement | 0.09 | $89.65 |
| E | Horizontal CRM | 0.05 | $178.39 |
| F | Liquidity Failure | 0.01 | $0.00 |

**Weighted fair value per share** · **$165.54**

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
  {"name": "Suite Expansion", "probability": 0.45, "fair_value": 183.66},
  {"name": "Labor Automation", "probability": 0.15, "fair_value": 185.65},
  {"name": "Commercial Fragmentation", "probability": 0.25, "fair_value": 152.23},
  {"name": "Workflow Displacement", "probability": 0.09, "fair_value": 89.65},
  {"name": "Horizontal CRM", "probability": 0.05, "fair_value": 178.39},
  {"name": "Liquidity Failure", "probability": 0.01, "fair_value": 0.00}
]
```