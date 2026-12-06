# Tencent Music Entertainment Group | 06 Review

The November 30, 2026 fair value is **$13.25 per NYSE TME ADS**. The independent rebuild reproduced Refute’s valuation changes, Compare’s final values, and all four sensitivities for each going concern. No Review fixes were needed.

## Independent recomputation

I rebuilt A, B and C from the recorded revenue, cost, reinvestment and financing drivers. The trailing baseline reproduced **$5,172.34 million in revenue**, **$1,487.37 million in core operating profit** and **$1,340.66 million in common net income**, derived from filed RMB34,410 million, RMB9,895 million and RMB8,919 million, respectively. The opening bridge includes **$177.41 million** of estimated October–November owner cash flow and yields **$8,393.37 million** of net excess assets. P1 includes **$458.96 million** of forecast December 2026 revenue and the January–November 2027 forecast. I used the recorded **RMB6.6527 per USD** and **1,579.933851 million diluted ADSs**, derived from 3,159,867,702 diluted ordinary shares at two shares per ADS. Sources were retrieved November 30, 2026. [TME FY2025 Form 20-F, cover and pp. F-4 and F-10](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME Q3 2026 Form 6-K, Exhibit 99.1, financial statements](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [Review calculation script](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/workings/06-review-recompute.ps1)

The discount rate is **9.34%**, from Treasury’s November 30 ten-year par yield of **4.93%** and Damodaran’s November 1 adjusted-payout implied premium of **4.41%**. Period-end discounting reproduced a P10 discount divisor of **2.44225325**. Every operating balance sheet balanced. P11 net investment reconciled to both `(g / R) × NOPAT` and the P10 operating ratios. The rebuilt values were **$15.38460229** for A, **$17.64756900** for B and **$9.70358981** for C. D’s P3 recovery reproduced **−$0.28701505 per ADS** before the equity floor, yielding **$0.00**. Each result matches Refute and Compare at their reported precision. [U.S. Treasury Daily Par Yield Curve, November 30 row, 10-Year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran Online, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Refute](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/04-refute.md), [Compare](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/05-compare.md)

## Applied findings checked

- **R1** fixed the P6–P9 capex interpolation. The original code used each year’s margin to recalculate the endpoint. Using the actual P10 margin reproduced the **+$0.000201** weighted effect per ADS. [Original model, capex fade calculation](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/workings/03-model-dcf.ps1:217)
- **R2** applied the shared Q4 cost and reinvestment rates to December 2026. The original code used scenario-year rates for the whole of P1. Recalculating December gross profit, operating expenses, capex and D&A reproduced the **+$0.001572** weighted effect per ADS. The prior Q4 filing and the latest management remarks support the context for the shared Q4 estimate. [Original model, P1 cost calculation](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/workings/03-model-dcf.ps1:200), [TME FY2025 results, Q4 income statement](https://www.sec.gov/Archives/edgar/data/1744676/000095010326003848/dp243494_ex9901.htm), [TME Q3 2026 prepared remarks, CFO review](https://filecache.investorroom.com/mr5irasia_tencent_tc/221/download/TME%20Transcript%203Q26.pdf#page=8)
- **R3** reduced B’s return on new capital from **13.50% to 12.50%**. SAMR identifies separate markets and rights requirements for music and spoken audio. Its restrictions on exclusivity, creator distribution and car-platform tying remain in force unless SAMR approves their removal. The evidence supports retaining the common music-franchise return while removing the additional audio premium. Recomputing B’s capex fade and terminal investment reproduced the **−$0.007852** weighted effect per ADS. [SAMR Ximalaya decision, §§ III–VI](https://www.samr.gov.cn/fldes/tzgg/ftj/art/2026/art_871d4600a487446587a93e044216a5e5.html)
- **R4** corrected the citation for the **14.27%** U.S. Entertainment return-on-capital benchmark. The figure appears in Damodaran’s January 2026 *Margins and ROC* table. The citation correction had **$0.00** effect. [Damodaran, Margins and ROC, Entertainment row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html)
- **C8** added the JOOX chart launch as a distribution prospect within A–C. TME’s November 27 release confirms the launch on its existing overseas service and supplies no incremental earnings or cash-flow estimate. The driver review and change log reproduce a **$0.00** weighted effect. [TME, November 27 JOOX launch release](https://www.prnewswire.com/apac/news-releases/spotlighting-trends-in-chinese-language-music-tme-uni-chart-is-now-on-joox-302951438.html), [TME FY2025 Form 20-F, Item 4.B, JOOX](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm)

All ten prior change-log rows matched the recalculated before and after values at printed precision. Probabilities sum to **1.00** exactly in **0.05** steps. The printed values give `0.50 × 15.38 + 0.15 × 17.65 + 0.30 × 9.70 + 0.05 × 0.00 = 13.2475`, which rounds to **$13.25**. The full-precision calculation gives **$13.25051344**, also **$13.25** to the cent. The final JSON parsed and matched all four table entries. [Weigh](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/02-weigh.md), [Review calculation script](C:/Users/Dylan/projects/company-reports/TME/TME-20261130T211030Z-b8dc/workings/06-review-recompute.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Music Retention | 0.50 | $15.38 |
| B | Audio Integration | 0.15 | $17.65 |
| C | Competitive Erosion | 0.30 | $9.70 |
| D | Forced Restructuring | 0.05 | $0.00 |

**Weighted fair value is $13.25 per ADS.**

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
  {"name": "Music Retention", "probability": 0.50, "fair_value": 15.38},
  {"name": "Audio Integration", "probability": 0.15, "fair_value": 17.65},
  {"name": "Competitive Erosion", "probability": 0.30, "fair_value": 9.70},
  {"name": "Forced Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```