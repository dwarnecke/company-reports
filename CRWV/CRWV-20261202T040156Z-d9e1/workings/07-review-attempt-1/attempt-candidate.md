# 07 · Review · CoreWeave, Inc. (Nasdaq: CRWV)

**Final fair value is $32.70 per Class A share as of December 1, 2026.** The independent recomputation reproduced all four outcomes and all six applied Refute findings. Compare adopted no changes. The review found no errors requiring a fix.

## Independent recomputation

I rebuilt the cash flows from the recorded operating drivers without running the earlier valuation functions. The trailing baseline through September 2026 reproduced revenue of **$9.886 billion**, EBIT of **−$0.076 billion**, common net income of **−$2.527 billion**, D&A of **$5.250 billion**, and cash PP&E purchases of **$27.618 billion**. The December 2026 and January–November 2027 timing bridge reproduced P1 sales of **$26.367 billion in A, $26.717 billion in B and $24.940 billion in C**. [CoreWeave FY2025 Form 10-K, Statements of Operations and Cash Flows](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), [CoreWeave September 2026 Form 10-Q, Statements of Operations and Cash Flows](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave Q3 outlook presentation, p. 3](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf#page=3)

The December 1 Treasury yield of **5.06%** plus Damodaran’s adjusted-payout premium of **4.62%** gives \(r=9.68\%\). Repeated multiplication gives a P10 discount divisor of **2.519268275918**. Terminal reinvestment is **30.9917% of NOPAT** in each going concern. After discounting annual owner cash flows and terminal values and adding excess assets, the recomputed unfloored values were **−$49.59 for A, $163.48 for B and −$66.24 for C**. D’s P1 recovery assets of **$42.148 billion** less **$66.477 billion** of claims give **−$36.18 per share** before the common-equity floor. All four amounts match Refute. The annual cash-flow rows, balance-sheet checks and four sensitivities per outcome also reproduced. [U.S. Treasury, Data Center, Daily Treasury Par Yield Curve CMT Rates, December 1 row](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block), [Aswath Damodaran, Equity Risk Premiums, December 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text), [Stage 05 schedules and recovery](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261202T040156Z-d9e1/05-refute.md), [Independent PowerShell recomputation](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261202T040156Z-d9e1/workings/07-review-recompute.ps1)

## Applied findings checked

Public sources below were retrieved December 1, 2026, Central time. The filing and contract figures are sourced, and the effects per share are derived.

- **R1 · +$0.0532 weighted.** The filing identifies legally outstanding restricted stock awards and separately lists unvested units and other awards. Removing the duplicated million shares gives **613.125724 million** diluted equivalents. [CoreWeave September 2026 Form 10-Q, cover and Notes 4, 11 and 13](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)
- **R2 · +$0.6233 weighted.** The **$230 million** of capitalized interest and **$30.613 billion** of gross additions support the historical ratio used to estimate the P1–P9 overlap. The forecast deduction remains an estimate because future capitalization is undisclosed. [CoreWeave September 2026 Form 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave Q3 earnings presentation, capex reconciliation, slide 16](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Earnings-Presentation-Final.pdf#page=16)
- **R3 · −$0.3929 weighted.** Forge’s portability and the filed bare-metal agreement limit how much compute revenue the workflow barrier protects. The cited AWS benchmark measures average returns on segment assets, which leaves insufficient evidence for a 15% return on new terminal capital in B. The model’s return on new capital of **9.68%** and its explicit operating margin both reproduce. [CoreWeave, Forge launch, Registry](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Forge-Launches-Turning-the-AI-Loop-Production-Run-Into-a-Better-Model-and-Agent/default.aspx), [CoreWeave, OpenAI Master Services Agreement, Exhibit 10.1, §§1–2](https://www.sec.gov/Archives/edgar/data/1769628/000119312525216497/d17274dex101.htm), [Amazon FY2025 Form 10-K, Note 10, AWS operating income and assets](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm)
- **R4 · $0.0000 weighted.** The filing separates **$100 million** of ordinary other current liabilities from customer liabilities. Its reclassification adds **$75 million** to D’s modeled claims, with common still at the floor. [CoreWeave September 2026 Form 10-Q, balance sheet and Note 7](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)
- **R5 · −$0.2202 weighted.** The filing identifies **$618 million** of accrued interest. Classifying it as financing and settling it in P1 under the recorded timing assumption reproduces \(L=47.522/48.875\) and the reported value effect. [CoreWeave September 2026 Form 10-Q, Notes 7 and 10](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)
- **R6 · $0.0000 weighted.** The filing confirms **$63 million** in federal credits and **$13 million** in state credits. Separating them raises C’s unfloored value by **$0.00324 per share**, with common still at the floor. [CoreWeave FY2025 Form 10-K, Note 12, tax credit carryforwards](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm)

All 13 Refute change-log entries matched the recomputed before-and-after figures. The weights sum to **1.00 exactly** and each is a multiple of **0.05**, consistent with Weigh. Using the values as printed gives \(0.20 \times \$163.48 = \$32.696\), which rounds to **$32.70**. The JSON below parsed as a bare array with exactly the three required fields per outcome and matched the table. [Stage 02, Outcomes](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261202T040156Z-d9e1/02-weigh.md), [Stage 05, Change Log](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261202T040156Z-d9e1/05-refute.md), [Stage 06, Outcome Table and Change Log](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261202T040156Z-d9e1/06-compare.md)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Merchant Compute | 0.50 | $0.00 |
| B | Embedded Platform | 0.20 | $163.48 |
| C | Capacity Harvest | 0.15 | $0.00 |
| D | Credit Restructuring | 0.15 | $0.00 |

**Weighted fair value: $32.70 per share**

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
  {"name": "Merchant Compute", "probability": 0.50, "fair_value": 0.00},
  {"name": "Embedded Platform", "probability": 0.20, "fair_value": 163.48},
  {"name": "Capacity Harvest", "probability": 0.15, "fair_value": 0.00},
  {"name": "Credit Restructuring", "probability": 0.15, "fair_value": 0.00}
]
```