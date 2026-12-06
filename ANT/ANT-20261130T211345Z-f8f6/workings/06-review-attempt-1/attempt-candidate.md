# 06 Review — Anthropic, PBC (Nasdaq: ANT)

**Final probability-weighted fair value is $37.94 per Class A share as of November 30, 2026.** The independent rebuild reproduced Refute’s values and all 16 sensitivities. Compare adopted no changes. Review corrected the amortization of existing intangible assets, increasing the unrounded weighted value by **$0.000519 per share**. All five reported values still round to the same cents.

## Verification

I rebuilt A–D from the published revenue, cost and reinvestment drivers. Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. Annual cash flows are discounted at **9.34%**, the sum of the November 30 Treasury 10-year par yield of 4.93% and Damodaran’s November 1 adjusted-payout premium of 4.41%. The rebuild reproduced **17.437746913bn** diluted shares, **$232.431586bn** of estimated excess assets and a financing share of **13.50762527%**. The annual operating balance sheets reconcile. E’s period-4 waterfall produces **−$1.267497 per share** before the equity floor and **$0.00** after it. All sources were retrieved November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Aswath Damodaran, November 1 implied equity risk premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Anthropic, final Form 424B4, Capitalization, F-5, F-7 and Notes 7 and 9](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Anthropic, November 25 Form 8-K, Items 3.02 and 8.01](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm) · [06-review-outcomes.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261130T211345Z-f8f6/workings/06-review-outcomes.ps1)

