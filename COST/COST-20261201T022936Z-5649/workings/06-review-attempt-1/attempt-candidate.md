# 06 Review — Costco Wholesale Corporation (Nasdaq: COST)

The November 30, 2026 fair value is **$301.74 per diluted common share**. The independent rebuild reproduced all six outcome values, all four applied valuation effects and all 44 published sensitivity figures from refute and compare. No fixes were required.

## Recalculation

I rebuilt the forecasts from the original geographic sales, membership, cost and reinvestment drivers. I recomputed operating invested capital from the balance sheet each year, tied its change to cash reinvestment, and calculated borrowing, interest on opening debt and owner cash flow. The rebuild used period-end discounting from November 30, 2027 through November 30, 2036. It verified that each annual balance sheet balances and that each terminal reinvestment amount equals `(g / R) × P11 NOPAT`. The model used the **9.34%** discount rate, **444.364 million** diluted shares, **$3.293 billion** of estimated excess assets and a **26.6547%** financing share. All external sources below were reopened November 30, 2026. [Review calculation script](C:/Users/Dylan/projects/company-reports/COST/COST-20261201T022936Z-5649/workings/06-review-recompute.ps1), [U.S. Treasury, Daily Treasury Par Yield Curve, November 30 row, nominal 10-year yield of 4.93%](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1 adjusted-payout premium of 4.41%](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), [Costco, September 24 Form 8-K, Exhibit 99.1, fourth-quarter diluted share count](https://www.sec.gov/Archives/edgar/data/909832/000090983226000084/costex9918-k92426.htm)

The filed FY2026 baseline reconciled to **$303.154 billion** of revenue, **$11.685 billion** EBIT, **$9.226 billion** net income, **$2.674 billion** D&A, **$6.435 billion** cash capex and **$0.924 billion** SBC. The November bridge reproduced **$82.866 billion** of estimated revenue through the valuation date, **$4.650 billion** of estimated stub operating cash flow and **$1.948 billion** of estimated stub capex. P1 capex was **$7.679 billion**, comprising **$5.552 billion** remaining under the filed FY2027 plan and **$2.127 billion** estimated for the opening FY2028 stub. The excess-assets calculation recognizes the November 24 ex-dividend date and retains the model’s operating and foreign-access cash reserves. [Costco, FY2026 Form 10-K, Item 7, pp. 37, 39 and 41, and Notes 4–5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco, FY2026 Q1 Form 10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/909832/000090983225000169/cost-20251123.htm), [Costco, October Sales Results, first nine weeks](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Reports-October-Sales-Results/default.aspx), [OCC, memo 60200, p. 1, ex-distribution date](https://infomemo.theocc.com/infomemos?number=60200)

As a check on the valuation mechanics, W1’s rebuilt P11 NOPAT was **$15.911 billion**. Reinvesting **25%**, or **$3.978 billion**, and applying the financing rules gave **$12.264 billion** of P11 owner cash flow. The discounted terminal value was **$82.455 billion**, and the discounted ten-year owner cash flow was **$54.690 billion**. Including excess assets and dividing by diluted shares gives **$316.04**. For W6, **$44.089 billion** of estimated proceeds and **$48.120 billion** of claims and costs at the end of year five produced **−$5.80** per share before flooring and **$0.00** for common equity. [Review calculation script](C:/Users/Dylan/projects/company-reports/COST/COST-20261201T022936Z-5649/workings/06-review-recompute.ps1)

| ID | Refute published | Refute rebuilt | Compare published | Compare rebuilt |
|---|---:|---:|---:|---:|
| W1 | $316.23 | $316.23 | $316.04 | $316.04 |
| W2 | $322.30 | $322.30 | $322.09 | $322.09 |
| W3 | $326.29 | $326.29 | $326.10 | $326.10 |
| W4 | $237.04 | $237.04 | $236.90 | $236.90 |
| W5 | $192.67 | $192.67 | $192.53 | $192.53 |
| W6 | $0.00 | $0.00 | $0.00 | $0.00 |

## Prior findings verified

- **R1, +$1.19 per share weighted.** Note 5 places **$1.413 billion** of finance-lease assets within other long-term assets and reports finance-lease amortization and additions separately. The corrected forecast rolls those assets through additions and amortization and removes them from the balance scaled with revenue. [Costco, FY2026 Form 10-K, Note 5, pp. 53–54](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)
- **R2, +$0.84 per share weighted.** Note 1 identifies **$994 million** of acquisition goodwill, derived from the three geographic balances. With no acquisitions forecast, keeping goodwill fixed prevents organic growth from creating additional goodwill. The W6 asset realization excludes standalone proceeds from that carrying balance. The Sears filing illustrates how value from an operating business can instead be realized through a going-concern sale. W6’s recorded unfloored change from **−$5.49** to **−$5.80** reproduced. [Costco, FY2026 Form 10-K, Note 1, p. 46, Goodwill and Acquired Intangible Assets](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Sears Holdings, February 2019 Form 8-K, Item 2.01](https://www.sec.gov/Archives/edgar/data/1310067/000119312519041193/d704657d8k.htm)
- **R3, −$0.36 per share weighted.** Note 8 places **$635 million** of deferred tax assets and **$1.066 billion** of deferred tax liabilities in the long-term balances. Holding them fixed removes a separate tax-timing benefit from the forecast, which already applies **26%** for both book and cash tax. [Costco, FY2026 Form 10-K, Note 8, p. 59, deferred tax accounts](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)
- **C1, −$0.19 per share weighted.** Costco reports **$220 million** of capital expenditures included in liabilities alongside cash capex. The individual liability account is unspecified. Keeping the amount fixed at the aggregate level is consistent with the cash-capex forecast and removes an incremental funding credit tied to growth. [Costco, FY2026 Form 10-K, p. 41, supplemental noncash activities](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [World Market Atlas, Costco report, p. 14, working-capital footnote 1](https://world-market-atlas.eu/api/dcf-report?report=costco-2026-11-30)

All 21 prior change-log rows reconciled, including W6’s unfloored recovery. The six probabilities sum to **1.00** exactly and comply with weigh’s increments. Multiplying the probabilities by the values as printed gives **$301.7382**. The unrounded model gives **$301.7386183**. Both round to **$301.74**. The final JSON parsed as six objects with exactly the three required fields, and each object matched its table row.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Warehouse Compounding | 0.60 | $316.04 |
| W2 | International Replication | 0.20 | $322.09 |
| W3 | Retail Media | 0.05 | $326.10 |
| W4 | Membership Erosion | 0.10 | $236.90 |
| W5 | Cost Parity | 0.04 | $192.53 |
| W6 | Financial Distress | 0.01 | $0.00 |

**Weighted fair value — $301.74 per share**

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
  {"name": "Warehouse Compounding", "probability": 0.60, "fair_value": 316.04},
  {"name": "International Replication", "probability": 0.20, "fair_value": 322.09},
  {"name": "Retail Media", "probability": 0.05, "fair_value": 326.10},
  {"name": "Membership Erosion", "probability": 0.10, "fair_value": 236.90},
  {"name": "Cost Parity", "probability": 0.04, "fair_value": 192.53},
  {"name": "Financial Distress", "probability": 0.01, "fair_value": 0.00}
]
```