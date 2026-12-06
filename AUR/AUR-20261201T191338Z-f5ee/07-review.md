# Aurora Innovation (AUR) — Review

**The December 1, 2026 probability-weighted fair value is $0.58 per Class A share.** The independent rebuild reproduced every outcome value, all four applied Refute effects, all twelve published sensitivities, and the six Refute change-log entries. Compare made no changes. Review found no errors requiring a fix. [PowerShell verification](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T191338Z-f5ee/workings/07-review-verify.ps1)

## Recalculation

I rebuilt revenue from active trucks, miles and fees, then applied the expense, tax and reinvestment drivers. P1 includes the **$1 million** December 2026 revenue stub and eleven months of 2027 operations. The opening bridge reproduces **$767.33 million** in excess cash, **$3,571 million** in estimated federal net operating losses and **$248 million** in filed research credits. I kept the original **9.55%** hurdle and **2,172.45957575 million** diluted Class A-equivalent shares. Cash flows are discounted from each period end. [Aurora, Q3 2026 shareholder letter, pp. 12 and 14–16](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm), [Aurora, September 2026 Form 10-Q, cover, balance sheet and Notes 6–10](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), [Aurora, FY2025 Form 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [November 30 Treasury par-yield observation](https://fedgazette.com/10-year-treasury-yield/#chart), [Damodaran, December 1 adjusted-payout premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

The rebuilt P1 revenues were **$105.73 million, $75.63 million and $45.74 million** for A, B and C. Terminal net reinvestment, calculated as \((g/R)\times\mathrm{NOPAT}\), was **$467.97 million, $38.25 million and $8.03 million**, respectively. The resulting unfloored per-share values were **$2.905556, −$1.178446 and −$0.352211**. D’s **−$15 million** P2 recovery residual discounted to **−$0.005753** per share before flooring. The outcomes reproduce Refute and Compare to their published precision. [PowerShell verification](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T191338Z-f5ee/workings/07-review-verify.ps1)

## Applied findings checked

Sources were reopened on December 1, 2026. The effects below are independently derived and are already included in the final values.

- **R1, −$0.095992 weighted per share.** Volvo’s Waabi operation and the disclosed March 2031 term of the hardware agreement support retaining A’s rollout advantage during the forecast and using \(R=r\) in perpetuity. [Volvo, October 5 Waabi and Warp operations](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/press-releases/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-.html), [Aurora–Continental agreement, §§11 and 20](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm)
- **R2, +$0.003455.** The three-year applicability test and 80% financial-statement loss limit were applied to the forecast income proxy. [IRS, Form 4626 instructions, General AFSI Test and financial-statement loss deduction](https://www.irs.gov/instructions/i4626)
- **R3, +$0.004137.** The recomputation applied the general business credit limit to pre-credit federal tax including CAMT, then rolled forward eligible minimum-tax credits. [IRS, Form 3800, lines 7–17](https://www.irs.gov/pub/irs-pdf/f3800.pdf), [IRS, Form 8827, lines 1–12](https://www.irs.gov/pub/irs-pdf/f8827.pdf)
- **R4, +$0.013275.** The model discounts finite benefits from forecast-generated losses and eligible minimum-tax credits separately from normalized terminal cash flow. Aurora’s tax note supports keeping the historical research-credit expiration and ownership limitations in the estimate. [Aurora, FY2025 Form 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [IRS, Form 1120 instructions, net operating loss deduction](https://www.irs.gov/instructions/i1120), [IRS, Form 8827, carryforward and limitations](https://www.irs.gov/pub/irs-pdf/f8827.pdf)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Scaled Platform | 0.20 | $2.91 |
| B | Competitive Supplier | 0.35 | $0.00 |
| C | Corridor Operator | 0.20 | $0.00 |
| D | Distressed Exit | 0.25 | $0.00 |

**Weighted fair value: $0.58 per share.** Probabilities sum exactly to 1.00 in 0.05 increments. The printed values give \(0.20 \times \$2.91 = \$0.582\), which rounds to the same cent as the unrounded **$0.581111**. The JSON parses as four records and matches the printed names, probabilities and per-share values.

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
  {"name": "Scaled Platform", "probability": 0.20, "fair_value": 2.91},
  {"name": "Competitive Supplier", "probability": 0.35, "fair_value": 0.00},
  {"name": "Corridor Operator", "probability": 0.20, "fair_value": 0.00},
  {"name": "Distressed Exit", "probability": 0.25, "fair_value": 0.00}
]
```