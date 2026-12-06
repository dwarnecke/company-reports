# INTU valuation review

The independent rebuild matched all five Compare values to the cent. Refute’s six value changes reconcile to their change-log entries, and all 16 going-concern sensitivities reproduce. Compare adopted no valuation changes. The review found no errors requiring a fix. [PowerShell review calculations](<C:/Users/Dylan/projects/company-reports/INTU/INTU-20261130T211026Z-aec5/workings/06-review-valuation.ps1>)

I rebuilt period 1 from the fiscal-year stubs and rolled revenue, costs, operating capital and debt through period 10. I discounted cash at each November 30 period-end using 9.34% and calculated terminal reinvestment as `(g / R) × period-11 NOPAT`. The operating balance sheets balanced in each going-concern case. E’s discounted recovery was −$5.53 per share before the common-equity floor. [Intuit, October Form 10-Q, Items 1–2 and Note 6](https://www.sec.gov/Archives/edgar/data/896878/000089687826000045/intu-20261031.htm) · [U.S. Treasury, November 30, 2026, 10-year par yield](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Damodaran, November 1, 2026, adjusted-payout equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

- **R1, Mailchimp sale tax.** The reopened acquisition filing reports $8,102 million of goodwill, substantially all tax-deductible. Applying the statutory amortization schedule gives an illustrative remaining basis of $5,311.31 million at the modeled closing. The agreement transfers business goodwill and provides for a subsequent tax allocation. That supports retaining zero cash income tax as the central estimate while the final allocation remains undisclosed. The change added **$1.36 per share** to weighted value. [Intuit, FY2023 Form 10-K, Note 7](https://www.sec.gov/Archives/edgar/data/896878/000089687823000034/intu-20230731.htm) · [26 CFR §1.197-2(f)(1)](https://www.govinfo.gov/content/pkg/CFR-2025-title26-vol4/xhtml/CFR-2025-title26-vol4-sec1-197-2.html) · [Purchase agreement, §§1.02 and 10.01](https://www.sec.gov/Archives/edgar/data/896878/000119312526468834/d182669dex201.htm)
- **R2, D’s fiscal bridge.** The product inputs reproduce **$5,668.67 million of revenue** and **$1,162.08 million of EBIT** for August–November FY2028. The DCF already used those calculations, so the display correction had a **$0.00** effect. [Intuit, Q1 FY2027 Fact Sheet, pp. 2–4](https://investors.intuit.com/_assets/_945d8c0e660907b8173cd2f2ddae7eff/intuit/db/946/10425/fact_sheet/Q1_FY27_Fact_Sheet_External_vShared.pdf) · [Original model inputs](<C:/Users/Dylan/projects/company-reports/INTU/INTU-20261130T211026Z-aec5/workings/03-model-dcf.ps1>)
- **R3, B and C’s shared drivers.** Intuit held Global Business Solutions, TurboTax and ProTax guidance steady when it cut Credit Karma guidance. The proxy documents Credit Karma members filing through TurboTax and supplies no estimate of incremental credit referral proceeds from assisted-tax adoption. The evidence supports using the shared business-software drivers while preserving the distinct consumer paths. The change reduced weighted value by **$3.62 per share**. [Intuit, August FY2027 guidance](https://investors.intuit.com/news-events/press-releases/detail/1320/intuit-reports-fourth-quarter-and-full-year-fiscal-2026-results-sets-fiscal-2027-guidance) · [Intuit, November FY2027 guidance](https://investors.intuit.com/news-events/press-releases/detail/1331/intuit-reports-first-quarter-results-and-enters-agreement-to-sell-mailchimp-to-bending-spoons) · [Intuit, November 25 proxy, FY2026 customer results](https://www.sec.gov/Archives/edgar/data/896878/000089687826000053/intu-20261125.htm)

Sources were reopened November 30, 2026. The probabilities total exactly 1.00 and meet the required increments. The printed rows weight to $373.6841, which rounds to the same cent as the unrounded rebuild. The JSON parses as a bare array with exactly the three required fields per outcome and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Embedded Workflows | 0.50 | $411.22 |
| B | Expert Conversion | 0.20 | $458.38 |
| C | Consumer Bypass | 0.20 | $305.99 |
| D | Ledger Displacement | 0.09 | $168.89 |
| E | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value is $373.68 per share as of November 30, 2026.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Embedded Workflows", "probability": 0.50, "fair_value": 411.22},
  {"name": "Expert Conversion", "probability": 0.20, "fair_value": 458.38},
  {"name": "Consumer Bypass", "probability": 0.20, "fair_value": 305.99},
  {"name": "Ledger Displacement", "probability": 0.09, "fair_value": 168.89},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```