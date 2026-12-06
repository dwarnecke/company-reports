# Zoetis Inc. | Review | November 30, 2026

**The final fair value is $85.43 per NYSE common share.** The independent rebuild reproduced both applied findings and all five outcome values. No further corrections were needed.

## Applied findings reviewed

**R1, first-year sales mix.** The original formula used a blended December–November sales mix to estimate January–November gross profit, then added December gross profit separately. The corrected formula applies each sales group’s forecast margin only to its January–November sales. It adds **$487.23 million** of December gross profit, derived as one-third of the Q4 estimate. That estimate uses the **$9,270 million** FY2026 guidance midpoint, **$7,121 million** of nine-month revenue, the guided **29%** adjusted cost ratio, and **$2,001 million** of nine-month adjusted cost of sales. The one-third allocation is the model’s timing assumption. [Original model formula](/C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261130T211019Z-2aa5/workings/03-model-dcf.ps1:252), [Zoetis Q3 2026 earnings release, FY2026 guidance and nine-month reconciliation](https://www.sec.gov/Archives/edgar/data/1555280/000155528026000048/exhibit99q32026.htm), [Zoetis Q3 Form 10-Q, Note 4 revenue by major species](https://www.sec.gov/Archives/edgar/data/1555280/000155528026000050/zts-20260930.htm)

The rebuilt before-and-after values per share were **$109.354355 → $109.355961** for A, **$82.350813 → $82.352234** for B, **$57.711537 → $57.712479** for C, and **$69.668615 → $69.669768** for D. All four entries reconcile to Refute’s change log. The correction added **$0.001379356 per share** to the weighted value. In each case it flowed through the modeled 21% tax rate and one year of discounting, with the same first-year borrowing under both sales mixes. [Review rebuild](/C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261130T211019Z-2aa5/workings/06-review-recompute.ps1)

**C5, renal therapeutics and diagnostics.** Argus identifies a development-stage canine therapy and complementary diagnostics. Zoetis confirms the programs and describes how earlier diagnosis could expand the treated population. This supports the conditional route to paid adoption in A. The cited sources establish development and management expectations, with realized uptake and unit economics still prospective. Compare’s change-log entry reconciles at **0.30 → 0.30** and **$109.36 → $109.36**, with **+$0.00** effect on weighted value. [Argus, *Market Digest*, November 9, p. 10](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MD_100_20261109&feedID=1463&versionTag=48796MD#page=10), [Zoetis Innovation Webcast, December 2025, pp. 7 and 9–10](https://s203.q4cdn.com/620628704/files/doc_events/2025/Dec/02/ZTS_Innovation-Webcast-Transcript.pdf), [Zoetis Q3 2026 earnings call, pp. 5–6](https://s203.q4cdn.com/620628704/files/content_files/3Q2026-Zoetis-Earnings-Call-Transcript.pdf)

## Reconciliation

The aligned trailing baseline recomputes to **$9,380 million** of revenue and **$2,417 million** of GAAP net income from the filed nine months and recast December 2025 quarter. I rebuilt all 40 annual operating periods from the stated drivers. Every operating balance sheet balanced. Period 1 ends November 30, 2027, and the terminal value is discounted from November 30, 2036. The exact discount rate is **4.93% + 4.41% = 9.34%**. In B, for example, period-11 reinvestment is **$690.71 million**, or **20%** of **$3,453.54 million** in NOPAT. The resulting **$2,778.10 million** of owner cash flow gives a **$40,615.50 million** terminal value and **$16,630.34 million** of terminal present value. E’s independently derived **−$8.03** residual per share floors to **$0.00**. Sources were retrieved November 30, 2026. [Zoetis Q3 Form 10-Q, income statement and balance sheet](https://www.sec.gov/Archives/edgar/data/1555280/000155528026000050/zts-20260930.htm), [Zoetis recast supplement, p. 3](https://s203.q4cdn.com/620628704/files/doc_financials/2025/sr/Zoetis-Supplemental-Financial-Information.pdf), [U.S. Treasury, Daily Par Yield Curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, November 1 trailing adjusted-payout implied premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Review rebuild](/C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261130T211019Z-2aa5/workings/06-review-recompute.ps1)

The probabilities sum to **1.000000000** and meet Weigh’s increments. The printed per-share values produce **$85.426300** when weighted. The final JSON parsed as a bare array with the required three fields per outcome and matched the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Clinical Expansion | 0.30 | $109.36 |
| B | Portfolio Rotation | 0.50 | $82.35 |
| C | Channel Repricing | 0.15 | $57.71 |
| D | Safety Restriction | 0.04 | $69.67 |
| E | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value is $85.43 per share.**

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
  {"name": "Clinical Expansion", "probability": 0.30, "fair_value": 109.36},
  {"name": "Portfolio Rotation", "probability": 0.50, "fair_value": 82.35},
  {"name": "Channel Repricing", "probability": 0.15, "fair_value": 57.71},
  {"name": "Safety Restriction", "probability": 0.04, "fair_value": 69.67},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```