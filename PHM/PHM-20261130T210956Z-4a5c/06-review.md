# 06 Review | PulteGroup, Inc. (NYSE PHM)

The review verified **$125.89 per diluted share as of November 30, 2026**. The audit found no errors requiring a correction.

I rebuilt the baseline, opening balance and forecast from the filed line items and recorded drivers. The rebuild reproduced trailing revenue of **$15,976.123 million**, estimated excess cash of **$918.619 million**, and the **2,900** December closings that enter period 1. The discount rate reconciles to **9.34%**, using the November 30 Treasury yield of **4.93%** and Damodaran’s November 1 implied premium of **4.41%**. All annual operating balance sheets balanced, and the terminal calculations used `(g / R) × NOPAT` for reinvestment. The rebuilt values were **$153.886582**, **$113.146303**, **$122.491524** and **$0.00** for A through D. D’s calculated recovery was **−$1.052274** per share before the equity floor. External sources were reopened November 30, 2026. [Review audit script](C:/Users/Dylan/projects/company-reports/PHM/PHM-20261130T210956Z-4a5c/workings/06-review-outcome-audit.ps1), [PulteGroup FY2025 Form 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup September 2026 Form 10-Q, statements and Note 4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [U.S. Treasury, November 30 daily par yield curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, November 1 implied premium, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

- **R1 and R2 reproduced.** Keeping repayments in the no-new-borrowing test gives **$150.23**, **$110.49** and **$120.11** for A, B and C. Holding ratios at each outcome’s pre-fade period gives **$159.28**, **$114.70** and **$122.49**. The before and after amounts match Refute’s change log. Both findings affect sensitivities only. [Model sensitivity calls](C:/Users/Dylan/projects/company-reports/PHM/PHM-20261130T210956Z-4a5c/workings/03-model-dcf.ps1:399), [Model ratio-hold calculation](C:/Users/Dylan/projects/company-reports/PHM/PHM-20261130T210956Z-4a5c/workings/03-model-dcf.ps1:258), [Refute change log](C:/Users/Dylan/projects/company-reports/PHM/PHM-20261130T210956Z-4a5c/04-refute.md:92)
- **R3 and C1 are supported by management’s remarks.** The CFO attributed the **11%** active-adult order increase to community-count growth. The CEO described roughly **60%** build-to-order sales by year-end 2027 as a target. Both findings qualify the operating evidence and reproduce a **$0.00** effect on weighted value. HousingWire’s article was inaccessible on reopening. The company’s remarks establish the target directly, and the 10-Q supplies the speculative inventory counts. [PulteGroup October 22 call, CFO prepared remarks](https://stockanalysis.com/stocks/phm/transcripts/712426-q3-2026/), [PulteGroup October 22 call, CEO response to Matthew Bouley](https://www.fool.com/earnings/call-transcripts/2026/10/22/pulte-phm-q3-2026-earnings-call-transcript/), [PulteGroup September 2026 Form 10-Q, Item 2, “Homes in production”](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

The probabilities sum to **1.000000000** and meet Weigh’s increments. Weighting the printed prices gives **$125.893200**. Weighting the full-precision rebuild gives **$125.890092**. Both round to **$125.89**. The JSON below parsed as a bare array and matched every outcome name, probability and value in the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Del Webb Premium | 0.35 | $153.89 |
| B | Competitive Builder | 0.55 | $113.15 |
| C | Contracted Lot Model | 0.08 | $122.49 |
| D | Credit Restructuring | 0.02 | $0.00 |

**Weighted fair value** **$125.89 per share**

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
  {"name": "Del Webb Premium", "probability": 0.35, "fair_value": 153.89},
  {"name": "Competitive Builder", "probability": 0.55, "fair_value": 113.15},
  {"name": "Contracted Lot Model", "probability": 0.08, "fair_value": 122.49},
  {"name": "Credit Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```