- **R1 reproduced at +$0.009700 per weighted share.** The original formula deducted credits from their carryforwards before applying the cash-tax floor. Refute correctly preserved credits that could not reduce the modeled current bill. All four before-and-after entries reconcile, including C’s sub-cent change. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261130T211345Z-f8f6/workings/03-model-dcf.ps1) · [Anthropic, final Form 424B4, Note 11, R&D credit carryforwards](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)
- **R2 reproduced at $0.000000 per weighted share.** Form 3800 confirms the corporate credit limitation. On the modeled federal tax basis, it had no incremental effect when applied after R1, so the absence of an R2 change-log entry is correct. [IRS, 2025 Form 3800, Part II lines 11–17](https://www.irs.gov/pub/irs-pdf/f3800.pdf) · [U.S. Government Publishing Office, 26 USC §38(c)(6)(E)](https://www.govinfo.gov/content/pkg/USCODE-2024-title26/html/USCODE-2024-title26-subtitleA-chap1-subchapA-partIV-subpartD-sec38.htm)
- **R3 reproduced at −$5.814393 per weighted share.** The filing supports three-to-five-year straight-line equipment lives and shows substantial advance procurement. Refute’s five-year life and 50% delayed commissioning share are supported forecast judgments. An independent asset-by-asset roll-forward reproduced the revised equipment balances and all four R3 change-log entries. [Anthropic, final Form 424B4, MD&A compute procurement, F-12 and Notes 2, 6 and 7](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [04-refute-valuation.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261130T211345Z-f8f6/workings/04-refute-valuation.ps1)

## Correction and revised schedules

Refute’s equipment schedule replaced total D&A with equipment depreciation and left the filed finite-lived intangibles in other operating assets without amortization. Note 5 reports **$79m** of net technology assets with **1.7 years** of average remaining life and **$15m** of net contract assets with **1.2 years** remaining at September 30. I applied straight-line amortization using those class averages. I allocated **$9.828m** of the existing September-to-November D&A estimate to intangibles and the remaining **$84.172m** of intangible amortization to periods 1 and 2. The stub allocation leaves opening total operating capital and excess cash intact. The correction covers the filed intangible balances. [Anthropic, final Form 424B4, Note 2, Intangible Assets, and Note 5, September 30 intangible balances](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)

The table shows changes to Refute’s schedules in **USD millions**. The asset and financing debt changes are common to A–D. EBIT falls by the added D&A. Lower net investment reduces borrowing, with subsequent interest and cash-tax effects included in owner cash flow. [06-review-outcomes.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261130T211345Z-f8f6/workings/06-review-outcomes.ps1)

| Period | Intangible amortization added | Δ total D&A | Δ closing equipment | Δ closing other operating assets | Δ closing financing debt | Δ owner cash flow A | B | C | D |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 58.971 | +59.953 | +8.846 | −68.799 | −8.098 | −8.098 | −8.098 | −8.098 | −8.098 |
| 2 | 25.201 | +27.167 | +6.880 | −94.000 | −11.768 | +15.847 | −3.103 | −3.062 | −3.022 |
| 3 | 0 | +1.966 | +4.914 | −94.000 | −12.033 | +0.797 | +0.558 | +0.617 | +0.676 |
| 4 | 0 | +1.966 | +2.949 | −94.000 | −12.299 | +0.810 | +19.214 | +0.637 | +0.697 |
| 5 | 0 | +1.966 | +0.983 | −94.000 | −12.564 | +0.823 | +0.861 | +0.657 | +0.718 |
| 6 | 0 | +0.983 | 0 | −94.000 | −12.697 | +0.733 | +0.854 | +0.810 | +0.872 |
| 7–9, each year | 0 | 0 | 0 | −94.000 | −12.697 | +0.637 | +0.675 | +0.952 | +1.016 |
| 10 | 0 | 0 | 0 | −94.000 | −12.697 | +0.637 | +0.675 | +0.884 | +1.016 |

Period-11 net investment still equals \((g/R)\times\mathrm{NOPAT}_{11}\). It reproduces at **$40.295370bn, $10.784406bn, $3.211953bn and $0.400133bn** for A–D. Lower opening debt changes period-11 interest and owner cash flow. The revised valuation bridge is below in **USD billions**, with the last three columns in dollars per share. [06-review-outcomes.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261130T211345Z-f8f6/workings/06-review-outcomes.ps1)

| ID | P11 owner cash flow | PV of periods 1–10 | PV of terminal value | PV of finite tax shield | Refute and Compare, reported | Recomputed before V1 | Recomputed after V1 |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 145.872701 | 194.722571 | 1,022.752338 | 0.000000 | $83.15 | $83.146800 | $83.147582 |
| B | 22.607064 | −56.471838 | 146.003820 | 0.000000 | $18.46 | $18.462994 | $18.463599 |
| C | 8.210986 | −97.270954 | 49.152826 | 1.499736 | $10.66 | $10.655565 | $10.655803 |
| D | 0.965725 | −102.817520 | 5.387246 | 0.987999 | $7.80 | $7.798586 | $7.798560 |

The probabilities total **1.00 exactly** and follow Weigh’s increments. The five printed values give a weighted sum of **$37.9425**, which rounds to **$37.94**. The unrounded revised model gives **$37.942140**. The final JSON parsed as five objects and matches the table’s names, probabilities and per-share values.

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Platform | 0.35 | $83.15 |
| B | Competitive Inference | 0.35 | $18.46 |
| C | Restricted Frontier | 0.15 | $10.66 |
| D | Adoption Plateau | 0.10 | $7.80 |
| E | Funding Restructuring | 0.05 | $0.00 |

**Weighted fair value $37.94 per share**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s D&A and other operating asset roll-forwards omitted straight-line amortization of the opening $94m of finite-lived intangibles. [Anthropic final Form 424B4, Notes 2 and 5](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) | Confirmed, applied | +$0.000519 |

### Change log

Each V1 value change is smaller than one cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | A | 0.35 → 0.35 | $83.15 → $83.15 |
| V1 | B | 0.35 → 0.35 | $18.46 → $18.46 |
| V1 | C | 0.15 → 0.15 | $10.66 → $10.66 |
| V1 | D | 0.10 → 0.10 | $7.80 → $7.80 |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at period 5 |
|---|---:|---:|---:|---:|
| A | $103.24 | $69.15 | $80.30 | $57.52 |
| B | $20.53 | $16.89 | $17.59 | $10.63 |
| C | $11.26 | $10.21 | $10.34 | $2.81 |
| D | $7.75 | $7.86 | $7.75 | $2.33 |

```json
[
  {"name": "Workflow Platform", "probability": 0.35, "fair_value": 83.15},
  {"name": "Competitive Inference", "probability": 0.35, "fair_value": 18.46},
  {"name": "Restricted Frontier", "probability": 0.15, "fair_value": 10.66},
  {"name": "Adoption Plateau", "probability": 0.10, "fair_value": 7.80},
  {"name": "Funding Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```