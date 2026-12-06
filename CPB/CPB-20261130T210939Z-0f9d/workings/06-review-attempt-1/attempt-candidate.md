# 06 Review — The Campbell’s Company (CPB)

**No fixes were needed.** The independent rebuild reproduced all six outcome values, every applied finding’s weighted effect, and every before-and-after entry in the change logs. It also reproduced Compare’s four sensitivities for each affected outcome. The probabilities sum to **1.000000000** and follow Weigh’s increments. The printed table and parsed JSON each give **$23.307500** per share, which rounds to **$23.31**, the same cent as the unrounded rebuild of **$23.307516202**. [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/CPB/CPB-20261130T210939Z-0f9d/workings/06-review-recompute.ps1)

The rebuild started with the recorded operating drivers, recalculated the valuation-date balance sheet and fiscal stubs, then rolled owner cash, debt and operating capital through ten periods. It independently calculated terminal reinvestment and value, checked each annual balance, and reproduced E’s **$7,225.85 million** of estimated recovery proceeds against **$9,139.00 million** of claims and expenses. The debt share remains **61.6321%**, estimated excess assets **$19.57 million**, and the diluted share count **299.956460 million**. The exact discount rate is **9.34%**, from Treasury’s **4.93%** November 30 ten-year par yield and Damodaran’s **4.41%** November 1 adjusted-payout premium. Sources were reopened November 30, 2026. [Campbell, FY2026 Form 10-K, balance sheets and Notes 5, 10, 14 and 16](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), [Campbell, 2026 proxy, October 1 share count](https://www.sec.gov/Archives/edgar/data/16732/000001673226000031/cpb-20261007.htm), [U.S. Treasury, November 30 Daily Treasury Par Yield Curve Rates, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, NYU Stern, November 1 implied equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

- **R1–R3.** The filing places the **$26 million** debt hedge in other liabilities. The signed seller tranches total **$140.037729 million**, and Campbell reports a tax effect on prior accretion. The earnings announcement specifies **November 2, 2026** for the quarter-end used in the elapsed stub. Each source supports the corresponding correction. [Campbell, FY2026 Form 10-K, Note 16](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), [Italian purchase agreement, §5.1(b)](https://www.sec.gov/Archives/edgar/data/16732/000119312525311905/d23938dex21.htm), [U.S. purchase agreement, §5.1(b)](https://www.sec.gov/Archives/edgar/data/16732/000119312525311905/d23938dex22.htm), [Campbell, FY2026 Q4 release, Items Impacting Earnings, note 4](https://www.sec.gov/Archives/edgar/data/16732/000001673226000020/exhibit991-q42026.htm), [Campbell, November 18 earnings announcement, opening paragraph](https://investor.thecampbellscompany.com/news-releases/news-release-details/campbells-company-report-first-quarter-fiscal-2027-results)
- **R4–R5.** The credit agreement supports the SBC addback for coverage and the **3.25×** threshold. The annual financing limits in C and F remain underwriting judgments for a covenant tested quarterly. The route disclosures support a local operating benefit in D without establishing the scale needed for a company-wide terminal return premium. D’s return on new capital remains **9.34%**. [Campbell, Five-Year Credit Agreement, §§1.01 and 5.08](https://www.sec.gov/Archives/edgar/data/16732/000119312524097732/d806817dex10.htm), [Campbell, FY2026 Form 10-K, Item 1 and Notes 8–9](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)
- **C1.** Campbell’s CFO identified a smaller vendor refund that could carry into FY2027, and the customs notice documents the recovery process. The **$1.3125 million** expected after-tax receipt remains a judgment. The rebuild places it once in period-1 owner cash for the going concerns and reproduces the **+$0.003882** weighted effect. [Campbell, FY2026 Q3 earnings Q&A, p. 6](https://investor.thecampbellscompany.com/static-files/8069c625-0d1a-45a8-9733-db64b7d00cb0#page=6), [U.S. Customs and Border Protection, October 5 Federal Register notice, refund process](https://www.govinfo.gov/content/pkg/FR-2026-10-05/html/2026-20228.htm)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Shelf Recovery | 0.25 | $34.91 |
| B | Cooking Resilience | 0.45 | $24.34 |
| C | Retailer Substitution | 0.20 | $11.34 |
| D | Snacks Pivot | 0.05 | $21.30 |
| E | Financial Restructuring | 0.03 | $0.00 |
| F | Sauce Supply Break | 0.02 | $14.70 |

**Weighted fair value — $23.31 per share**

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
  {"name": "Shelf Recovery", "probability": 0.25, "fair_value": 34.91},
  {"name": "Cooking Resilience", "probability": 0.45, "fair_value": 24.34},
  {"name": "Retailer Substitution", "probability": 0.20, "fair_value": 11.34},
  {"name": "Snacks Pivot", "probability": 0.05, "fair_value": 21.30},
  {"name": "Financial Restructuring", "probability": 0.03, "fair_value": 0.00},
  {"name": "Sauce Supply Break", "probability": 0.02, "fair_value": 14.70}
]
```