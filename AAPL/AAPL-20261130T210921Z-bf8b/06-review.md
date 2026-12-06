# 06 Review — Apple Inc.

**The audited fair value is $142.22 per Nasdaq AAPL common share as of November 30, 2026.** The independent rebuild reproduced all six outcome values and all four sensitivities for each continuing outcome. Each of the 15 valuation changes in the Refute and Compare logs ties to its before-and-after value. No further corrections were needed.

## Recalculation and source checks

The filed September trailing figures are $478.834 billion in revenue, $158.063 billion in operating income and $132.175 billion in net income. The opening bridge reproduces $89.037 billion in financing debt, $110.48131086 billion in modeled excess assets and 14,592.305 million estimated diluted shares. The share estimate uses the October 23 basic count plus the September quarter’s dilution increment. The model’s debt share is 94.0524647%, based on $81.567 billion of filed financing debt and $86.725 billion of derived invested capital. The discount rate is exactly 9.34%, from the November 30 Treasury par yield of 4.93% and the November 1 adjusted-payout equity risk premium of 4.41%. Sources were retrieved November 30, 2026. [Apple, FY2026 Form 10-K, cover, consolidated statements and Notes 4 and 9–10](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple, FY2026 Q4 statements, p. 1](https://www.apple.com/newsroom/pdfs/fy2026q4/FY26_Q4_Consolidated_Financial_Statements.pdf), [Apple, November note pricing term sheet, net proceeds](https://www.sec.gov/Archives/edgar/data/320193/000114036126042173/ny20084621x3_fwp.htm), [U.S. Treasury, November 30 daily par yield curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, November 1 implied U.S. equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

- **R1 — Holiday calendar.** Apple’s fiscal calendar puts the extra week in FY2028 Q1, which ends January 1, 2028 after 98 days. Period 1 ends November 30, 2027 and contains 66 of those days. At the model’s daily rates, the full-quarter revenue estimate rises from $163.620 billion to $176.207 billion, but the included sales and costs are identical. The reproduced weighted effect is **$0.00000**. [Apple, FY2026 Form 10-K, Note 1, fiscal calendar](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple Investor Relations FAQ, fiscal year dates](https://investor.apple.com/faq/default.aspx).
- **R2 — Existing-rights amortization.** The filed forecast gives $6.617 billion in FY2027 and $6.044 billion in FY2028. Allocating 299 of 364 days and 66 of 371 days respectively gives $6.511 billion in period 1. The preceding 65 days account for $1.182 billion in opening book amortization. The filing reports later amortization in aggregate, so the split of the $1.412 billion thereafter balance and the daily proration are model judgments. Dating the expense and add-back and rolling the balances reproduces **+$0.01514 per weighted share**. [Apple, FY2026 Form 10-K, Notes 1 and 6, expected annual amortization](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).
- **R3 — Terminal interest.** I calculated terminal investment as \(g/R\) times period-11 NOPAT, applied the model’s debt share, and separately rolled opening debt and interest through 650 discounted terminal years. The sum reproduced Refute’s closed form and its **−$3.45513 per weighted share** effect. The original single-growth formula assumed debt increased by \(g\) times its opening balance. In A, that would be $3.844 billion in period 11, whereas the specified reinvestment produces $23.275 billion of new borrowing. The difference changes the growth of after-interest cash flow. The offering substantiates current market access. The terminal borrowing path is a model convention. [04-refute-recompute.ps1](<C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261130T210921Z-bf8b/workings/04-refute-recompute.ps1>), [Apple, November note pricing term sheet, offering terms](https://www.sec.gov/Archives/edgar/data/320193/000114036126042173/ny20084621x3_fwp.htm).
- **R4 — Distress claims.** The September term notes had $78.678 billion of principal against a $78.114 billion carrying amount. The November tranches total $7.500 billion principal against approximately $7.470 billion of net proceeds. Using principal gives $244.871 billion of modeled claims against $173.476 billion of modeled recoveries. Discounting the period-3 residual gives **−$3.742887 per share before the floor** and **$0.00** of common recovery. The weighted effect is **$0.00000**. [Apple, FY2026 Form 10-K, Note 10, term debt reconciliation](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple, November 9 Form 8-K, Item 8.01, tranche principal](https://www.sec.gov/Archives/edgar/data/320193/000114036126042798/ef20085077_8k.htm).
- **C1 — Guided quarter tax.** Apple’s CFO guided to approximately 17% for the December quarter. Applying that rate to the modeled 26-day stub, with an estimated $50.3687 billion of full-quarter EBIT and $2.9827 billion of period-1 interest allocated by days, reproduces **$198.500 million** of incremental period-1 owner cash in each going concern. With payment at period end, the effect is **+$0.012441 per going-concern share** and **+$0.012317 per weighted share**. The case for the correction comes from Apple’s quarter-specific guidance. [Apple, November 2 fiscal Q4 earnings call, CFO outlook, lines 195–198](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/).

The rebuilt Refute values for A–F round to **$151.08, $167.21, $141.21, $139.49, $71.79 and $0.00**. Applying C1 produces the final values below. The rebuild checks all 50 annual operating balance sheets, discounts cash at the November period ends and reproduces both stages’ published sensitivities. The weights sum to exactly 1.00 and follow Weigh’s permitted steps. The displayed outcome values give **$142.2245** before rounding, and the unrounded ledger gives **$142.22423144**. The final JSON parses as six objects with the requested fields and matches the table. [06-review-recompute.ps1](<C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261130T210921Z-bf8b/workings/06-review-recompute.ps1>).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Continuity | 0.50 | $151.09 |
| B | Siri Monetization | 0.15 | $167.23 |
| C | App Fee Reset | 0.15 | $141.22 |
| D | Search Payment Reset | 0.10 | $139.50 |
| E | Ecosystem Unbundles | 0.09 | $71.80 |
| F | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value — $142.22 per share**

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
  {"name": "Integrated Continuity", "probability": 0.50, "fair_value": 151.09},
  {"name": "Siri Monetization", "probability": 0.15, "fair_value": 167.23},
  {"name": "App Fee Reset", "probability": 0.15, "fair_value": 141.22},
  {"name": "Search Payment Reset", "probability": 0.10, "fair_value": 139.50},
  {"name": "Ecosystem Unbundles", "probability": 0.09, "fair_value": 71.80},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```