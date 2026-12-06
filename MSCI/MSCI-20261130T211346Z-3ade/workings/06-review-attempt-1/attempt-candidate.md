# MSCI Inc. | Review | November 30, 2026

**Final probability-weighted fair value is $378.76 per NYSE-listed common share.** The independent rebuild reproduced all five outcome values, the applied findings and the published change logs. The review found no errors requiring a fix.

## Recalculation

I recalculated from the recorded driver inputs using decimal arithmetic. The script checked that $121 discounted two years at 10% equals $100, then rebuilt cash flows through November 30, 2036. It used **9.34%**, the sum of the November 30 Treasury yield of **4.93%** and Damodaran’s November 1 implied premium of **4.41%**. The year-10 discount divisor was **2.442253246**, built by repeated multiplication. All 40 base going-concern balance sheets balanced within $0.000000001 million. [Review calculations](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261130T211346Z-3ade/workings/06-review-recompute.ps1), [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran, November 1 implied ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

The derived September trailing baseline was **$3,432.359 million** of revenue, **$1,910.167 million** of EBIT, **$1,383.705 million** of net income, **$197.885 million** of operating D&A, **$160.161 million** of capex, **$41.231 million** of working-capital investment, **$126.143 million** of SBC and **$185.645 million** of acquisition and seller payments. The Q4 bridge reproduced the **$118.419 million** working-capital release after the fee correction and **$136.058 million** of estimated excess assets at the valuation date. The valuation used **71.7 million** diluted shares. [MSCI, FY2025 Form 10-K, consolidated income and cash-flow statements](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), [MSCI, Q3 2026 Form 10-Q, consolidated statements and Note 10](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), [MSCI, Q3 2026 earnings release, Full-Year Guidance and Share Repurchases](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm)

The going-concern rebuild reproduced terminal net investment as `(g / R) × NOPAT` and recalculated all four sensitivities for each case. The unrounded values were **$395.338233** for W1, **$471.180326** for W2, **$218.073888** for W3 and **$318.877721** for W4. Each rounds to the value reported by Refute and Compare. W5’s end-P4 waterfall gave a **$1,939.826 million** shortfall before the common-equity floor, or **−$18.928984 per share** discounted to the valuation date. Common recovery is **$0.00** at the base rate and both rate sensitivities. [Refute, corrections, sensitivities and change log](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261130T211346Z-3ade/04-refute.md), [Compare, outcome table and change log](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261130T211346Z-3ade/05-compare.md), [Review calculations](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261130T211346Z-3ade/workings/06-review-recompute.ps1)

## Applied findings checked

All external sources were reopened on November 30, 2026. The effects below are independently derived changes in weighted value per share, in the order applied.

- **R1, coupon resets, −$0.218292.** The filed note maturities support resetting each coupon inside its maturity period. For W1, moving the $900 million September 2030 tranche from its filed 3.625% coupon to the modeled 5.80% replacement coupon for the final 90 days of P4 adds **$4.83 million** of interest. [MSCI, Q3 2026 Form 10-Q, Note 7 debt maturity table](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm)
- **R2, cash issuance fees, +$0.272405.** The cash-flow statements distinguish noncash fee amortization from cash issuance costs. Dividing the filed **$20.082 million** cash payment by **$1,750 million** of note principal plus **$1,600 million** of revolving commitments reproduces the **0.599463%** modeled fee rate. [MSCI, FY2025 Form 10-K, consolidated cash-flow statement and Note 6](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), [MSCI, Q3 2026 Form 10-Q, consolidated cash-flow statement](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm)
- **R3, operating capital, −$0.007867.** Note 7 identifies **$1.2 million** of current and **$3.5 million** of noncurrent deferred financing fees. Removing them produces **$3,727.1 million** of September operating invested capital and a book debt share of **180.217864%**, subject to the modeled lending cap. [MSCI, Q3 2026 Form 10-Q, Note 7, debt table footnote 1](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm)
- **R4, unused commitment fees, −$0.103886.** The filed agreement charges **0.20%** at MSCI’s disclosed rating tier. The opening unused commitment of **$790 million** therefore gives a P1 fee of **$1.58 million** under the model’s annual timing. [MSCI, Third Amended and Restated Credit Agreement, pricing grid and §2.09(a)](https://www.sec.gov/Archives/edgar/data/1408198/000095010325010515/dp233145_ex1001.htm), [MSCI, Credit Ratings, long-term issuer and senior unsecured rows](https://ir.msci.com/credit-ratings)
- **R5, seller claims at recovery, $0.00.** The filing classifies **$18.8 million** as current and **$19.9 million** as noncurrent, and gives First Street a two-year contingent-payment window. The exact runoff of all legacy claims is a model assumption. Including the entire opening seller balance in the waterfall reproduces the original **−$19.31** unfloored value. Applying the modeled settlements reproduces **−$18.93**. Both give zero common recovery. [MSCI, Q3 2026 Form 10-Q, Note 5, First Street terms and contingent-consideration liabilities](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm)
- **C4, UBS adoption evidence, $0.00.** The joint release identifies UBS as an early adopter. MSCI’s CFO described the deal’s private-asset and total-portfolio applications for wealth management. That supports W2’s distribution mechanism. The disclosures give no fees or renewal economics that justify a numerical change. [UBS and MSCI, July 9 partnership announcement, early-adopter paragraph](https://www.ubs.com/global/en/media/display-page-ndp/en-20260709-msci.html), [MSCI CFO, November 17 J.P. Morgan conference transcript, large-deal examples](https://stockanalysis.com/stocks/msci/transcripts/798435-j-p-morgan-2026-ultimate-services-investor-conference/)

The probabilities match Weigh and sum to **1.0000000000**. The three probabilities at or above 0.10 use 0.05 increments. The two below 0.10 use 0.01 increments. The weighted sum from the printed values is **$378.757400**, and the sum from the unrounded rebuild is **$378.756611**. Both round to **$378.76**. The final JSON parses as five objects with exactly the requested fields and reproduces the table. [Weigh, outcomes table](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261130T211346Z-3ade/02-weigh.md), [Review calculations](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261130T211346Z-3ade/workings/06-review-recompute.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Benchmark Continuity | 0.60 | $395.34 |
| W2 | Total Portfolio Adoption | 0.20 | $471.18 |
| W3 | Benchmark Mandate Migration | 0.10 | $218.07 |
| W4 | Workflow Displacement | 0.08 | $318.88 |
| W5 | Debt Restructuring | 0.02 | $0.00 |

**Weighted fair value per share** **$378.76**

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
  {"name": "Benchmark Continuity", "probability": 0.60, "fair_value": 395.34},
  {"name": "Total Portfolio Adoption", "probability": 0.20, "fair_value": 471.18},
  {"name": "Benchmark Mandate Migration", "probability": 0.10, "fair_value": 218.07},
  {"name": "Workflow Displacement", "probability": 0.08, "fair_value": 318.88},
  {"name": "Debt Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```