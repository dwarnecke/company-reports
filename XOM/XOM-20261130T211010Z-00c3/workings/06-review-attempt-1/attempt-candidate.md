# 06 Review — ExxonMobil Holdings Corporation (NYSE: XOM)

**The final probability-weighted fair value is $106.04 per share as of November 30, 2026.** The six printed per-share values weight to exactly **$106.0443**. Refute and Compare reported **$106.05** by weighting the unrounded values, which produce **$106.046594**. Review corrects the reported total to match the table. Every outcome value and probability reproduced to its printed precision. [Refute, Outcome Table](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/04-refute.md), [Compare, Outcome Table](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/05-compare.md), [Review PowerShell workings](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/workings/06-review-recompute.ps1)

## Recompute and source checks

I rebuilt all six cases from the recorded drivers. The ten annual operating periods in each of A–E reconciled to Refute’s cash-flow and balance-sheet figures. All 15 before-and-after entries in Refute’s change log reproduced to the cent. Compare applied no changes. The probabilities sum to **1.00** exactly and meet Weigh’s increment rules. The final JSON parsed as a six-object array with exactly the three requested fields and matched the table. [Weigh, Outcomes](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/02-weigh.md), [Refute, Change Log](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/04-refute.md), [Review PowerShell workings](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/workings/06-review-recompute.ps1)

- **R1 reproduced at +$1.55 per share.** The filings report capitalized cash interest of **$1.534 billion** in FY2025, **$0.818 billion** in nine-month 2026 and **$1.140 billion** in nine-month 2025. The trailing **$1.212 billion** is **4.38733%** of trailing cash PP&E of **$27.625 billion**. Removing that fraction from forward PP&E prevents duplication with the full opening-debt interest charge. The rebuild also reproduced trailing operating sales of **$388.232 billion**, common net income of **$40.622 billion** and owner cash flow on reported earnings of **$31.215 billion**. [ExxonMobil, FY2025 Form 10-K, Consolidated Statements and Notes 1 and 17](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [ExxonMobil Holdings, Q3 2026 Form 10-Q, Consolidated Statements and Supplemental Cash Flow Disclosures](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm)
- **R2 reproduced at +$0.01 per share.** Period 1 ends November 30, 2027. It combines one-third of the Q4 2026 build, taxed at **28%**, with eleven-twelfths of FY2027, taxed at **29%**. The split adds **$0.0581 billion** to common earnings after the minority allocation. With all three Refute corrections, period-1 owner cash flow is **$37.477569 billion**, with a present value of **$34.276174 billion**. [Model, Period 1 Bridge and Tax Assumptions](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/03-model.md)
- **R3 reproduced at −$0.20 per share.** The results and note terms support **$1.764557 billion** in accepted principal and **$1.617207 billion** in estimated settlement cash, including accrued interest. After the interest overlap and avoidance adjustments, the opening cash reduction is **$1.606757 billion**. The rebuild gives **$32.594443 billion** in opening financing debt and **$6.071166 billion** in excess assets. November 24 is the issuer’s expected settlement date, and the bridge retains that estimate and the use of accepted principal as a carrying-value proxy. [ExxonMobil, November 23 Tender Results, Accepted Amounts and Settlement Terms](https://investor.exxonmobil.com/company-information/press-releases/detail/1217/exxonmobil-announces-pricing-terms-expiration-and-results), [Pioneer and Exxon Mobil, Offer to Purchase, Source of Funds and Schedule A](https://www.gbsc-usa.com/exxon/XOM_Tender_Offer_%28November%202026%29-Offer_to_Purchase_%28Final%20Version%29.pdf), [Pioneer 2030 Note, Interest Payment Dates](https://www.sec.gov/Archives/edgar/data/1038357/000119312520212064/d70559dfwp.htm), [Pioneer 2031 Note, Terms of the Notes](https://www.sec.gov/Archives/edgar/data/1038357/000119312521022508/d94540dex41.htm), [Exxon Mobil 2030 and 2040 Notes, Interest on the Notes](https://www.sec.gov/Archives/edgar/data/34088/000119312520078352/d851825dex42.htm)

The discount rate reproduces exactly as **4.93% + 4.41% = 9.34%**. The period-10 discount factor is **0.409457947**. In every operating case, period-11 net investment equals \(g/R\) times period-11 NOPAT, and terminal value is discounted from the end of period 10. F’s estimated recoverable assets of **$198.668 billion** and claims of **$231.068 billion** produce an unfloored value of **−$5.03 per share**, which floors to **$0.00**. Sources were reopened on November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 Row, 10-Year Column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Implied Equity Risk Premiums, November 1 Update, Trailing 12 Months With Adjusted Payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Review PowerShell workings](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/workings/06-review-recompute.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Renewal | 0.60 | $111.98 |
| B | Carbon Network | 0.10 | $112.32 |
| C | Acreage Advantage Erodes | 0.15 | $93.99 |
| D | Concession Erosion | 0.06 | $93.39 |
| E | Integration Advantage Erodes | 0.08 | $99.03 |
| F | Creditor Restructuring | 0.01 | $0.00 |

**Weighted fair value — $106.04 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The reported $106.05 total used unrounded case values, while the printed outcome values weight to $106.0443 and round to $106.04. [Compare, Outcome Table](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/05-compare.md) | Confirmed, applied | −$0.01 |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Integrated Renewal", "probability": 0.60, "fair_value": 111.98},
  {"name": "Carbon Network", "probability": 0.10, "fair_value": 112.32},
  {"name": "Acreage Advantage Erodes", "probability": 0.15, "fair_value": 93.99},
  {"name": "Concession Erosion", "probability": 0.06, "fair_value": 93.39},
  {"name": "Integration Advantage Erodes", "probability": 0.08, "fair_value": 99.03},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```