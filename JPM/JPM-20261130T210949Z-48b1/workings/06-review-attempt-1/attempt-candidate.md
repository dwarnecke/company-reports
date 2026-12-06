## JPMorgan Chase valuation review

The reviewed fair value is **$339.51 per share as of November 30, 2026**. The seven printed outcome values and probabilities produce a weighted sum of **$339.505300**. Compare’s **$339.50** headline used unrounded outcome values, which sum to $339.50364210. V1 corrects the headline to the total implied by the printed table. [Compare outcome table](/C:/Users/Dylan/projects/company-reports/JPM/JPM-20261130T210949Z-48b1/05-compare.md) · [Review calculations](/C:/Users/Dylan/projects/company-reports/JPM/JPM-20261130T210949Z-48b1/workings/06-review-valuation.ps1)

I rebuilt A–E under the original model, R1 and C1, and rebuilt G from its CIB revenue, expense and capital drivers. The checks covered the November opening bridge, period-end cash flows, opening-debt interest, terminal reinvestment at \(g/R\) times NOPAT, and discounting at **9.34%**. The reruns reproduced the individual values to the cent and the earlier weighted effects. The probabilities total **1.00** within \(10^{-9}\) and satisfy weigh’s increments. Every earlier outcome change reconciles to its log, and the final JSON parses and matches the table. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, Equity Risk Premiums, November 1 adjusted-payout entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Review calculations](/C:/Users/Dylan/projects/company-reports/JPM/JPM-20261130T210949Z-48b1/workings/06-review-valuation.ps1)

### Applied findings verified

Sources were reopened November 30, 2026. Monetary figures below are in USD billions, except weighted effects per share.

- **R1, preferred dividends.** Filed series counts and declared amounts reproduce **$0.140450120** of scheduled settlements against September payables and **$0.286823144** of new declarations payable after November. The rebuilt November common equity is **$362.005660185**, and the weighted effect is **−$0.03739947 per share**. [JPMorgan Chase, 3Q26 Form 10-Q, Note 17](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm) · [August 14 declaration](https://www.jpmorganchase.com/ir/news/2026/jpmc-declares-preferred-stock-dividends-8-14) · [September 15 declaration](https://www.jpmorganchase.com/ir/news/2026/jpmc-declares-preferred-stock-dividends-9-15) · [October 15 declaration](https://www.jpmorganchase.com/ir/news/2026/jpmc-declares-preferred-stock-dividends-10-15) · [November 13 declaration](https://www.jpmorganchase.com/ir/news/2026/jpmc-declares-preferred-stock-dividends-11-13)
- **C1, Markets seasonality.** The filed quarter pairs reproduce the **92.1176%** median Q4-to-Q3 ratio and the **$9.506538462** Q4 Markets forecast. Barnum described a normal seasonal decline as the base assumption. Dimon separately expected a different seasonal pattern and gave no magnitude. The reported history and Barnum’s stated base support the modeled assumption. The rebuilt P1 owner cash flow is **$57.423224**, and the weighted effect is **−$0.31689408 per share**. [JPMorgan Chase, 3Q26 Earnings Transcript, PDF p. 18](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf#page=18) · [3Q24 earnings supplement, CIB table](https://www.sec.gov/Archives/edgar/data/19617/000001961724000555/a3q24erfex992supplement.htm) · [4Q24 earnings supplement, CIB table](https://www.sec.gov/Archives/edgar/data/19617/000001961725000040/a4q24erfex992supplement.htm) · [4Q25 earnings exhibits, CIB results](https://jpmorganchaseco.gcs-web.com/node/838396/html)
- **C2, wholesale payments migration.** The OCC’s final rule and Circle’s filed network activity and enterprise integrations support a distinct prospect of losing wholesale mandates. The **0.05** probability remains a judgment about sustained loss of JPMorgan client economics. G’s recomputed value is **$330.36281645 per share**. Transferring 0.05 from A to G lowers the weighted value by **$1.07413546 per share**. [OCC, GENIUS Act final rule, scope and effective date](https://www.occ.gov/news-issuances/bulletins/2026/bulletin-2026-50.html) · [Circle, 3Q26 Form 8-K Exhibit 99.1, payments infrastructure and enterprise integrations](https://www.sec.gov/Archives/edgar/data/1876042/000187604226000309/finalq3epr-110326.htm) · [S&P Global Market Intelligence, The Race to Build the Stablecoin Bank, institutional payment flows](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/02/the-race-to-build-the-stablecoin-bank)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Franchise Compounds | 0.55 | $351.85 |
| B | Settlement Network | 0.09 | $363.37 |
| C | Deposit Disintermediation | 0.15 | $324.73 |
| D | Wholesale Retrenchment | 0.10 | $312.81 |
| E | Wealth Unbundling | 0.05 | $335.52 |
| F | Parent Resolution | 0.01 | $0.00 |
| G | Wholesale Payments Migration | 0.05 | $330.36 |

**Weighted fair value $339.51 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s weighted headline used unrounded DCF values, while its printed outcome rows sum to $339.505300 and require a displayed total of $339.51. [Compare outcome table](/C:/Users/Dylan/projects/company-reports/JPM/JPM-20261130T210949Z-48b1/05-compare.md) · [Review calculation](/C:/Users/Dylan/projects/company-reports/JPM/JPM-20261130T210949Z-48b1/workings/06-review-valuation.ps1) | Confirmed, applied | +$0.01 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Franchise Compounds", "probability": 0.55, "fair_value": 351.85},
  {"name": "Settlement Network", "probability": 0.09, "fair_value": 363.37},
  {"name": "Deposit Disintermediation", "probability": 0.15, "fair_value": 324.73},
  {"name": "Wholesale Retrenchment", "probability": 0.10, "fair_value": 312.81},
  {"name": "Wealth Unbundling", "probability": 0.05, "fair_value": 335.52},
  {"name": "Parent Resolution", "probability": 0.01, "fair_value": 0.00},
  {"name": "Wholesale Payments Migration", "probability": 0.05, "fair_value": 330.36}
]
```