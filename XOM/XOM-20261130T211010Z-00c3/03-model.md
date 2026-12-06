**Constants — November 30, 2026 | \(r=0.0493+0.0441=0.0934\) exactly | Treasury nominal 10-year par yield 4.93% on November 30, 2026 | Damodaran U.S. implied ERP 4.41% on November 1, 2026, trailing 12 months with adjusted payout | 4.119876444 billion diluted XOM shares, research estimate | $7.677923 billion excess assets, derived | \(L=34.359/299.726=11.46347\%\) | USD billions except per-share values, percentages and stated operating units.** [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

## Outcome schedules

**Probability-weighted fair value is $104.68 per share.** The weigh-stage probabilities are carried forward unchanged. All sources were retrieved November 30, 2026. The schedules are derived from the inputs and judgments below. The [PowerShell model](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/workings/03-model-dcf.ps1) prints the full income, reinvestment and balance-sheet schedules, checks that each balance sheet balances, and discounts by repeated decimal multiplication.

### Opening bridge and period 1

Period 1 runs **December 1, 2026 through November 30, 2027**. It uses one-third of the standalone Q4 2026 estimate for December and eleven-twelfths of the FY2027 build for January through November. Later November-year periods also combine the preceding December and the current January–November. Period 10 ends November 30, 2036. Cash is discounted at each period end. The monthly splits assume an even run rate within the relevant source period. The cases share period 1 because their distinct operating effects emerge during subsequent investment and renewal cycles.

| Period 1 bridge | Estimated Q4 2026 | December 2026 | January–November 2027 | Period 1 |
|---|---:|---:|---:|---:|
| External sales | 114.03 | 38.01 | 352.20 | 390.21 |
| Cash gross contribution | 28.94 | 9.65 | 85.09 | 94.74 |
| D&A | 7.25 | 2.42 | 25.30 | 27.72 |
| Cash PP&E additions | 7.80 | 2.60 | 27.50 | 30.10 |
| Other net investment | 0.22 | 0.07 | 1.19 | 1.27 |

The Q4 build produces **$18.07 billion of EBIT** and **$13.60 billion of normalized net income to common**. Q3 filed sales were **$110.50 billion** and the comparable EBIT proxy was **$18.76 billion**. The Q4 build allows upstream volume to recover from Q3’s **4.496 million boe/d** to **4.76 million**, with Uaru contributing from November. Refining spreads ease, consistent with October market evidence, even as sales include elevated crude-price pass-through. Q4 cash PP&E of **$7.80 billion** plus **$0.224 billion** of other net investment takes modeled FY2026 cash capex to **$28.00 billion** on the guidance bridge, within the filed **$27–29 billion** range. FY2027 Brent falls to **$86** and the refining contribution per barrel falls further, consistent with the EIA supply-recovery case. The model carries no 2026 financial-reserve charge, sale gain, or hedge-timing gain or loss into recurring earnings. [ExxonMobil, Q3 2026 Form 10-Q, income statement, Upstream and Energy Products MD&A, and Cash Capital Expenditures](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm), [ExxonMobil, Uaru startup, operating announcement](https://corporate.exxonmobil.com/news/news-releases/2026/1116-exxonmobil-starts-production-at-uaru), [IEA, November 2026 Oil Market Report, Highlights](https://www.iea.org/reports/oil-market-report-november-2026), [EIA, November 2026 STEO, Global Oil Markets table](https://www.eia.gov/outlooks/steo/report/global_oil.php)

September cash of **$12.153 billion** rolls to estimated November 30 cash of **$17.043 billion** after **$8.150 billion** of October–November owner cash generation before new borrowing and **$3.260 billion** of estimated repurchases. The bridge holds gross debt flat and uses two-thirds of the Q4 build, including a **$0.600 billion** quarterly working-capital use and **$0.183 billion** of interest. No public October–November balance sheet establishes actual purchases, collateral settlements or debt movements. The **$1.07** dividend was payable December 10 to November 16 record holders. Its **$4.365 billion** estimated payable is reserved from opening cash for those holders, using the September basic share count. After reserving **$5.000 billion** of minimum operating cash, **$7.678 billion** remains for current common equity. No incremental trapped or restricted balance is identified in the September filing. [ExxonMobil, Q3 2026 Form 10-Q, cover, balance sheet, cash-flow statement and repurchase disclosures](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm), [ExxonMobil, Q3 2026 results, shareholder distributions and dividend record date](https://investor.exxonmobil.com/company-information/press-releases/detail/1213/exxonmobil-announces-third-quarter-2026-results), [ExxonMobil, FY2025 Form 10-K, Note 15, foreign remittances](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm)

### Annual schedule key

All amounts are USD billions, rounded for display. A slash-delimited cell lists the items in its column heading in order.

- **Segment sales** are Upstream / Energy Products / Chemical Products / Specialty Products / Corporate and Financing.
- **Operating income** is cash gross contribution / cash-equivalent overhead including SBC / D&A / EBIT / EBIT margin in percent. Gross contribution reflects purchased feedstock, direct production or conversion costs and operating duties. Overhead covers SG&A, R&D, SBC, exploration and non-service pension expense.
- **Income to common** is equity-affiliate income / interest / tax / noncontrolling income / net income to common. Equity-affiliate income is after tax.
- **Owner cash** is cash PP&E / working-capital investment / other net investment / net borrowing / owner cash flow. A negative working-capital number releases cash.
- **Closing operating balance** is net operating working capital / net PP&E / other net operating assets / financing debt / operating equity. Minimum operating cash is **$5.0 billion** in every row. Assets net of operating liabilities equal debt plus operating equity. November 30 opening balances in the same order are **10.186 / 297.322 / −11.866 / 34.359 / 266.283**, plus **5.000** of operating cash.

### A — Integrated Renewal | $110.59 per share

Commodity and refining normalization initially outweigh volume growth. Uaru, Whiptail, Longtail and Permian development then increase the share of lower-cost barrels. Mature-site optimization and moderate overhead growth support margins as production growth slows. The unfloored value is **$110.59**.

| Period | Segment sales | Total sales | Operating income | Income to common | Owner cash | Closing operating balance |
|---:|---|---:|---|---|---|---|
| 1 | 49.0/298.4/23.5/19.1/0.1 | 390.2 | 94.7/14.5/27.7/52.5/13.5 | 4.7/1.7/14.8/1.3/39.4 | 30.1/0.0/1.3/0.4/36.2 | 10.1/299.7/−10.6/34.8/269.5 |
| 2 | 47.1/276.1/23.3/19.2/0.1 | 365.7 | 88.7/14.7/28.2/45.8/12.5 | 5.0/1.7/12.8/1.1/35.0 | 30.5/−0.3/1.5/0.4/32.0 | 9.9/301.9/−9.1/35.2/272.5 |
| 3 | 47.6/270.5/23.9/19.7/0.1 | 361.8 | 89.6/15.0/28.9/45.7/12.6 | 5.2/1.8/12.8/1.1/35.2 | 31.4/0.3/1.7/0.5/31.2 | 10.1/304.4/−7.4/35.7/276.5 |
| 4 | 50.4/273.7/25.1/20.4/0.1 | 369.8 | 94.6/15.3/29.7/49.6/13.4 | 5.4/1.8/13.9/1.2/38.1 | 32.4/0.2/1.8/0.5/33.9 | 10.4/307.1/−5.5/36.2/280.7 |
| 5 | 52.4/277.3/26.1/21.2/0.1 | 377.2 | 98.2/15.6/30.5/52.1/13.8 | 5.6/1.8/14.6/1.3/39.9 | 33.0/0.2/1.9/0.5/35.9 | 10.6/309.5/−3.6/36.7/284.7 |
| 6 | 54.2/281.6/27.1/22.0/0.1 | 384.9 | 101.3/15.9/31.1/54.4/14.1 | 5.7/1.8/15.3/1.4/41.6 | 34.5/0.2/1.9/0.6/36.7 | 10.8/312.9/−1.7/37.4/289.6 |
| 7 | 55.8/285.2/28.0/22.7/0.1 | 391.8 | 104.1/16.2/31.6/56.2/14.4 | 5.8/1.9/15.8/1.4/43.0 | 36.0/0.2/2.0/0.8/37.2 | 11.0/317.3/0.3/38.1/295.4 |
| 8 | 57.4/289.1/28.8/23.4/0.1 | 398.8 | 106.7/16.5/32.2/58.0/14.5 | 6.0/1.9/16.3/1.4/44.3 | 37.6/0.2/2.0/0.9/37.5 | 11.2/322.7/2.3/39.0/302.1 |
| 9 | 58.9/293.0/29.7/24.1/0.1 | 405.8 | 109.3/16.8/32.8/59.6/14.7 | 6.1/2.0/16.8/1.5/45.5 | 39.3/0.2/2.1/1.0/37.8 | 11.4/329.1/4.4/40.0/309.9 |
| 10 | 60.6/297.8/30.6/24.8/0.1 | 413.9 | 112.1/17.1/33.4/61.6/14.9 | 6.2/2.0/17.4/1.5/46.9 | 41.0/0.2/2.1/1.1/38.2 | 11.6/336.7/6.5/41.1/318.6 |

### B — Carbon Network | $110.90 per share

Shared CO₂ transport and storage add sales and cash contribution. Connection and injection spending absorbs the early earnings. The discounted terminal contribution more than offsets that spending, so the network adds **$0.31 per share** relative to A. The unfloored value is **$110.90**.

| Period | Segment sales | Total sales | Operating income | Income to common | Owner cash | Closing operating balance |
|---:|---|---:|---|---|---|---|
| 1 | 49.0/298.4/23.5/19.1/0.1 | 390.2 | 94.7/14.5/27.7/52.5/13.5 | 4.7/1.7/14.8/1.3/39.4 | 30.1/0.0/1.3/0.4/36.2 | 10.1/299.7/−10.6/34.8/269.5 |
| 2 | 47.1/276.1/23.3/19.2/0.3 | 365.9 | 88.8/14.7/28.3/45.8/12.5 | 5.0/1.7/12.8/1.1/35.0 | 30.6/−0.3/1.5/0.4/31.9 | 9.9/302.0/−9.1/35.2/272.6 |
| 3 | 47.6/270.5/23.9/19.7/0.5 | 362.2 | 89.9/15.1/29.1/45.7/12.6 | 5.2/1.8/12.8/1.1/35.2 | 31.8/0.3/1.8/0.5/31.0 | 10.1/304.7/−7.3/35.7/276.9 |
| 4 | 50.4/273.7/25.1/20.4/0.7 | 370.4 | 94.9/15.4/29.9/49.6/13.4 | 5.4/1.8/13.9/1.2/38.1 | 32.9/0.2/2.0/0.6/33.4 | 10.4/307.8/−5.3/36.3/281.5 |
| 5 | 52.4/277.3/26.1/21.2/0.9 | 378.0 | 98.6/15.8/30.8/52.1/13.8 | 5.6/1.8/14.6/1.3/39.9 | 33.7/0.2/2.0/0.6/35.3 | 10.6/310.7/−3.3/36.9/286.0 |
| 6 | 54.2/281.6/27.1/22.0/1.3 | 386.1 | 101.9/16.1/31.4/54.5/14.1 | 5.7/1.8/15.3/1.4/41.7 | 35.1/0.2/2.1/0.7/36.3 | 10.8/314.4/−1.2/37.6/291.4 |
| 7 | 55.8/285.2/28.0/22.7/1.7 | 393.4 | 104.9/16.4/32.0/56.5/14.4 | 5.8/1.9/15.9/1.4/43.1 | 36.6/0.2/2.2/0.8/37.0 | 11.0/318.9/1.0/38.4/297.6 |
| 8 | 57.4/289.1/28.8/23.4/2.1 | 400.9 | 107.8/16.7/32.7/58.3/14.6 | 6.0/1.9/16.4/1.4/44.5 | 38.1/0.2/2.3/0.9/37.5 | 11.2/324.3/3.3/39.3/304.6 |
| 9 | 58.9/293.0/29.7/24.1/2.6 | 408.3 | 110.7/17.1/33.4/60.2/14.7 | 6.1/2.0/17.0/1.5/45.9 | 39.8/0.2/2.3/1.0/38.0 | 11.4/330.7/5.7/40.3/312.5 |
| 10 | 60.6/297.8/30.6/24.8/3.1 | 417.0 | 113.8/17.4/34.1/62.3/14.9 | 6.2/2.0/17.6/1.5/47.4 | 41.4/0.2/2.4/1.1/38.6 | 11.7/338.1/8.1/41.5/321.3 |

### C — Acreage Advantage Erodes | $92.66 per share

At common commodity prices, lower Permian recoveries reduce volume and contribution per boe. Slower development reduces cash PP&E and depletion. Those savings partly offset lost revenue and operating profit. The unfloored value is **$92.66**.

| Period | Segment sales | Total sales | Operating income | Income to common | Owner cash | Closing operating balance |
|---:|---|---:|---|---|---|---|
| 1 | 49.0/298.4/23.5/19.1/0.1 | 390.2 | 94.7/14.5/27.7/52.5/13.5 | 4.7/1.7/14.8/1.3/39.4 | 30.1/0.0/1.3/0.4/36.2 | 10.1/299.7/−10.6/34.8/269.5 |
| 2 | 46.3/276.1/23.3/19.2/0.1 | 365.0 | 86.9/14.7/28.1/44.1/12.1 | 5.0/1.7/12.3/1.1/33.9 | 30.0/−0.3/1.5/0.4/31.0 | 9.9/301.7/−9.1/35.1/272.3 |
| 3 | 46.1/270.5/23.9/19.7/0.1 | 360.3 | 85.8/15.0/28.6/42.2/11.7 | 5.2/1.8/11.8/1.0/32.8 | 30.6/0.2/1.8/0.5/29.2 | 10.1/303.7/−7.2/35.6/275.9 |
| 4 | 48.1/273.7/25.1/20.4/0.1 | 367.4 | 88.6/15.4/29.2/44.1/12.0 | 5.4/1.8/12.3/1.1/34.3 | 31.1/0.2/2.0/0.5/30.6 | 10.3/305.6/−5.2/36.1/279.6 |
| 5 | 49.2/277.3/26.1/21.2/0.1 | 374.0 | 90.0/15.7/29.8/44.6/11.9 | 5.6/1.8/12.5/1.1/34.8 | 31.2/0.2/2.1/0.4/31.5 | 10.5/307.0/−3.0/36.5/282.9 |
| 6 | 50.2/281.6/27.1/22.0/0.1 | 381.0 | 91.6/16.0/30.2/45.4/11.9 | 5.7/1.8/12.7/1.1/35.5 | 31.9/0.2/2.2/0.5/31.8 | 10.7/308.7/−0.8/37.0/286.6 |
| 7 | 51.0/285.2/28.0/22.7/0.1 | 387.0 | 92.8/16.3/30.6/45.9/11.9 | 5.8/1.8/12.9/1.1/35.9 | 32.7/0.2/2.3/0.5/31.8 | 10.8/310.9/1.5/37.5/290.6 |
| 8 | 51.7/289.1/28.8/23.4/0.1 | 393.1 | 93.8/16.6/31.0/46.2/11.8 | 6.0/1.9/12.9/1.1/36.2 | 33.5/0.2/2.3/0.6/31.8 | 11.0/313.4/3.8/38.1/295.1 |
| 9 | 52.3/293.0/29.7/24.1/0.1 | 399.2 | 94.8/16.9/31.4/46.5/11.6 | 6.1/1.9/13.0/1.2/36.5 | 34.4/0.2/2.4/0.6/31.6 | 11.2/316.4/6.2/38.7/300.0 |
| 10 | 53.1/297.8/30.6/24.8/0.1 | 406.4 | 96.0/17.3/31.9/46.9/11.5 | 6.2/1.9/13.1/1.2/36.9 | 35.3/0.2/2.5/0.7/31.5 | 11.4/319.8/8.7/39.4/305.4 |

### D — Concession Erosion | $92.05 per share

A lasting adverse change reduces XOM’s economic entitlement and recoverable cash margin at Stabroek. Development spending shifts to lower-return replacement barrels. The loss of the upstream advantage also reduces the return available on terminal reinvestment. The unfloored value is **$92.05**.

| Period | Segment sales | Total sales | Operating income | Income to common | Owner cash | Closing operating balance |
|---:|---|---:|---|---|---|---|
| 1 | 49.0/298.4/23.5/19.1/0.1 | 390.2 | 94.7/14.5/27.7/52.5/13.5 | 4.7/1.7/14.8/1.3/39.4 | 30.1/0.0/1.3/0.4/36.2 | 10.1/299.7/−10.6/34.8/269.5 |
| 2 | 46.4/276.1/23.3/19.2/0.1 | 365.0 | 87.0/14.7/28.1/44.1/12.1 | 4.9/1.7/12.4/1.1/33.8 | 30.2/−0.3/1.6/0.4/30.9 | 9.9/301.8/−9.0/35.2/272.4 |
| 3 | 46.3/270.5/23.9/19.7/0.1 | 360.4 | 86.0/15.1/28.7/42.2/11.7 | 5.1/1.8/11.8/1.0/32.7 | 30.8/0.2/1.9/0.5/28.9 | 10.1/303.9/−7.1/35.6/276.2 |
| 4 | 48.3/273.7/25.1/20.4/0.1 | 367.6 | 88.9/15.4/29.3/44.1/12.0 | 5.2/1.8/12.3/1.1/34.1 | 31.5/0.2/2.1/0.5/30.2 | 10.3/306.1/−5.0/36.2/280.2 |
| 5 | 49.5/277.3/26.1/21.2/0.1 | 374.3 | 90.4/15.7/30.0/44.6/11.9 | 5.3/1.8/12.5/1.1/34.6 | 31.7/0.2/2.2/0.5/30.9 | 10.5/307.8/−2.8/36.6/283.9 |
| 6 | 50.7/281.6/27.1/22.0/0.1 | 381.5 | 92.3/16.1/30.4/45.9/12.0 | 5.4/1.8/12.8/1.1/35.5 | 32.5/0.2/2.3/0.5/31.5 | 10.7/309.9/−0.5/37.2/287.9 |
| 7 | 51.8/285.2/28.0/22.7/0.1 | 387.8 | 94.0/16.4/30.9/46.7/12.0 | 5.5/1.9/13.1/1.2/36.1 | 33.3/0.2/2.3/0.6/31.8 | 10.9/312.2/1.8/37.7/292.2 |
| 8 | 52.8/289.1/28.8/23.4/0.1 | 394.2 | 95.5/16.7/31.4/47.4/12.0 | 5.6/1.9/13.3/1.2/36.7 | 34.1/0.2/2.4/0.6/32.0 | 11.0/315.0/4.2/38.3/296.9 |
| 9 | 53.7/293.0/29.7/24.1/0.1 | 400.6 | 97.0/17.0/31.9/48.1/12.0 | 5.7/1.9/13.5/1.2/37.2 | 35.1/0.2/2.4/0.7/32.1 | 11.2/318.2/6.6/39.0/302.0 |
| 10 | 54.8/297.8/30.6/24.8/0.1 | 408.1 | 98.6/17.3/32.4/48.9/12.0 | 5.8/1.9/13.7/1.2/37.9 | 36.0/0.2/2.4/0.7/32.3 | 11.4/321.9/9.0/39.7/307.6 |

### E — Integration Advantage Erodes | $97.68 per share

Connected refining and chemical units lose throughput and unit contribution. Cash closure costs accumulate before the footprint shrinks. The consolidated margin recovers after period 5 because Upstream continues to grow and low-margin fuel sales account for less of total revenue. Absolute period-10 EBIT remains **$9.0 billion** below A. The unfloored value is **$97.68**.

| Period | Segment sales | Total sales | Operating income | Income to common | Owner cash | Closing operating balance |
|---:|---|---:|---|---|---|---|
| 1 | 49.0/298.4/23.5/19.1/0.1 | 390.2 | 94.7/14.5/27.7/52.5/13.5 | 4.7/1.7/14.8/1.3/39.4 | 30.1/0.0/1.3/0.4/36.2 | 10.1/299.7/−10.6/34.8/269.5 |
| 2 | 47.1/271.0/22.9/19.2/0.1 | 360.3 | 87.1/14.8/28.2/44.2/12.3 | 5.0/1.7/12.4/1.1/33.9 | 30.3/−0.4/1.7/0.4/30.9 | 9.7/301.8/−8.9/35.2/272.5 |
| 3 | 47.6/260.1/23.1/19.7/0.1 | 350.6 | 86.4/15.1/28.9/42.4/12.1 | 5.2/1.8/11.9/1.1/32.9 | 31.1/0.1/2.3/0.5/28.9 | 9.8/304.1/−6.6/35.7/276.6 |
| 4 | 50.4/257.9/23.8/20.4/0.1 | 352.6 | 89.7/15.5/29.6/44.6/12.6 | 5.4/1.8/12.5/1.1/34.7 | 31.9/0.1/2.6/0.6/30.2 | 9.9/306.4/−4.0/36.3/281.0 |
| 5 | 52.4/255.8/24.4/21.2/0.1 | 354.0 | 91.6/15.8/30.4/45.4/12.8 | 5.6/1.8/12.7/1.1/35.4 | 32.3/0.0/3.0/0.6/31.0 | 9.9/308.4/−1.0/36.8/285.4 |
| 6 | 54.2/255.9/25.0/22.0/0.1 | 357.2 | 94.0/16.0/30.8/47.2/13.2 | 5.7/1.8/13.2/1.2/36.6 | 32.8/0.1/2.9/0.6/32.2 | 10.0/310.4/1.9/37.4/289.9 |
| 7 | 55.8/255.5/25.6/22.7/0.1 | 359.7 | 96.1/16.3/31.2/48.6/13.5 | 5.8/1.9/13.6/1.2/37.7 | 33.3/0.1/2.8/0.6/33.3 | 10.1/312.5/4.7/38.0/294.3 |
| 8 | 57.4/255.1/26.1/23.4/0.1 | 362.1 | 98.0/16.5/31.7/49.9/13.8 | 6.0/1.9/14.0/1.2/38.7 | 34.0/0.1/2.7/0.6/34.2 | 10.1/314.9/7.4/38.6/298.8 |
| 9 | 58.9/254.6/26.7/24.1/0.1 | 364.4 | 100.0/16.7/32.1/51.1/14.0 | 6.1/1.9/14.3/1.3/39.7 | 34.9/0.1/2.6/0.6/34.9 | 10.2/317.6/10.0/39.2/303.6 |
| 10 | 60.6/254.9/27.2/24.8/0.1 | 367.6 | 102.1/16.9/32.6/52.6/14.3 | 6.2/2.0/14.8/1.3/40.8 | 35.8/0.1/2.5/0.7/35.7 | 10.3/320.8/12.5/39.9/308.7 |

### F — Creditor Restructuring | $0.00 per share

The middle case uses a period-5 workout. Recovery is estimated from the latest asset stocks rolled through the opening bridge, then stressed for a forced sale. Cash is included in the waterfall. The case has no separate excess-asset addback.

| Waterfall | USD billions |
|---|---:|
| Estimated realizable assets | 200.28 |
| Recognized and structurally senior claims | (189.83) |
| Additional claims in the distress case | (35.00) |
| Process and realization costs | (8.00) |
| Unfloored common residual at workout | **(32.56)** |
| Unfloored present value per share | **$(5.06)** |
| Floored present value per share | **$0.00** |

Asset recoveries are judgment haircuts of **75%** of receivables, **60%** of inventory, **33%** of PP&E, **40%** of investments and advances, and **10%** of other assets. Claims include financing debt, operating payables and obligations, the prior dividend payable and the book noncontrolling interest as a proxy for structural claims at subsidiaries. Deferred tax liabilities recover at **50%** of book in the waterfall. The added **$35 billion** is a conditional distress assumption incremental to booked liabilities. These inputs are stress marks, with no asset sale appraisal available. Chesapeake’s confirmed plan extinguished old shares without distribution and illustrates the recovery mechanism. [ExxonMobil, Q3 2026 Form 10-Q, consolidated balance sheet and Note 7](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm), [Chesapeake Energy, February 2021 Form 8-K, plan effectiveness and securities cancellation](https://www.sec.gov/Archives/edgar/data/895126/000089512621000033/chk-20210209.htm)

### Terminal and present-value bridge

NOPAT is EBIT after operating tax plus after-tax equity-affiliate income, less the operating share attributable to noncontrolling owners. Period-11 net income deducts after-tax interest on period-10 closing debt. Period-11 net investment is \(g/R\) times NOPAT. Period-11 owner cash subtracts that investment and adds \(L\) times the investment. Terminal value is period-11 owner cash divided by \(r-g\). Present values use the same \(r\) and the November 30, 2026 starting date.

| ID | P10 sales growth | \(g\) | \(r\) | \(R\) | P11 NOPAT reinvested | P11 NOPAT | P11 net income | P11 net investment | P11 borrowing | P11 owner cash | Terminal value | PV periods 1–10 | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2.01% | 2.25% | 9.34% | 11.00% | 20.45% | 49.52 | 47.98 | 10.13 | 1.16 | 39.01 | 550.21 | 222.65 | 225.29 |
| B | 2.12% | 2.25% | 9.34% | 11.00% | 20.45% | 50.03 | 48.47 | 10.23 | 1.17 | 39.41 | 555.89 | 221.60 | 227.61 |
| C | 1.80% | 1.75% | 9.34% | 11.00% | 15.91% | 39.03 | 37.56 | 6.21 | 0.71 | 32.06 | 422.36 | 201.13 | 172.94 |
| D | 1.88% | 1.50% | 9.34% | 9.34% | 16.06% | 39.90 | 38.42 | 6.41 | 0.73 | 32.74 | 417.63 | 200.57 | 171.00 |
| E | 0.88% | 1.50% | 9.34% | 11.00% | 13.64% | 42.89 | 41.39 | 5.85 | 0.67 | 36.22 | 461.93 | 205.60 | 189.14 |

## Material assumptions and evidence

**1. Sales and gross contribution, A–E.** FY2025 sourced sales anchors for Upstream, Energy, Chemical and Specialty were **39.389 / 244.451 / 22.209 / 17.771**, at volumes of **4.736 million boe/d, 5.593 million b/d, 21.303 million tonnes and 7.791 million tonnes**, respectively. Upstream sales use the volume ratio times a **78% crude / 22% gas** price index against **$65.18/bbl and $4.28/Mcf**. Energy uses the fuel sales volume ratio and **70% Brent pass-through** against FY2025 Brent of **$69**. Chemical and Specialty use tonnes times selling-price indices. The weights and pass-through are judgments because segment mix and customer pricing terms are undisclosed. Corporate retains **$0.085 billion** of base annual external sales and adds the differentiated CCS stream in B. [ExxonMobil, FY2025 Form 10-K, Item 2 realized prices, Note 3 external sales and Product Solutions operating statistics](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [EIA, November 2026 STEO, Global Oil Markets table, FY2025 Brent](https://www.eia.gov/outlooks/steo/report/global_oil.php)

Upstream cash gross contribution starts at a judgment **$28/boe** on the FY2025 price basis. That anchor and the FY2025 reference prices rise with **2%** annual inflation. Incremental capture is **$0.47/boe per $1/bbl** of crude above the indexed reference and **$1.70/boe per $1/Mcf** of gas above its indexed reference. A further per-boe uplift captures the mix and cost changes shown below. Energy uses cash contribution per barrel sold, while Chemical and Specialty use cash contribution per tonne. These are modeled contribution measures before overhead, D&A and income tax. FY2025 consolidated EBIT of **$33.538 billion** and D&A of **$25.993 billion**, plus filed SG&A, R&D, exploration and non-service pension expense, imply a **$73.294 billion** comparable gross anchor. FY2025, FY2024 and FY2023 EBIT margins on this basis were approximately **10.4%, 11.7% and 13.1%**. The higher mature A margin requires better upstream mix, unit productivity and integrated downstream yields. The model credits the incremental mix and unit changes below and treats management’s cumulative cost-savings target as a cross-check. [ExxonMobil, FY2025 Form 10-K, consolidated income statement, Item 6, Note 3 and operating results](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [ExxonMobil, Q3 2026 Form 10-Q, Structural Cost Savings and segment bridges](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm), [ExxonMobil, December 2025 Corporate Plan, portfolio and cost-savings discussion](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation)

The following are judgment inputs for A and the common starting point for B–E. Each forecast margin follows from those sales and contribution inputs and the overhead and D&A schedule below. Chemical and Specialty volume rates are annualized in the Q4 row.

| Fiscal input period | Volume U/E/C/S | Realized crude / gas / Brent | Chemical / Specialty price index | Upstream uplift per boe | Energy / Chemical / Specialty cash contribution per unit |
|---|---|---|---|---:|---|
| Q4 2026 | 4.76/5.72/19.80/7.25 | 98/4.60/110 | 1.14/1.17 | 0.60 | 13.80/185/735 |
| 2027 | 4.93/5.72/20.90/7.62 | 79/4.55/86 | 1.08/1.10 | 0.70 | 9.90/171/675 |
| 2028 | 5.10/5.74/21.50/7.78 | 73/4.48/78 | 1.04/1.08 | 1.10 | 8.80/182/675 |
| 2029 | 5.30/5.77/22.10/7.94 | 71/4.52/76 | 1.04/1.09 | 1.50 | 8.80/190/688 |
| 2030 | 5.55/5.80/22.80/8.10 | 72/4.58/77 | 1.06/1.11 | 1.80 | 9.00/197/700 |
| 2031 | 5.68/5.82/23.30/8.27 | 73/4.65/78 | 1.08/1.13 | 2.00 | 9.10/202/712 |
| 2032 | 5.77/5.84/23.70/8.42 | 74/4.74/79 | 1.10/1.15 | 2.10 | 9.23/206/723 |
| 2033 | 5.85/5.85/24.00/8.54 | 75.40/4.83/80.50 | 1.12/1.17 | 2.15 | 9.35/210/735 |
| 2034 | 5.90/5.85/24.30/8.65 | 76.80/4.93/82 | 1.14/1.19 | 2.19 | 9.48/214/747 |
| 2035 | 5.94/5.85/24.60/8.76 | 78.30/5.03/83.50 | 1.16/1.21 | 2.22 | 9.61/218/760 |
| 2036 | 5.98/5.85/24.90/8.87 | 79.80/5.13/85.10 | 1.18/1.23 | 2.25 | 9.74/222/773 |

2027–2029 spread compression and lower crude realizations explain the decline in EBIT margin despite volume gains. The 2030–2031 improvement assumes the sanctioned Guyana developments and growing Permian output overcome decline elsewhere. ExxonMobil’s own 2030 plan targets **5.5 million boe/d**, close to the model’s **5.55** for that fiscal year. Growth slows after 2031 as sanctioned developments mature. Energy volume flattens and per-unit contribution rises modestly in nominal dollars. Chemical and Specialty improvement assumes steady utilization, feedstock advantages and a richer product mix within competitive markets. The model gives Longtail onshore gas commercialization no separate revenue stream. [ExxonMobil, December 2025 Corporate Plan, Upstream targets](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation), [ExxonMobil, November 2026 Longtail FID, project schedule and gas option](https://corporate.exxonmobil.com/news/news-releases/2026/1112-exxonmobil-advances-next-phase-of-guyana-development-with-longtail), [IEA, *Oil 2025*, petrochemical feedstocks and refining capacity](https://www.iea.org/reports/oil-2025/executive-summary)

**2. Overhead, affiliate income and reinvestment, A–E.** Forecast SG&A excludes the separately charged SBC and R&D lines. The overhead path allows slower growth than sales after the initial normalization. FY2025 filed SG&A was **$11.128 billion**, expensed R&D **$1.228 billion**, and equity-award amortization **$0.812 billion**. Forecast SBC is an economic expense throughout. Research’s cash PP&E baseline was **$21.919 / $24.306 / $28.358 billion** in FY2023–FY2025 and **$27.625 billion** trailing. Forecast capital expenditure includes maintenance and organic replacement. Other net investment covers net affiliate funding and retention and other long-term operating cash investment. Historical gross advances and collections can be lumpy, so the model uses positive normalized net amounts alongside the existing and expanding equity-affiliate contribution. Large M&A and separate asset-sale receipts are omitted. [ExxonMobil, FY2025 Form 10-K, income and cash-flow statements, Notes 8, 9, 18 and 20](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [ExxonMobil, Q3 2026 Form 10-Q, cash flows and cash-capex reconciliation](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm)

| Fiscal input period | SG&A / R&D / SBC / other operating overhead | D&A / cash PP&E before fade | After-tax affiliate income / other net investment | NWC / sales |
|---|---|---|---|---:|
| Q4 2026 | 2.70/0.32/0.28/0.32 | 7.25/7.80 | 1.18/0.224 | Opening bridge uses 0.600 cash use |
| 2027 | 10.90/1.30/1.05/1.28 | 27.60/30.00 | 4.70/1.30 | 2.6% |
| 2028 | 11.00/1.34/1.08/1.30 | 28.30/30.50 | 5.00/1.50 | 2.7% |
| 2029 | 11.20/1.38/1.11/1.32 | 29.00/31.50 | 5.20/1.75 | 2.8% |
| 2030 | 11.40/1.42/1.14/1.34 | 29.80/32.50 | 5.45/1.85 | 2.8% |
| 2031 | 11.60/1.46/1.17/1.36 | 30.60/33.00 | 5.60/1.90 | 2.8% |
| 2032 | 11.80/1.50/1.20/1.39 | 31.10/33.70 | 5.72/1.95 | 2.8% |
| 2033 | 12.00/1.54/1.23/1.42 | 31.70/34.40 | 5.85/2.00 | 2.8% |
| 2034 | 12.20/1.58/1.26/1.45 | 32.30/35.10 | 5.98/2.04 | 2.8% |
| 2035 | 12.40/1.62/1.30/1.48 | 32.90/35.90 | 6.11/2.08 | 2.8% |
| 2036 | 12.60/1.66/1.34/1.51 | 33.50/36.70 | 6.24/2.12 | 2.8% |

**3. Outcome changes from A.** The model interpolates linearly from zero in FY2027 to the FY2031 changes and from there to FY2036. These are judgments conditional on the scenario, not point predictions.

| ID | FY2031 and FY2036 changes from A, respectively | Evidence |
|---|---|---|
| B | **14 / 45 million** injected tonnes, at blended fees **$59 / $68 per tonne** and direct cash costs **$28 / $30**. Incremental SG&A **0.09 / 0.20**, R&D **0.10 / 0.14**, D&A **0.24 / 0.63**, pre-fade PP&E **0.72 / 0.95**, and other investment **0.15 / 0.30**. | Nucor, CF Industries and NG3 establish the existing customer base. Rose illustrates permitted storage capacity. Reaching the modeled volume requires multiple projects and connections beyond the current network. Neither XOM nor the Occidental–CF Industries comparable discloses a transferable fee or unit-cost benchmark. The fee is a judgment for a blend of transport, storage and selected capture services, and the model adds no separate 45Q receipt. [ExxonMobil, Nucor and Rose operating update](https://corporate.exxonmobil.com/what-we-do/delivering-industrial-solutions/carbon-capture-and-storage/lower-carbon-steel-and-permanent-storage-ccs-expands-across-the-gulf-coast), [Occidental, Blue Point storage agreement](https://www.oxy.com/news/news-releases/1pointfive-signs-25-year-sequestration-agreement-with-cf-industries/), [IRS, Form 8933 instructions, eligibility and reporting](https://www.irs.gov/instructions/i8933) |
| C | Volume **−0.35 / −0.75 million boe/d**, upstream contribution **−$2.10 / −$3.30 per boe**, D&A **−0.75 / −1.60**, pre-fade PP&E **−1.80 / −3.70**, other investment **+0.25 / +0.35**, SG&A **+0.12 / +0.18**. | Depletion of the lowest-cost locations and wider adoption of long laterals narrow XOM’s relative advantage. EOG provides a comparable operator that directs capital to the most attractive remaining plays. The model uses a cash penalty to represent poorer recovery per drilling dollar. [EIA, *Longer wells boost Permian crude oil and natural gas production*, operator and lateral discussion](https://www.eia.gov/Todayinenergy/detail.php?id=67984), [EOG, Q3 2026 Form 10-Q, exploration and development expenditures](https://www.sec.gov/Archives/edgar/data/821189/000082118926000227/eog-20260930.htm) |
| D | Economic volumes **−0.32 / −0.58 million boe/d**, upstream contribution **−$2.10 / −$3.00 per boe**, D&A **−0.55 / −1.10**, pre-fade PP&E **−1.25 / −2.80**, replacement-portfolio affiliate income **−0.25 / −0.45**, other investment **+0.35 / +0.30**, SG&A **+0.18 / +0.24**. | The volume haircut represents economic entitlement rather than a physical production forecast. The contribution haircut represents worse cash terms or unrecoverable expenses on retained production. The affiliate-income change is a lower return elsewhere on redeployed capital. Guyana’s current licence and fiscal clarification support the existing position and leave this as a low-probability adverse path. [Guyana Ministry of Natural Resources, Longtail licence](https://dpi.gov.gy/press-release-gog-approves-eight-petroleum-production-licence-longtail-petroleum-production-licence/), [November 16 profit-oil and cost-bank clarification](https://dpi.gov.gy/press-statement-ministry-clarifies-claims-about-guyanas-oil-share-following-longtail-approval/), [Stabroek cost audit update](https://dpi.gov.gy/update-on-status-of-stabroek-block-cost-recovery-and-verification-of-profit-oil-audits/) |
| E | Energy sales **−0.46 / −0.85 million b/d** and Chemical sales **−1.60 / −2.75 million tonnes**. Unit contributions fall **$2.10 / $2.90 per barrel** and **$34 / $50 per tonne**, respectively. D&A **−0.18 / −0.85**, pre-fade PP&E **−0.65 / −2.15**, other investment **+1.10 / +0.35** including liability cash settlements **0.80 / 0.20**, SG&A **+0.25 / −0.15**. | Both linked units lose utilization and fixed-cost absorption. Valero’s Benicia disclosures establish the distinction between impairment and subsequent closure cash payments. LyondellBasell’s Houston exit shows the mechanism in the Gulf Coast market. These precedents support the cost categories. The extent of XOM’s site losses is a judgment. [Valero, Q3 2026 Form 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1035002/000162828026067679/vlo-20260930.htm), [LyondellBasell, Houston refinery sale announcement, operating history](https://www.lyondellbasell.com/en/who-we-are/updates-events/corporate--financial-news/lyondellbasell-agrees-to-sell-former-refinery-site-in-houston) |

**4. Taxes, A–E.** The federal statutory rate is **21%**. FY2025/FY2024/FY2023 effective GAAP rates were **27.88%/28.26%/29.23%**, and cash taxes divided by filed pretax income were **28.02%/27.20%/29.31%**. Removing after-tax equity-affiliate income from the earnings denominator gives book-tax rates of **31.78%/32.36%/33.25%** on the remaining earnings. Nine-month 2026 was lower, around **28%** on that adjusted basis. I use **28%** in the Q4 bridge, **29%** on consolidated operating income for all forecast years, and a **25%** marginal interest tax shield. The operating rate assumes a larger share of incremental earnings from the U.S. and lower-tax production than in the older baseline. The FY2025 deferred tax asset for loss carryforwards was **$4.740 billion**, with **$2.649 billion** of valuation allowances against deferred tax assets in total. Jurisdiction, timing and realizability limit allocation of those benefits. Forecast cash tax equals normalized tax expense, net of the modeled shield, with no separate carryforward or credit release added. Noncontrolling interests absorb **3.5%** of consolidated after-tax operating earnings, a judgment informed by filed NCI income. [ExxonMobil, FY2025 Form 10-K, income statement and Note 15, statutory bridge, cash taxes and deferred tax assets](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [ExxonMobil, Q3 2026 Form 10-Q, nine-month income statement](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm)

**5. Operating balance sheet and financing, A–E.** Latest reported debt of **$34.250 billion** is supplemented by **$0.109 billion** of affiliate finance leases, using the latest separately disclosed FY2025 balance as a September proxy. Finance leases in notes payable and long-term debt are already included. Operating leases and related right-of-use assets are operating. Pensions, deferred taxes, retirement obligations, trade and tax payables, retained contingent liabilities and remaining affiliate obligations are operating. Commercial paper is financing. Trade payables and operating obligations follow the assets or activity they support. Affiliate investments and advances remain operating assets because their income is included. The quarterly investment disclosure leaves no independently identifiable pool of excess securities for a separate addback. [ExxonMobil, Q3 2026 Form 10-Q, balance sheet and Notes 4, 6 and 7](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm), [ExxonMobil, FY2025 Form 10-K, Notes 8–13](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm)

September operating capital of **$299.726 billion** reconciles from **$5.000 billion** of operating cash, **$9.786 billion** of operating NWC, **$296.955 billion** of PP&E and **negative $12.015 billion** of other net operating assets. The balance rolls PP&E by capex less D&A, sets NWC at the stated sales ratio, and adds other investment to noncurrent operating assets. E’s settlement component reduces the associated operating liabilities instead. Gross noncash current assets are displayed in the script at **23% of sales**, with operating current liabilities derived as the difference between that line and NWC. The gross split is a presentation judgment with no effect on owner cash. Operating equity adds net income and subtracts owner cash as a distribution or adds the funding of a shortfall. Shares stay fixed and SBC is retained in cash economics.  

Interest is **5.00%** of opening debt, a normalized refinancing judgment near the nominal Treasury rate and above some legacy coupons. The September 2076 floating note priced at compounded SOFR less **0.45 percentage points** and illustrates access to financing, with a different tenor and pricing convention. Annual net borrowing is \(L\) times cash PP&E less D&A plus working-capital investment and other net investment. A–E retain ordinary market access and debt is refinanced. The F waterfall applies when that assumption fails. Earnings exclude interest from excess cash and assets are added once at the valuation date. [ExxonMobil, Q3 2026 Form 10-Q, balance sheet and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm), [ExxonMobil, September 2026 prospectus supplement, Description of Notes, Interest on the Notes](https://www.sec.gov/Archives/edgar/data/2115436/000119312526401391/d137820d424b2.htm)

**6. Sustainable returns and sensitivity method.** XOM’s reported FY2025/FY2024/FY2023 ROCE was **9.30%/12.70%/15.00%**. Using modeled common NOPAT conventions and the company’s disclosed average capital gives historical operating ROIC proxies of **8.84%/11.34%/14.07%**, respectively. Those are returns on existing capital. The **11.00%** return on new capital is a judgment supported by XOM’s own range and Chevron’s **10.1% in 2024** and **11.9% in 2023**, with Chevron’s **6.6% in 2025** showing the weaker-year comparison. D uses \(R=r\). Its surviving Gulf Coast moat is concentrated in a subset of downstream economics, and the replacement upstream mix carries too little demonstrated protection to lift the consolidated marginal return. [ExxonMobil, FY2025 Form 10-K, Frequently Used Terms, ROCE reconciliation and Item 2 segment returns](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [Chevron, FY2025 Form 10-K, Return on Average Capital Employed](https://www.sec.gov/Archives/edgar/data/93410/000009341026000078/cvx-20251231.htm)

Terminal nominal growth of **2.25%/2.25%/1.75%/1.50%/1.50%** for A–E reflects moderate mature-market pricing, limited real volume growth, and the loss of a productive asset or cost advantage in C–E. The Federal Reserve’s **2%** long-run inflation objective anchors the nominal scale. Period-10 sales growth is within one percentage point of \(g\) in each case. Gross PP&E spending fades after period 5 to the replacement and growth requirement implied by \(g/R\). Period-10 **cash PP&E/D&A/NWC as percentages of sales** are **9.91/8.08/2.80** in A, **9.93/8.17/2.80** in B, **8.69/7.84/2.80** in C, **8.83/7.93/2.80** in D and **9.74/8.87/2.80** in E. The higher gross capital ratios in A and B pay for maintaining the productive footprint and new capacity. C and D fund a smaller development program, while E retains a high D&A-to-sales ratio because reduction in traded-product revenue precedes retirement of the related capital base. [Federal Reserve, Statement on Longer-Run Goals, inflation paragraph](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf), [ExxonMobil, FY2025 Form 10-K, oil-and-gas development costs and Note 9](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm)

The rate sensitivities use **8.34%** and **10.34%** for every discount period and the terminal denominator. D’s terminal \(R\) moves with \(r\); the explicit operating schedules are held fixed. The no-new-borrowing sensitivity keeps refinancing of opening debt and sets incremental borrowing to zero. The pre-fade test freezes period-5 EBIT margin, capex/sales, D&A/sales and NWC/sales through period 11. Period-11 net investment in that test follows the frozen ratios, which implies its own reinvestment return. The ratio sets in that order are **13.80/8.74/8.10/2.80%** for A, **13.78/8.91/8.14/2.80%** for B, **11.91/8.34/7.97/2.80%** for C, **11.93/8.48/8.01/2.80%** for D and **12.84/9.13/8.58/2.80%** for E.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| A | 14.88% | Guyana and Permian mix, normal refining spreads, selective yield improvement and modest overhead growth. | Stabroek production rights and the integrated Gulf Coast footprint. | 11.00% | XOM operating ROIC proxy 11.34% in FY2024. Chevron ROCE 10.1% in FY2024 and 11.9% in FY2023. |
| B | 14.95% | A’s portfolio plus modest net CCS contribution after connection costs and depreciation. | Stabroek and Gulf Coast integration, with a regional CCS network where permits and contracts endure. | 11.00% | Same integrated benchmark as A. CCS project-level returns remain undisclosed. |
| C | 11.54% | Reduced well productivity and fewer high-return Permian barrels. Guyana and integrated downstream limit erosion. | Stabroek and Gulf Coast integration. | 11.00% | XOM reported Upstream ROCE of 10.2% and 14.2% in FY2025 and FY2024, supported by higher non-U.S. returns. Chevron mid-cycle benchmark as in A. |
| D | 11.99% | Smaller economic entitlement at Stabroek, with continued downstream integration and lower-return replacement. | Gulf Coast integration survives. Its contribution is insufficient to support a consolidated premium in this path. | 9.34% | None at \(r\). |
| E | 14.30% | Lower downstream unit margins and volumes, with a higher share of consolidated profit from the surviving upstream portfolio. | Stabroek rights and the continuing Permian cost position. | 11.00% | XOM reported non-U.S. Upstream ROCE of 17.7% and 20.3% in FY2025 and FY2024. Chevron mid-cycle benchmark as in A. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $128.20 | $97.32 | $108.48 | $112.80 |
| B | $128.66 | $97.52 | $108.74 | $111.44 |
| C | $105.86 | $82.51 | $91.33 | $97.14 |
| D | $103.80 | $82.68 | $90.69 | $94.26 |
| E | $111.74 | $86.81 | $96.38 | $93.11 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Renewal | 0.60 | $110.59 |
| B | Carbon Network | 0.10 | $110.90 |
| C | Acreage Advantage Erodes | 0.15 | $92.66 |
| D | Concession Erosion | 0.06 | $92.05 |
| E | Integration Advantage Erodes | 0.08 | $97.68 |
| F | Creditor Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$104.68** |