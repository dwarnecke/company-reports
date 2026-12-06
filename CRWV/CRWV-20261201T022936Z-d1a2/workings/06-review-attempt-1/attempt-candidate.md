# 06 Review — CoreWeave, Inc. (Nasdaq: CRWV)

**Weighted fair value on November 30, 2026 was $20.22 per Class A share.** The independent rebuild reproduced all five outcome values and all four sensitivities for each going-concern outcome. Review found no corrections to apply.

## Recalculation

I rebuilt the forecasts from Model’s original drivers and applied the corrections in sequence. The trailing baseline reproduced **$9.886 billion revenue, −$76 million operating income, −$2.527 billion net income, $5.250 billion D&A, $27.618 billion cash capex, −$2.846 billion working-capital investment, $635 million SBC and $52 million net cash acquisitions**. The November opening bridge reproduced **$50.954 billion of financing debt**, **$2.613213 billion of excess assets** and **613.125724 million share equivalents**. The bridge uses estimated October and November activity. [CoreWeave FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), [CoreWeave September 2026 Form 10-Q, cover, pp. 6–7 and 12, Notes 10–13](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

Period 1 ends November 30, 2027. It includes **$1.708333 billion** of December 2026 revenue derived from guided exit ARR, followed by eleven months of FY2027. The implied **$4.836 billion** Q4 2026 revenue is within the range derived from full-year guidance and filed nine-month revenue. I discounted each year-end cash flow at **9.55%**, from the November 30 Treasury yield of **4.93%** and Damodaran’s newest posting available at retrieval, **4.62%**, labeled December 1. Every annual operating balance sheet reconciled. [CoreWeave Q3 outlook, p. 3](https://investors.coreweave.com/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf#page=3), [U.S. Treasury, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, Equity Risk Premiums, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

In W1–W4 order, the rebuilt present values of terminal cash flow were **$132.5825 billion, $37.6107 billion, $5.0517 billion and $4.6947 billion**. Each used terminal investment of `(g / R) × NOPAT`. The resulting unfloored share values were **$202.220216, $0.004150, −$116.348674 and −$124.488612**. W5’s immediate recovery produced **$47.062974 billion** of realizable assets against **$69.540019 billion** of claims and costs, or **−$36.659766 per share** before the floor. Each result matches Refute’s calculation and the amount displayed in Compare. [Review PowerShell rebuild](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T022936Z-d1a2/workings/06-review-recompute.ps1)

## Applied findings checked

- **R1.** The filing describes Weights & Biases’ results as immaterial to CoreWeave’s consolidated results and warns of low switching costs at contract expiry. Weave’s export capability further limits the evidence for durable captivity. Those facts support retaining W1’s operating upside with terminal `R` at **9.55%**. The weighted effect reproduced at **−$0.316574** per share. [CoreWeave September 10-Q, Note 4 and Item 1A](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave Weave documentation, Query and export Calls](https://docs.coreweave.com/products/wandb/weave/guides/tracking/querying-calls)
- **R2 and R3.** Notes 5 and 6 support excluding **$133 million of land** and **$30 million of indefinite-lived intangibles** from opening D&A. The annual revenue policy and the subsequent **$204 million** nine-month noncash financing charge support the customer-advance adjustment on the model’s reported-balance basis. The derived **2.9911%** rate remains an aggregate forecast proxy. The weighted effects reproduced at **−$0.001741** and **−$5.996946** per share, respectively. [CoreWeave September 10-Q, cash-flow statement, Notes 5–6 and MD&A, Interest Expense](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave FY2025 Form 10-K, Note 1, Revenue Recognition](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm)
- **R4 and R5.** Model’s original held-ratios branch overrode terminal reinvestment. Restoring the required formula reproduced all four before-and-after sensitivity values. Note 7 supports moving **$100 million** from W5’s customer-claim category to other current claims. The recovery pool and total claims were identical before and after that reclassification. Both findings had **$0.00** effect on the weighted base value. [Model held-ratios terminal branch](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T022936Z-d1a2/workings/03-model-dcf.ps1:348), [CoreWeave September 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)
- **C8.** The CFO reported more than **$250 million of managed-inference booked ARR**. That supports Compare’s adoption signpost. The call supplies no separate recognized revenue or retention figure that would change W1’s drivers or probability. Its weighted effect was **$0.00**. [CoreWeave Q3 call, p. 4](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf#page=4)

Sources were reopened on November 30, 2026. The earlier before-and-after change-log entries reconcile. Probabilities sum to exactly **1.00**, in steps of **0.05**. Multiplying the printed values by their probabilities gives **$20.222**, which rounds to **$20.22**. The unrounded rebuild gives **$20.223682**, which rounds to the same cent. The final JSON was parsed and checked against the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Workflow Adoption | 0.10 | $202.22 |
| W2 | Scarce Capacity | 0.40 | $0.00 |
| W3 | Competitive Compute | 0.25 | $0.00 |
| W4 | Delivery Retrenchment | 0.10 | $0.00 |
| W5 | Financial Restructuring | 0.15 | $0.00 |

**Weighted fair value $20.22 per share.**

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
  {"name": "Workflow Adoption", "probability": 0.10, "fair_value": 202.22},
  {"name": "Scarce Capacity", "probability": 0.40, "fair_value": 0.00},
  {"name": "Competitive Compute", "probability": 0.25, "fair_value": 0.00},
  {"name": "Delivery Retrenchment", "probability": 0.10, "fair_value": 0.00},
  {"name": "Financial Restructuring", "probability": 0.15, "fair_value": 0.00}
]
```