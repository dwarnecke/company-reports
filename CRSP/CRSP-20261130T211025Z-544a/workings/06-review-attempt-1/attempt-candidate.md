# 06 Review — CRISPR Therapeutics AG

**The final fair value remains $5.03 per Nasdaq common share as of November 30, 2026.** The independent recalculation reproduced every outcome value from Refute and Compare within $0.000000001 per share. No valuation corrections were required.

I rebuilt the November 30 opening bridge, period-one timing, annual owner cash flows and terminal values from the recorded drivers. Opening excess assets reproduced at **$2,115.0842 million**, and the discount rate reproduced at **9.34%**, the sum of the November 30 Treasury yield of **4.93%** and Damodaran’s November 1 adjusted-payout equity risk premium of **4.41%**. Distressed recovery reproduced at **−$2.617418 per share** before the equity floor. [06-review-reconcile.ps1](C:/Users/Dylan/projects/company-reports/CRSP/CRSP-20261130T211025Z-544a/workings/06-review-reconcile.ps1), [U.S. Treasury, November 30 daily par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, November 1 implied equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

I reopened the sources for each applied finding on November 30, 2026.

- **R1 added $0.007257 per weighted share.** The FY2025 filing supports separate first expiries of 2040 for the **$27.0 million** orphan credit pool and 2041 for the **$31.1 million** research credit pool. [CRISPR FY2025 Form 10-K, Note 14, credit carryforwards](https://www.sec.gov/Archives/edgar/data/1674416/000119312526048957/crsp-20251231.htm)
- **R2 had zero value effect.** The filed Swiss loss balances support the successive increases used as vintage proxies. The tax authority confirms that the ten-year extension takes effect in 2028 and applies to losses incurred from 2020. [CRISPR FY2022 Form 10-K, Income Taxes](https://www.sec.gov/Archives/edgar/data/1674416/000095017023003441/crsp-20221231.htm), [FY2023 Form 10-K, Income Taxes](https://www.sec.gov/Archives/edgar/data/1674416/000095017024017571/crsp-20231231.htm), [FY2024 Form 10-K, Income Taxes](https://www.sec.gov/Archives/edgar/data/1674416/000095017025017899/crsp-20241231.htm), [FY2025 Form 10-K, Note 14](https://www.sec.gov/Archives/edgar/data/1674416/000119312526048957/crsp-20251231.htm), [Swiss Federal Council, September 18 loss carryforward extension](https://www.admin.ch/fr/newnsb/Vwg1A2PbeNqt)
- **R3 reduced weighted value by $0.039359 per share.** Swiss guidance confirms the **15%** minimum tax and the **€750 million** consolidated-revenue test in two of the preceding four fiscal years. At the ECB’s November 30 rate of **$1.0894 per euro**, B first enters modeled scope in **P17, 2043**. The exact top-up remains a modeled estimate. [Swiss Federal Tax Administration, Top-up Tax and scope guidance](https://www.estv.admin.ch/en/top-up-tax), [Swiss Federal Tax Administration, GloBE Information Return, eligibility](https://www.estv.admin.ch/de/globe-information-return-gir-de), [ECB, November 30 reference rates, USD row](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html)
- **C7 had zero value effect.** Seawolf confirms CRISPR’s Series A participation. The announcement gives no stake size or financial terms attributable to CRISPR, so the investment remains a contingent prospect in A–D. [Seawolf, November 16, 2026 announcement, financing and Sanofi agreement](https://www.businesswire.com/news/home/20261116723769/en/Seawolf-Therapeutics-Debuts-With-%24100-Million-to-Advance-DNA-Based-Therapeutics)

The prior change logs reconcile to the recomputed before-and-after values. All five probabilities match Weigh, use 0.05 increments and sum to **1.00 exactly**. The printed rows give **$5.0295** per share, while the full-precision values give **$5.0294722733**. Both round to **$5.03**. The JSON parsed successfully and matched all five table rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | CASGEVY Franchise | 0.40 | $6.91 |
| B | Two Franchises | 0.20 | $7.94 |
| C | Pipeline Replacement | 0.10 | $4.25 |
| D | Commercial Displacement | 0.25 | $1.01 |
| E | Distressed Recapitalization | 0.05 | $0.00 |

**Weighted fair value** — **$5.03 per share**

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
  {"name": "CASGEVY Franchise", "probability": 0.40, "fair_value": 6.91},
  {"name": "Two Franchises", "probability": 0.20, "fair_value": 7.94},
  {"name": "Pipeline Replacement", "probability": 0.10, "fair_value": 4.25},
  {"name": "Commercial Displacement", "probability": 0.25, "fair_value": 1.01},
  {"name": "Distressed Recapitalization", "probability": 0.05, "fair_value": 0.00}
]
```