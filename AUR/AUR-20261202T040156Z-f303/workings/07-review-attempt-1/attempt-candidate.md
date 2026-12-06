# AUR · Stage 07 Review

**Final probability-weighted fair value is $1.29 per Class A share as of December 1, 2026.** The independent rebuild reproduced the outcome values from Refute and Compare. The only correction is to the displayed precision of Compare’s earnings-gap table. It has no effect on the valuation.

## Recalculation

I rebuilt the cash flows from the original operating drivers, including Reinforce’s phased reduction to 64,000 active DaaS trucks in A. The rebuild reproduced the opening excess assets of $750.021739 million, the 30/92 remaining Q4 fraction, the 335/365 calendar 2027 fraction, and the P10 discount denominator of 2.519268276 at 9.68%. I checked owner cash flow against the operating balance-sheet roll-forward in every forecast period and verified terminal reinvestment against `g / R × NOPAT`. [Review calculation script](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/07-review-outcome-audit.ps1) · [Aurora, Q3 2026 Form 10-Q, cover and balance sheet](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Aurora, Q3 2026 shareholder letter, p. 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm)

A’s rebuilt terminal value before discounting is $26,419.01 million, yielding **$6.437327783 per share**, versus $6.43733 reported. B and C rebuild to **−$0.652655438** and **−$0.219568924** before the equity floor, matching the reported −$0.65266 and −$0.21957. D’s one-year liquidation calculation gives **−$0.008668588 per share** before the floor, matching the reported −$0.00867. All four Refute sensitivities reproduce for each going concern. The seven applied Refute change-log rows match the recomputed before and after figures at their reported precision. Compare adopted no discrepancies. [Stage 05 Refute, valuation, sensitivities and change log](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/05-refute.md) · [Stage 06 Compare, outcome table and change log](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/06-compare.md)

## Applied findings verified

Sources were reopened December 1, 2026, local time.

- **R1.** Aurora’s filing gives the AUMOVIO agreement a March 31, 2031 end date and describes limited exclusivity. Volvo documents rival Waabi fitment on the same VNL Autonomous platform, in customer freight service with an observer. This supports retaining the early qualification advantage while setting A’s post-2036 return on new capital to 9.68%. The weighted effect reproduces at **−$0.0911536421 per share**. [Aurora, FY2025 Form 10-K, Item 1A, supplier dependence and Strategic Partnership Agreement](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) · [Aurora–AUMOVIO Amendment No. 3, §§1–2](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/a25q4ex1028-strategicpartn.htm) · [Volvo Group, October 5 Warp deployment, platform and operating conditions](https://www.volvogroup.com/en/news-and-media/news/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-with-warp-tm-.html)
- **R2.** The original sensitivity let the finite legacy amortization schedule move both total D&A relative to sales and the reported operating margin. The corrected test holds those two ratios, capex and working capital at P8 levels while the acquired asset amortizes on its filed finite-life basis. A’s sensitivity reproduces at **$8.06 → $7.86** at the step where R2 applies. The weighted base value is unaffected. [Original model, freeze calculation](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/03-model-owner-dcf.ps1) · [Aurora, FY2025 Form 10-K, Note 2, Acquired Intangible Assets and Long-Lived Assets](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)
- **R3.** The regular-tax branch of §38(c)(1) includes a $25,000 threshold before applying the 25% floor. Reinstating that threshold reproduces the **+$0.0000001837 per share** weighted effect under the modeled tax basis. [26 U.S.C. §38(c)(1), general business credit limitation](https://uscode.house.gov/us/usc/119-149/t26/s38/)

## Corrected earnings-gap display

Compare’s three-decimal components sum to $58.716 million in P1 and $245.609 million in P2, against displayed gaps of $58.715 million and $245.610 million. The independently recomputed figures reconcile as printed at six decimals. Amounts are USD millions. [Stage 06 Compare, Gaps](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/06-compare.md) · [MarketScreener, projected annual and quarterly income statements](https://www.marketscreener.com/quote/stock/AURORA-INNOVATION-INC-122419570/finances/)

| Period | Net income gap | Basis proxy | Scale | Margin residual |
|---|---:|---:|---:|---:|
| P1 | +58.715452 | +3.945652 | −410.883821 | +465.653621 |
| P2 | +245.609500 | +14.765217 | −3,079.210889 | +3,310.055172 |

The probabilities sum to exactly 1.000000000 and all fall on Weigh’s 0.05 increments. Full-precision weighting gives $1.2874655565. Weighting the printed cent values gives $1.288000. Both round to **$1.29**. The final JSON parsed as a four-object bare array with exactly the three required fields and values matching the table. No valuation change or sensitivity update was required. [Stage 02 Weigh, outcome probabilities](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/02-weigh.md) · [Review calculation script](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/07-review-outcome-audit.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Factory Standard | 20% | $6.44 |
| B | Competitive Licensing | 35% | $0.00 |
| C | Regional Carrier | 20% | $0.00 |
| D | Financial Distress | 25% | $0.00 |

**Weighted fair value · $1.29 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s earnings-gap table rounded the components and totals to three decimals, causing a $0.001 million reconciliation difference in each period. [Stage 06 Compare, Gaps](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/06-compare.md) | Confirmed, applied at six decimals. | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Factory Standard", "probability": 0.20, "fair_value": 6.44},
  {"name": "Competitive Licensing", "probability": 0.35, "fair_value": 0.00},
  {"name": "Regional Carrier", "probability": 0.20, "fair_value": 0.00},
  {"name": "Financial Distress", "probability": 0.25, "fair_value": 0.00}
]
```