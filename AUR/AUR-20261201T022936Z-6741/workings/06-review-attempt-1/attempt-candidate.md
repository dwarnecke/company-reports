# Aurora Innovation — Review

**Final fair value is $1.65 per Nasdaq Class A share as of November 30, 2026.** The independent rebuild reproduced all four values from Refute and Compare, and all applicable sensitivities. No further corrections were required. [Stage 04 Refute](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T022936Z-6741/04-refute.md), [Stage 05 Compare](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T022936Z-6741/05-compare.md), [06-review-reconcile.ps1](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T022936Z-6741/workings/06-review-reconcile.ps1).

### Applied findings verified

- **R1 — November share withholding.** The three Forms 4 report 54,412, 41,698 and 70,281 shares withheld at a filed settlement value of $3.84 per share. This gives a $638,941.44 obligation and reduces the estimated diluted count by 166,391 shares. After the estimated October–November cash use, the verified withholding leaves **$866.694392 million** of opening unrestricted liquidity, **$781.694392 million** of excess assets and **2,164.453609 million** diluted shares. The adjustment covers the three disclosed settlements. Its reproduced weighted effect is **−$0.00005287 per share**. [Maday Form 4, Table I and footnote 1](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001978942-26-000012/wk-form4_1795558399.html), [Webb Form 4, Table I and footnote 1](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001931633-26-000010/wk-form4_1795558189.html), [Fisher Form 4, Table I and footnote 1](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001609637-26-000010/wk-form4_1795558036.html), [Aurora Q3 2026 Form 10-Q, balance sheet and financing cash flows](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), [Aurora Q3 2026 Shareholder Letter, p. 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm).
- **R2 — Post-period-10 federal tax savings.** Section 172 supports carrying forward the admitted post-2017 losses and applying the 80% taxable-income limit. The rebuilt remaining modeled federal pools produce **$198.113298 million** of present value in B over six years and **$57.943214 million** in C over 23 years. A has exhausted its pool. The tax benefits are finite, and their realizability remains subject to taxable income and ownership-change limits. The reproduced weighted effect is **+$0.03700023 per share**. [26 U.S.C. §172(a) and (b)(1)(A)](https://www.govinfo.gov/content/pkg/USCODE-2023-title26/html/USCODE-2023-title26-subtitleA-chap1-subchapB-partVI-sec172.htm), [Aurora FY2025 Form 10-K, Item 1A and Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).
- **R3 and R4 — Amortization timing and citations.** The filing supports the Q2 2025 in-service date, estimated ten-year life and revenue-based amortization. Using seven months of period 9 through June 2035 reproduces amortization of **$82.81 million, $80.29 million and $68.90 million** in A, B and C. The book expense and cash-flow add-back offset in every year. FY2025 Notes 8, 11 and 12 contain the lease, tax and purchase-commitment disclosures, respectively. Both findings have zero valuation effect. [Aurora FY2025 Form 10-K, Item 8, Notes 2, 8, 11 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).

### Recalculation and output checks

I rebuilt periods 1–10 from the operating drivers, checked every annual operating balance sheet and reconciled period-11 reinvestment to `g/R × NOPAT`. Discounting at the recorded **9.55%** gave explicit cash-flow PVs of **$2,188.15 million, −$1,857.60 million and −$1,055.87 million** for A, B and C. Their normalized terminal PVs were **$9,555.23 million, $2,124.62 million and $269.96 million**. Including excess assets and the finite tax savings reproduces **$5.78671, $0.57604 and $0.02482 per share**. D’s November 30, 2028 recovery is **−$13.30561 million** before the floor, or **−$11.08690 million** discounted to the valuation date, reproducing **$0.00000 per share**. Sources were reopened November 30, 2026, U.S. Central time. [U.S. Treasury, November 30 Daily Treasury Par Yield Curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, December 1 adjusted-payout observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [06-review-reconcile.ps1](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T022936Z-6741/workings/06-review-reconcile.ps1).

The four probabilities sum exactly to **1.00** in increments of **0.05**. Refute’s four value-changing entries reconcile to its change log. Compare adopted no changes. The unrounded weighted value is **$1.6532576271**. The cent-denominated values printed below give **$1.6545** before rounding, which also rounds to **$1.65**. The JSON parses as a bare four-object array with exactly the required fields and matches the printed table. [Stage 02 Weigh, Outcomes](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T022936Z-6741/02-weigh.md), [Stage 04 Refute, Change log](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T022936Z-6741/04-refute.md), [Stage 05 Compare, Change log](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T022936Z-6741/05-compare.md).

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Platform | 0.25 | $5.79 |
| B | Competitive Supplier | 0.35 | $0.58 |
| C | Corridor Specialist | 0.20 | $0.02 |
| D | Distressed Resolution | 0.20 | $0.00 |

**Weighted fair value — $1.65 per share**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Durable Platform", "probability": 0.25, "fair_value": 5.79},
  {"name": "Competitive Supplier", "probability": 0.35, "fair_value": 0.58},
  {"name": "Corridor Specialist", "probability": 0.20, "fair_value": 0.02},
  {"name": "Distressed Resolution", "probability": 0.20, "fair_value": 0.00}
]
```