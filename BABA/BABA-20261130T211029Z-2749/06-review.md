# 06 Review — Alibaba Group Holding Limited

All five outcome values reproduced to the cent. Review corrected one source citation. No probabilities, values or schedules required a numerical fix.

I reran W1–W4 from their operating drivers, checked the November 2027 through November 2036 cash-flow dates and annual balances, and independently recalculated owner cash flow, discounting and terminal value at **9.34%**. I also recomputed W5’s recovery waterfall and checked the values against both prior outcome tables, the applicable change logs and the four sensitivities. All five probabilities follow Weigh’s prescribed increments and sum to **1.000000000**. The final JSON parsed and matched the table. [06-review-reconcile.ps1](<C:/Users/Dylan/projects/company-reports/BABA/BABA-20261130T211029Z-2749/workings/06-review-reconcile.ps1>)

- **R1** reproduces the fixed denominator of **2.437715352625 billion diluted ADS equivalents** and the unrounded weighted reduction of **$0.02570333 per ADS**. The denominator includes the full November grant as an estimate, subject to acceptance and vesting. [Alibaba, November 23, 2026 Form 6-K, Exhibit 99.1, grant terms and issuance](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130757/tm2630460d1_ex99-1.htm)
- **R2** reproduces **$482 million** of gross ZTO proceeds. Using proceeds as the carrying-value proxy and applying the same 75% inclusion factor to cash and securities leaves net excess assets at **$99.152 billion**. After R1 and R2, W5’s unfloored value is **−$9.72 per ADS**, and its floored recovery is **$0.00**. [Alibaba and affiliated holders, November 25, 2026 ZTO Schedule 13D/A, Item 5(c)](https://www.sec.gov/Archives/edgar/data/1677250/000110465926131769/xslSCHEDULE_13D_X02/primary_doc.xml)
- **R3** reproduces W2’s period-1 operating margin of **5.98538029%**, which displays as **5.99%**. Its valuation already used the precise figure. [06-review-reconcile.ps1](<C:/Users/Dylan/projects/company-reports/BABA/BABA-20261130T211029Z-2749/workings/06-review-reconcile.ps1>)
- **C1** is supported by the reopened government plan’s national compute dispatch and interconnection provisions. The plan supplies no quantified Alibaba-specific effect. The archived Morningstar note was inaccessible during this review. [CAC, November 26, 2026 publication of MIIT’s implementation plan, §III(2)](https://www.cac.gov.cn/2026-11/26/c_1797453575920530.htm)

Sources retrieved November 30, 2026.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Dual Franchises | 0.40 | $176.92 |
| W2 | Commerce Anchor | 0.35 | $112.15 |
| W3 | Cloud Pivot | 0.15 | $93.16 |
| W4 | Competitive Squeeze | 0.08 | $37.16 |
| W5 | Parent Restructuring | 0.02 | $0.00 |

**Weighted fair value — $126.97 per ADS.** The printed rows give $126.9673 before rounding. The unrounded model gives $126.9680208646.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Corrected the source location for Compare C1 to §III(2), which contains MIIT’s national compute dispatch and interconnection provisions. [CAC, November 26 implementation plan](https://www.cac.gov.cn/2026-11/26/c_1797453575920530.htm) | Confirmed, applied | +$0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Dual Franchises", "probability": 0.40, "fair_value": 176.92},
  {"name": "Commerce Anchor", "probability": 0.35, "fair_value": 112.15},
  {"name": "Cloud Pivot", "probability": 0.15, "fair_value": 93.16},
  {"name": "Competitive Squeeze", "probability": 0.08, "fair_value": 37.16},
  {"name": "Parent Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```