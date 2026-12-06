# JFrog Ltd. | Review | November 30, 2026

**The final probability-weighted fair value is $25.76 per Nasdaq ordinary share.** The independent rebuild reproduced both Refute corrections, all five outcome values and every before-and-after entry in Refute’s change log. Compare adopted no changes. No review fixes were required. [Review calculations](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261130T211348Z-16d6/workings/06-review-valuation.ps1), [Refute](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261130T211348Z-16d6/04-refute.md), [Compare](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261130T211348Z-16d6/05-compare.md).

I rebuilt trailing revenue of **$642.225 million**, operating loss of **$49.351 million** and net loss of **$21.089 million** from FY2025 plus 9M2026 less 9M2025. The first forecast period uses the December portion of the Q4 guidance midpoint and the modeled January–November 2027 results. The rebuild used **133.685892 million** diluted shares, **$859.284 million** in estimated excess assets and no funded debt. The November 30 Treasury yield of **4.93%** and Damodaran’s November 1 adjusted-payout premium of **4.41%** reproduce the **9.34%** discount rate. All 30 corrected operating balance sheets reconciled. External sources were reopened November 30, 2026. [JFrog FY2025 Form 10-K, consolidated statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), [JFrog Q3 2026 Form 10-Q, cover, financial statements and Note 11](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), [JFrog Q3 results, Financial Outlook](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm), [U.S. Treasury, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, November 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

- **R1, buyer reinvestment.** The original transaction formula grew the buyer’s savings in perpetuity without charging reinvestment on those earnings. At the modeled \(g/R\) of **24%**, the added P11 investment is **$18.700 million** under the original tax assumptions. I reproduced the P8–P10 phase-in and the reduction in P5 sale consideration from **$3,318.965 million** to **$3,212.639 million**. The weighted effect is **−$0.02036 per share**. [Original DCF, transaction and terminal formulas](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261130T211348Z-16d6/workings/03-model-dcf.ps1:386).
- **R2, Israeli cash tax.** The filing confirms that JFrog adopted Preferred Technology Enterprise status in 2017 and identifies the **12%** qualifying rate and **23%** ordinary rate. The **$32.303 million** consolidated gross loss-carryforward deferred tax asset divided by **$239.7 million** of Israeli losses reproduces the **13.4764%** upper bound used to inform the forecast. Refute’s **87%** qualifying-income mix and resulting **13.43%** rate are modeling judgments. The law supplies the **15%** jurisdictional minimum and the **€750 million** test in two of the preceding four fiscal years. The recorded ECB rate translates the threshold to **$817.050 million**. Reapplying the tax assumptions, loss pools and resulting reinvestment reproduces the weighted effect of **+$0.46777 per share**. [JFrog FY2025 Form 10-K, Note 14](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm), [JFrog Q3 2026 Form 10-Q, Part II, Israeli tax benefits](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), [Knesset, Minimum Company Tax Law, minimum-rate definition and annex §1.1.1](https://fs.knesset.gov.il/25/law/25_lsh_10587757.pdf), [ECB, November 30 reference rates, USD row](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html).

The recomputed values for A–D were **$24.125410, $45.387412, $6.539695 and $26.046683**, respectively. Each reproduces Refute’s four-decimal value and Compare’s cent value. E recomputes to **−$0.331504** before the equity floor. The probabilities total **1.00** exactly and follow Weigh’s increments. The printed values multiply to **$25.762500**, which rounds to **$25.76**, as does the full-precision result of **$25.759364584**. The JSON parsed and matched all five printed rows. [Review calculations](C:/Users/Dylan/projects/company-reports/FROG/FROG-20261130T211348Z-16d6/workings/06-review-valuation.ps1).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Repository Anchor | 0.50 | $24.13 |
| B | Policy Standard | 0.25 | $45.39 |
| C | Repository Displacement | 0.20 | $6.54 |
| D | Strategic Sale | 0.04 | $26.05 |
| E | Distressed Restructuring | 0.01 | $0.00 |

**Weighted fair value** — **$25.76 per share**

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
  {"name": "Repository Anchor", "probability": 0.50, "fair_value": 24.13},
  {"name": "Policy Standard", "probability": 0.25, "fair_value": 45.39},
  {"name": "Repository Displacement", "probability": 0.20, "fair_value": 6.54},
  {"name": "Strategic Sale", "probability": 0.04, "fair_value": 26.05},
  {"name": "Distressed Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```