# Review | Bloom Energy Corporation (NYSE: BE)

The final probability-weighted fair value is **$54.68 per common share** as of November 30, 2026. The independent rebuild reproduced all five outcome values and all four sensitivities for A, B and D. The only correction is the issuer name in Compare finding C5.

## Recalculation and source checks

I rebuilt the outcomes from their operating and financing drivers, with annual cash flows ending November 30, 2027 through November 30, 2036. The rebuild reproduced trailing revenue of **$3,829.939 million**, trailing net income to common of **$518.306 million**, excess assets of **$2,217.379 million** and **309.524924 million** diluted shares. The November 30 Treasury yield of **4.93%** plus the November 1 implied equity risk premium of **4.41%** gives **9.34%**. The annual balance sheets reconciled and the base terminal reinvestment in each going concern equaled \((g/R)\times\text{NOPAT}\). Sources were reopened November 30, 2026. [Bloom Energy, Q3 2026 Form 10-Q, statements and Notes 8, 10 and 15](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), [Bloom Energy, FY2025 Form 10-K, pp. 82–88](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), [U.S. Treasury, November 30 daily par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, November 1 adjusted-payout premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [06-review-audit.ps1](/C:/Users/Dylan/projects/company-reports/BE/BE-20261130T211346Z-c6d8/workings/06-review-audit.ps1)

- **R1.** Bloom’s annual service renewal options and Ceres’ nonexclusive manufacturing license support using **9.34%** for A’s terminal return on new capital. Period-11 reinvestment recalculates from **$827.126 million** at 14% to **$1,239.803 million** at 9.34%. A reproduces at **$94.558825** per share, with a **−$3.199225** weighted effect at the Refute probabilities. [Bloom Energy, FY2025 Form 10-K, Note 2, Extended Maintenance Services](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), [Ceres, November 16 manufacturing license, license terms](https://www.ceres.tech/newsroom/news-and-insights/ceres-signs-european-sofc-manufacturing-licence/)
- **R2.** A’s operating margin rises from **24.6871%** in period 3 to **24.8409%** in period 4 before declining. With R1 applied, using period 4 for the pre-fade sensitivity reproduces the change from **$96.30 to $98.15**. [Model forecast drivers](/C:/Users/Dylan/projects/company-reports/BE/BE-20261130T211346Z-c6d8/workings/03-model-dcf.ps1)
- **R3.** The executed agreement permits the D&A and eligible noncash SBC addbacks used in D’s covenant estimate. D’s period-2 closing revolver draw recalculates to **$190.806 million**, with **$113.791 million** of owner funding required that period. D reproduces at **$21.964935** per share, with a **+$0.001545** weighted effect. [Bloom Energy, December 19, 2025 credit agreement, §§1.01 and 7.11](https://www.sec.gov/Archives/edgar/data/1664703/000162828025058618/bloomenergy-creditagreem.htm)
- **C1.** Quanta’s filing confirms **$367.002 million** of repeat purchases across California and Tennessee, payable according to contract and installation progress. The earlier Fremont deployment establishes the repeat relationship. The five-point transfer from B to A is supported by that procurement evidence. B reproduces at **$35.689655** per share, and the probability transfer adds **$2.943459** per share. [Quanta Computer, November 25 MOPS notice, items 1, 5, 6 and 10, reproduced by E.Sun Securities](https://m.esunsec.com.tw/news/instant-detail.aspx?id=%7BB6FB7697-3A27-4B36-B293-79D4B3AED0AD%7D), [Bloom Energy and Quanta Computer, November 7, 2024 partnership expansion, Fremont installation](https://www.bloomenergy.com/news/bloom-energy-and-quanta-computer-expand-partnership-to-power-ai-revolution/)

The Refute and Compare change logs reconcile to the rebuild. The final probabilities total **1.00** in increments of **0.05**. Using the prices as printed gives **$54.679000**, which rounds to **$54.68**. The final JSON parses as a bare array with exactly the three requested fields per outcome and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Repeat Deployments | 0.40 | $94.56 |
| B | Competitive Market | 0.35 | $35.69 |
| C | Financing Retrenchment | 0.15 | $21.77 |
| D | Input Shortfall | 0.05 | $21.96 |
| E | Creditor Restructuring | 0.05 | $0.00 |

**Weighted fair value: $54.68 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare finding C5 misnames the issuer, which is Bloom Energy Corporation. [Bloom Energy, Q3 Form 10-Q, cover and MD&A Financing Availability for Data Centers](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Repeat Deployments", "probability": 0.40, "fair_value": 94.56},
  {"name": "Competitive Market", "probability": 0.35, "fair_value": 35.69},
  {"name": "Financing Retrenchment", "probability": 0.15, "fair_value": 21.77},
  {"name": "Input Shortfall", "probability": 0.05, "fair_value": 21.96},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```