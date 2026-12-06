# Duolingo, Inc. (DUOL) | Review

**The probability-weighted fair value is $102.34 per Nasdaq Class A share as of November 30, 2026.** The independent rebuild reproduced all four values revised by Refute, all 13 entries in its change log and all four sensitivities for each revised outcome. Compare adopted no changes. No Review fixes were needed. [Review workings](<C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261201T022936Z-6d31/workings/06-review-recompute.ps1>)

## Recalculation

I rebuilt A–D from the product revenue, cost, reinvestment and tax drivers. P1 includes one-third of Q4 2026 and the first eleven months of 2027. The first cash flow falls on November 30, 2027, with subsequent flows discounted at each November period-end. The sourced November 30 Treasury yield of **4.93%** and November 1 adjusted-payout premium of **4.41%** sum to **9.34%**. I checked all annual operating balance sheets, recalculated P11 reinvestment as \(g/R\) times NOPAT, and added **$1,444.481m** of estimated excess assets before dividing by **50.8m** diluted shares. The independently derived values were **$120.89401036, $150.95148596, $40.29063330 and $78.31770861** for A–D. E’s assumed common recovery remains **$0.00**. Sources were reopened November 30, 2026, Central time. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, November 1 implied ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?source=content_type%3Areact%7Cfirst_level_url%3Aarticle%7Csection%3Amain_content%7Cbutton%3Abody_link), [Duolingo Q3 2026 Shareholder Letter, pp. 9–11, Guidance and Dilutive Securities](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm)

## Applied findings checked

- **R1, December reinvestment.** The original P1 formula applied FY2027 acquisition investment ratios to the December 2026 sales stub. The stated Q4 bridge carried zero acquisition investment. Restricting those ratios to the eleven FY2027 months reproduces a **+$0.007961** weighted per-share effect. The zero December amount is a model assumption. [Model driver script, Q4 bridge and P1 investment formula](<C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261201T022936Z-6d31/workings/03-model-dcf.ps1>), [Duolingo Q3 2026 Form 10-Q, Cash Flows and Note 4](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)
- **R2, accrued investment interest.** Note 3 confirms **$1.9m** in prepaids outside the securities table. Adding it to valuation-date excess assets and removing its discounted P1 working-capital release reproduces **+$0.003163** per weighted share. [Duolingo Q3 2026 Form 10-Q, Note 3, Fair Value of Financial Instruments](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)
- **R3, opening current tax.** The September balance sheet separately reports **$2.265m payable** and **$0.618m receivable**. Under the retained Q4 provision and cash-payment assumptions, the two-month rollforward leaves **$1.245946m** payable. Its P1 settlement reproduces **−$0.022207** per weighted share. The November balance and settlement timing remain estimates. [Duolingo Q3 2026 Form 10-Q, p. 6, Cash Flow Supplement and Note 8](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm), [Duolingo Q3 2026 Shareholder Letter, FY2026 tax guidance](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm)
- **R4, finite tax benefits in C.** The filing supports carryforwards beyond P10, including federal losses with indefinite carryforward and general business credits available through 2045. The model’s remaining **$28.651m** usable pool yields **$12.000m, $12.000m and $4.651m** in modeled benefits in P11–13. Their **$10.061m** present value reproduces **+$0.049511** per weighted share. The timing and utilization come from the scenario’s caps and taxable earnings. [Duolingo FY2025 Form 10-K, Note 9, Valuation Allowance and Carryforwards](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), [IRS, Internal Revenue Manual §4.11.11, Net Operating Loss Cases](https://www.irs.gov/irm/part4/irm_04-011-011)
- **R5, historical ROIC.** The filings support the corrected cash, restricted cash, accrued interest and tax balances. Recomputed average operating capital is **−$41.966m, −$67.760m and −$85.472m** for FY2023–25. The resulting mechanical historical ROIC figures are **23.70%, −69.28% and −118.96%**, with **$0.00** valuation effect. [Duolingo FY2023 Form 10-K, Consolidated Balance Sheets](https://www.sec.gov/Archives/edgar/data/1562088/000156208824000050/duol-20231231.htm), [Duolingo FY2024 Form 10-K, Balance Sheets and Fair Value Note](https://www.sec.gov/Archives/edgar/data/1562088/000156208825000042/duol-20241231.htm), [Duolingo FY2025 Form 10-K, Balance Sheets and Notes 3 and 9](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)

The five probabilities match Weigh and sum to **1.00 exactly**. A–C use 0.05 increments, and the two probabilities below 0.10 use 0.01 increments. The printed values yield **$102.3373**, and the full-precision values yield **$102.33979526**. Both round to **$102.34**. The JSON parses as a bare array with the three required fields per outcome and matches the table in order.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Language Franchise | 0.55 | $120.89 |
| B | Multi-Subject Platform | 0.15 | $150.95 |
| C | Habit Displacement | 0.25 | $40.29 |
| D | Gatekeeper Capture | 0.04 | $78.32 |
| E | Forced Restructuring | 0.01 | $0.00 |

**Weighted fair value $102.34**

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
  {"name": "Language Franchise", "probability": 0.55, "fair_value": 120.89},
  {"name": "Multi-Subject Platform", "probability": 0.15, "fair_value": 150.95},
  {"name": "Habit Displacement", "probability": 0.25, "fair_value": 40.29},
  {"name": "Gatekeeper Capture", "probability": 0.04, "fair_value": 78.32},
  {"name": "Forced Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```