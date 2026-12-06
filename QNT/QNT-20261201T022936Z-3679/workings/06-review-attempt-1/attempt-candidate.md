# 06 Review — Quantinuum Inc. (Nasdaq: QNT)

The November 30, 2026 valuation passes review at **$3.39 per Class A share**. I corrected one rounding error in the Research Franchise sensitivity. The correction has no effect on the weighted fair value.

## Recalculation

I rebuilt the four going-concern outcomes from their original operating drivers and independently checked the Capital Failure recovery. All five values reproduce the Refute and Compare tables to four decimals. In outcome order, the recomputed values are **$10.8791, $0.0975, $3.1617, $4.7043 and $0.0160**. All 40 annual operating balance sheets balance. The rebuild uses 269.220709 million diluted Class A equivalents, $1,751.877 million of estimated excess cash, and a 9.55% discount rate. The first cash flow is dated November 30, 2027, and the period-10 discount factor is 0.4016762751. [Review workings](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T022936Z-3679/workings/06-review-valuation.ps1) · [Quantinuum September 2026 Form 10-Q, cover, balance sheet, cash flows and Notes 7, 11 and 16](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) · [U.S. Treasury, November 30 daily par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Damodaran, December 1-labeled implied U.S. premium, available November 30 local time](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

I reopened the sources for all three applied Refute findings on November 30, 2026. Their weighted effects and all eight change-log entries reproduce. Compare applied no outcome changes. [Refute](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T022936Z-3679/04-refute.md) · [Compare](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T022936Z-3679/05-compare.md)

- **R1, −$0.306454 per share.** RIKEN operates both Quantinuum and IBM systems, and NVIDIA’s filing describes a third-party manufacturing model. Those sources support removing the extrapolated return premium on Quantinuum’s owned fleet. At `R = 9.55%`, the W1 terminal reinvestment and the related capex fade reproduce. [RIKEN, *Quantum computer and supercomputer powers combine*, system installations](https://www.riken.jp/en/news_pubs/research_news/rr/20260106_1/index.html) · [NVIDIA FY2026 Form 10-K, Item 1 and manufacturing risks](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)
- **R2, +$0.001844 per share.** HMRC’s allowance of up to £5 million applies before the 50% restriction on remaining profit. The ECB’s November 30 USD and GBP reference rates reproduce the $6.524135 million allowance used in the forecast. [HMRC, trading-loss carryforward restrictions](https://www.gov.uk/guidance/corporation-tax-calculating-and-claiming-a-loss) · [ECB, November 30 reference rates, USD and GBP rows](https://www.ecb.europa.eu/stats/exchange/eurofxref/shared/pdf/2026/11/20261130.pdf#page=1)
- **R3, +$0.048461 per share.** The prospectus reports deferred tax assets principally related to UK losses without expiration. Under the model’s taxable-profit assumptions and jurisdictional limits, the remaining pools generate finite savings after period 10. The rebuild discounts those savings separately from normalized terminal value. [Quantinuum final prospectus, Note 15, deferred tax assets and valuation allowance](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm) · [HMRC, carried-forward trading losses](https://www.gov.uk/guidance/corporation-tax-calculating-and-claiming-a-loss) · [IRS, net operating loss deduction limits](https://www.irs.gov/newsroom/tax-cuts-and-jobs-act-a-comparison-for-large-businesses-and-international-taxpayers)

The probabilities sum to exactly 1.00, use 0.05 increments, and match Weigh. The printed cent values give **$3.3930** before rounding, and the full-precision values give **$3.39294623**. Both round to $3.39. The JSON parses as a five-object array with the requested fields and matches the table. [Weigh](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T022936Z-3679/02-weigh.md) · [Review workings](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T022936Z-3679/workings/06-review-valuation.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Protected Platform | 0.15 | $10.88 |
| W2 | Competitive Compute | 0.25 | $0.10 |
| W3 | Research Franchise | 0.40 | $3.16 |
| W4 | Software Pivot | 0.10 | $4.70 |
| W5 | Capital Failure | 0.10 | $0.02 |

**Weighted fair value per share** **$3.39**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute printed W3’s base-plus-100-bp sensitivity as $3.2016, while its recomputed value of $3.201549633668 rounds directly to $3.2015. [Refute sensitivities](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T022936Z-3679/04-refute.md) · [Review workings](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261201T022936Z-3679/workings/06-review-valuation.ps1) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W3 | $3.1265 | $3.2015 | $3.1576 | $2.6516 |

```json
[
  {"name": "Protected Platform", "probability": 0.15, "fair_value": 10.88},
  {"name": "Competitive Compute", "probability": 0.25, "fair_value": 0.10},
  {"name": "Research Franchise", "probability": 0.40, "fair_value": 3.16},
  {"name": "Software Pivot", "probability": 0.10, "fair_value": 4.70},
  {"name": "Capital Failure", "probability": 0.10, "fair_value": 0.02}
]
```