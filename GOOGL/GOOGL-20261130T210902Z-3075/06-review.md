# 06 Review — Alphabet Inc. (GOOGL)

**The reviewed fair value is $204.10 per Class A share as of November 30, 2026.** All six outcome values and probabilities reconcile. The only correction is a source link in Refute’s findings table.

I reran the operating drivers and independently rebuilt the affected cash flows from the November opening bridge through the terminal value. The check reproduced the fiscal stub, annual owner cash flows, closing debt, all 50 operating balance sheets, terminal reinvestment and per-share values for A–E. F’s recovery recomputed to **−$3.72 per share before the zero floor**. The Treasury’s November 30 10-year par yield of 4.93% plus Damodaran’s November 1 adjusted-payout premium of 4.41% gives exactly **9.34%**. [Review calculation](/C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261130T210902Z-3075/workings/06-review-audit.ps1), [U.S. Treasury, November 30 par yield curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, November implied equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

I reopened the recorded evidence on November 30, 2026, and checked each applied finding.

- **R1.** The Hong Kong settlement record and OCBC’s four Singapore tranches support the issuance amounts. The ECB rates reproduce **$3.808014 billion gross** and **$3.758014 billion** after estimated fees. The weighted value effect reproduces at **+$0.14384 per share**. Refute’s explanatory paragraph linked the correct OCBC report, and V1 corrects the URL in its findings row. [FSM Global, November 21 settlement paragraph](https://www.fsmglobal.hk/article/article-details/408023), [OCBC Singapore 1H2027 Credit Outlook, p. 16, Figure A2](https://www.ocbc.com/iwov-resources/sg/ocbc/gbc/pdf/credit%20research/compendium/2026/ocbc%20group%20research%20-%20singapore%201h2027%20credit%20outlook.pdf#page=16), [ECB, November 30 reference rates](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html)
- **R2 and R3.** Alphabet’s filing confirms Waymo’s Term SOFR plus 5.25% spread and October 2032 maturity. The 3.98% overnight proxy reproduces R2’s **−$0.06003** weighted effect. Preserving D’s repayments under the no-new-borrowing convention reproduces the change from **$58.51 to $58.18** in that sensitivity, with zero base-value effect. [Alphabet Q3 2026 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [New York Fed SOFR via FRED, November 27 observation](https://fred.stlouisfed.org/series/SOFR), [Review calculation](/C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261130T210902Z-3075/workings/06-review-audit.ps1)
- **C1 and C2.** The federal recall filing confirms Waymo’s interim commercial freeway restrictions. Google confirms dedicated hosting for the OpenAI preview and billing against existing Cloud commitments. Both support the operating conditions recorded in Compare. The disclosed terms support the recorded zero changes to probabilities and values. [NHTSA recall 26E086, pp. 1–4](https://static.nhtsa.gov/odi/rcl/2026/RCLRPT-26E086-1357.pdf), [Google Cloud, October 21 launch, billing and infrastructure sections](https://cloud.google.com/blog/products/ai-machine-learning/google-cloud-brings-openai-models-to-customers)

Every applied outcome change matched its published log entry. The probabilities total **1.00 exactly** and follow the required increments. The printed rows give **$204.1034**, which rounds to **$204.10**, as does the unrounded calculation. The final JSON parsed as a bare array with the three required fields and reproduced the printed values and weighted sum.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Advantage | 0.40 | $274.91 |
| B | Search Anchored | 0.30 | $189.70 |
| C | Compute Reanchoring | 0.15 | $160.46 |
| D | Dual Erosion | 0.10 | $64.08 |
| E | Mandated Separation | 0.04 | $168.81 |
| F | Distressed Restructuring | 0.01 | $0.00 |

**Weighted fair value $204.10**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s R1 findings row contained a copied URL for a different document and is corrected to the recorded Singapore issuance source. [OCBC Singapore 1H2027 Credit Outlook, p. 16, Figure A2](https://www.ocbc.com/iwov-resources/sg/ocbc/gbc/pdf/credit%20research/compendium/2026/ocbc%20group%20research%20-%20singapore%201h2027%20credit%20outlook.pdf#page=16) | Confirmed, applied | +$0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Integrated Advantage", "probability": 0.40, "fair_value": 274.91},
  {"name": "Search Anchored", "probability": 0.30, "fair_value": 189.70},
  {"name": "Compute Reanchoring", "probability": 0.15, "fair_value": 160.46},
  {"name": "Dual Erosion", "probability": 0.10, "fair_value": 64.08},
  {"name": "Mandated Separation", "probability": 0.04, "fair_value": 168.81},
  {"name": "Distressed Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```