# 06 Review — Walmart Inc. (WMT)

**Final probability-weighted fair value is $40.89 per share as of November 30, 2026.** The independent rebuild reproduced every outcome value, probability, change-log entry and sensitivity from Refute and Compare. I corrected two source references in the Compare record. Neither correction affects the valuation.

## Recalculation and source checks

I rebuilt A–E from the segment drivers and checked the F recovery waterfall. The filed baseline reconciled to **$745.179 billion** of trailing revenue, **$33.354 billion** of EBIT and **$20.878 billion** of common income. The opening bridge reproduced **$64.292 billion** of funded debt, **$168.201 billion** of adjusted operating invested capital, **38.22331615%** debt funding of net investment and **$6.218 billion** of net nonoperating assets. [Walmart FY26 Form 10-K, financial statements and Note 1](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm) · [Walmart Q3 FY27 Form 10-Q, cover, financial statements and Notes 2–6](https://www.sec.gov/Archives/edgar/data/104169/000010416926000174/wmt-20261031.htm)

Period 1 includes December 2026 through November 2027. Each annual balance sheet reconciled. Terminal investment reproduced `(g / R) × P11 NOPAT` for all five going concerns. The **9.34%** discount rate reconciled to the November 30 Treasury yield of **4.93%** and the November implied equity premium of **4.41%**, giving a period-10 discount factor of **0.409457947**. F’s independently computed recovery was **−$3.677652 per share** before the common equity floor. The [review script](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261201T022936Z-aabd/workings/06-review-recompute.ps1) prints the rebuilt figures and validates the archived tables. [U.S. Treasury, November daily rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Aswath Damodaran, Equity Risk Premiums, previous-month adjusted-payout observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

All sources below were reopened on November 30, 2026, U.S. Central time.

- **R1.** The filed corporate revenue inputs reproduce **$82.00 million** annually, including the **$6.65 million** November stub omitted from the original memo’s description. The schedule already included it. [Walmart FY26 Form 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm) · [Walmart Q3 FY27 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/104169/000010416926000174/wmt-20261031.htm)
- **R2 and R3.** Target’s ROIC footnote verifies the refund uplift, and Walmart’s seller terms verify cross-platform fulfillment. The bundle’s cancellation terms and Costco’s mature-club renewal experience support retaining the operating upside while using **13%** terminal `R` in both cases. That return remains a judgment grounded in the core retail moat. The weighted effects reproduce at **−$0.274911** for B and **−$0.042725** for C. [Target Q3 Form 10-Q, p. 23 ROIC table and footnotes](https://www.sec.gov/Archives/edgar/data/27419/000002741926000053/tgt-20261031.htm) · [Walmart Marketplace, Multichannel Solutions](https://marketplace.walmart.com/multichannel-solutions/) · [Walmart bundle help, Renewals and Cancellations](https://www.walmart.com/help/article/walmart-with-sam-s-club-plus/5e0badaf640f4eafac95380186bc1cc7) · [Costco FY26 Form 10-K, Items 1 and 7, Membership](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)
- **R4 and R5.** The **$700 million** indemnification liability is the last separately disclosed fair value for prior-divestiture claims, used as a January 31 proxy in the opening bridge. The October filing confirms a continuing indemnification commitment and supplies no updated separate estimate. Reclassification and the resulting change in debt funding reproduce a weighted effect of **−$0.109470**. Walmart’s membership terms also confirm that linked Sam’s Plus accounts retain their original renewal dates, so the October 2027 anniversary applies to new launch-date members. The checkpoint correction has zero value effect. [Walmart FY26 Form 10-K, Note 1, Indemnification Liabilities](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm) · [Walmart Q3 FY27 Form 10-Q, Note 5, Asda Equal Value Claims](https://www.sec.gov/Archives/edgar/data/104169/000010416926000174/wmt-20261031.htm) · [Walmart bundle help, Renewals and Cancellations](https://www.walmart.com/help/article/walmart-with-sam-s-club-plus/5e0badaf640f4eafac95380186bc1cc7)
- **C1 and C2.** Symbotic’s filing confirms approximately **$6.0 billion** of multiyear initial spending, and Walmart reiterated its FY27 capex guidance after the agreement. The public terms support treating the commitment within the existing spending forecasts. The company’s channel disclosures reproduce nondigital sales contributions of **−2.4 points** on the ex-fuel calendar basis and **−1.7 points** on the reported quarter basis. The growth inputs already combine channels. Both findings therefore reproduce at zero value effect. [Symbotic October 29 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1837240/000119312526437874/d182210d8k.htm) · [Walmart Q3 FY27 financial presentation, slides 2 and 11](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningspresentationfy27.htm) · [Walmart Q3 FY27 Form 10-Q, Company Performance Metrics](https://www.sec.gov/Archives/edgar/data/104169/000010416926000174/wmt-20261031.htm)

The six probabilities sum to **1.000000000** and meet the prescribed increments. The printed values and the parsed JSON each yield **$40.891**, which rounds to **$40.89**. The unrounded model also rounds to **$40.89**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Retail Scale | 0.50 | $40.71 |
| B | Merchant Platform | 0.20 | $53.48 |
| C | Membership Economics | 0.10 | $46.73 |
| D | Delivery Convergence | 0.15 | $28.38 |
| E | Supplier Reset | 0.04 | $22.75 |
| F | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value · $40.89 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s Mexico tax discussion used the wrong decree link. [Diario Oficial de la Federación, November 13 income tax decree, Article One and transitional provisions](https://sidof.segob.gob.mx/notas/getNewsletter/13-11-2026/Matutina/330805#page=52) | Confirmed, applied | $0.00 |
| V2 | Calculation error | Compare’s C6 link failed to resolve to the cited Reuters article. [Reuters November 4 analysis, syndicated by Investing.com](https://www.investing.com/news/stock-market-news/analysisai-shopping-agents-could-threaten-amazon-and-walmarts-ad-business-4999246) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Retail Scale", "probability": 0.50, "fair_value": 40.71},
  {"name": "Merchant Platform", "probability": 0.20, "fair_value": 53.48},
  {"name": "Membership Economics", "probability": 0.10, "fair_value": 46.73},
  {"name": "Delivery Convergence", "probability": 0.15, "fair_value": 28.38},
  {"name": "Supplier Reset", "probability": 0.04, "fair_value": 22.75},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```