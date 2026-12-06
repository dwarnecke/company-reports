# NVIDIA · Review · November 30, 2026

**Weighted fair value is $286.14 per common share.** The independent rebuild matches Refute and Compare for all six outcomes to the cent. The review corrected one citation in Refute’s maturity finding. No probability, value, schedule or sensitivity required a numerical fix.

The rebuild used the original operating drivers and the applied corrections. It verified 24.186 billion diluted shares, $129.515551 billion of estimated excess assets, and a 9.34% discount rate. Period 1 contains 62 days of FY27 and 303 days of FY28. Every annual operating balance sheet reconciled, every terminal reinvestment amount reproduced from \((g/R)\times\mathrm{NOPAT}\), and all four sensitivities matched the previously printed figures. F’s $29.5 billion shortfall at the end of period 4 discounted to −$0.853378 per share before the zero floor. [Review calculation](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261130T211023Z-cc9a/workings/06-review-outcomes.ps1) · [NVIDIA, Q3 FY27 Supplemental Financial Information, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm) · [U.S. Treasury, November 30 nominal 10-year par yield](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Damodaran, November 1 implied U.S. premium, trailing adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

I reopened the sources for each applied finding on November 30. R1’s completed Anthropic subscription reproduces a **−$0.163731** weighted effect. R2’s filed Hugging Face consideration and modeled retention expense reproduce **−$0.416245**. The filing supports the price and retention cap, and the forecast amount and vesting schedule remain judgments. R3’s stub tax correction reproduces **+$0.000024**. R4’s maturity-date correction reproduces **−$0.003428**. The March 2020 prospectus fee table gives a conflicting coupon for the 2050 notes. The interest-rate terms on page S-3 and the later Form 10-Q both specify **3.500%**, the rate used in the model. R5’s October tax-period label and C8’s customer training-delay condition each have a **$0.00** effect. All prior change-log entries reconcile. [Anthropic, final prospectus, The Offering, and November 8-K, Item 3.02](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Anthropic, placement closing](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm) · [NVIDIA, September 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm) · [NVIDIA, Q3 FY27 CFO Commentary, Income Tax and Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) · [NVIDIA, Q2 FY27 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) · [Dario Amodei, *We Must Pace the Frontier, Part 2*, voluntary actions, item 5](https://darioamodei.com/post/we-must-pace-the-frontier-part-2)

The probabilities sum to **1.000000000** and meet Weigh’s step rules. Weighting the printed values gives $286.1392, which rounds to $286.14. The unrounded model gives $286.141637065. The JSON parses as a six-object array and matches every printed name, probability and value.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Platform | 0.50 | $392.74 |
| B | Custom Silicon | 0.20 | $239.94 |
| C | Portable Workloads | 0.10 | $141.53 |
| D | Project Credit Losses | 0.10 | $139.05 |
| E | Restricted Market Access | 0.09 | $152.48 |
| F | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value · $286.14 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s R4 findings row linked only to the 2026 prospectus, omitting the filings for its April and earlier June maturities. [NVIDIA, March 2020 prospectus, p. S-3](https://www.sec.gov/Archives/edgar/data/1045810/000119312520088971/d895732d424b5.htm) · [NVIDIA, June 2021 term sheet, Maturity Date](https://www.sec.gov/Archives/edgar/data/1045810/000119312521190194/d156173dfwp.htm) · [NVIDIA, June 2026 prospectus, p. S-2](https://www.sec.gov/Archives/edgar/data/1045810/000119312526273139/d118718d424b5.htm) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Integrated Platform", "probability": 0.50, "fair_value": 392.74},
  {"name": "Custom Silicon", "probability": 0.20, "fair_value": 239.94},
  {"name": "Portable Workloads", "probability": 0.10, "fair_value": 141.53},
  {"name": "Project Credit Losses", "probability": 0.10, "fair_value": 139.05},
  {"name": "Restricted Market Access", "probability": 0.09, "fair_value": 152.48},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```