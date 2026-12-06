# SAP SE | Review | November 30, 2026

**The final probability-weighted fair value is $187.34 per NYSE SAP ADR.** The independent rebuild reproduced all five outcome values to nine decimal places. The printed values give **$187.3431** before rounding, and the unrounded model gives **$187.340880134127**. The probabilities total exactly **1.00**, follow Weigh’s increments, and match the parsed JSON.

I rebuilt A–D from the original operating drivers, with period 1 ending November 30, 2027. The check covered the trailing baseline, annual owner cash flows, operating balance sheets, discount factors and terminal reinvestment. The discount rate reproduces at **9.34%**, from the November 30 Treasury par yield of **4.93%** and Damodaran’s November 1 adjusted-payout premium of **4.41%**. [SAP, FY2025 consolidated income statements](https://www.sap.com/integrated-reports/2025/en/datahub/financial-data.html), [SAP, Q3 2026 Quarterly Statement, pp. 8–11](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf#page=8), [U.S. Treasury, November 30 daily par yield curve, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, November 1 implied ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

- **R1.** SAP’s 37 daily trades from October 1 through November 20 sum to **2,664,645 shares** and **€521,914,279.31**. Substituting that cost reduces opening excess assets by **$7,578.97**, each A–D value by **$0.000006592645 per ADR**, and weighted value by **$0.000006526718**. Refute’s change log covers all four cases, with each before-and-after pair rounding to the same cent. [SAP, 2026 Share Buy-Back Program, tranche-two daily trade table](https://www.sap.com/investors/en/stock/share-buy-back/2026.html)
- **R2.** SAP’s September balance sheet shows **€1,571 million** of current tax liabilities and **€581 million** of noncurrent tax liabilities. The restructuring waterfall includes both, or **$2,344.39 million** combined. Rebuilt year-4 claims of **$26.552 billion** exceed proceeds of **$14.596 billion**, producing an unfloored present value of **−$7.276479869 per ADR** and a common recovery of **$0.00**. [SAP, Q3 2026 Quarterly Statement, p. 10, current and noncurrent tax-liability rows](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf#page=10)
- **C1 and C3.** Annual consensus less filed nine-month results reproduces the implied Q4 revenue and license inputs of **€10,751 million** and **€338 million**. Their use affects only the consensus diagnostic. SAP’s product deck independently confirms the hybrid AI eligibility condition in A, including the minimum **50%** maintenance-fee commitment and technical eligibility. The partner page returned an access error. SAP’s documentation supports the condition, and the model assigns it no separate cash flow or probability. [SAP Investor Relations, Consensus, current-year median rows](https://www.sap.com/investors/en/financial-documents-and-events/consensus.html), [SAP, Q3 2026 Quarterly Statement, pp. 8–9](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf#page=8), [SAP, October 20 RISE product deck, p. 25, hybrid ERP eligibility](https://assets.dm.ux.sap.com/sap-user-groups/pdfs/261020_rise_with_sap_building_the_foundation_for_agentic_ai_at_scale.pdf#page=25)

Sources were rechecked November 30, 2026. The calculation scripts reproduce the applied findings, the case values and the final JSON checks. [06-review-findings.ps1](<C:/Users/Dylan/projects/company-reports/SAP/SAP-20261130T211346Z-b945/workings/06-review-findings.ps1>), [06-review-recompute.ps1](<C:/Users/Dylan/projects/company-reports/SAP/SAP-20261130T211346Z-b945/workings/06-review-recompute.ps1>)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Cloud Migration | 0.65 | $192.49 |
| B | Suite Standardization | 0.20 | $237.09 |
| C | Independent Maintenance | 0.10 | $120.13 |
| D | ERP Displacement | 0.04 | $69.84 |
| E | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value — $187.34 per ADR**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s Simply Wall St bridge source note displayed €371.4 billion as $404.602 billion, which corrects to **$404.603 billion** at the run’s $1.0894 rate, while the share proxy was calculated from the original euro inputs. [Simply Wall St, SAP Valuation, Equity value and Value per share rows](https://simplywall.st/stocks/de/software/etr-sap/sap-shares/valuation), [ECB, November 30 reference rate, USD row](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.it.html) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Core Cloud Migration", "probability": 0.65, "fair_value": 192.49},
  {"name": "Suite Standardization", "probability": 0.20, "fair_value": 237.09},
  {"name": "Independent Maintenance", "probability": 0.10, "fair_value": 120.13},
  {"name": "ERP Displacement", "probability": 0.04, "fair_value": 69.84},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```