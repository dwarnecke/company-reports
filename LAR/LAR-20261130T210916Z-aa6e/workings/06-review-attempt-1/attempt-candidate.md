# Review — Lithium Argentina AG (NYSE: LAR)

**Final weighted fair value is $3.39 per share as of November 30, 2026.** The independent recomputation matched Refute and Compare, including their change logs and sensitivities. The review required no fixes. The six probabilities match Weigh, use 0.05 increments and sum to **1.000000000**.

## Independent recomputation

I rebuilt owner cash flow from the operating drivers and opening balances, checked that each annual balance sheet reconciled, and discounted period-end cash flows from November 30, 2026. The first and tenth periods end November 30, 2027 and November 30, 2036. The sourced discount rate reproduces **9.34%**, from the November 30 Treasury par yield of **4.93%** and the November 1 implied equity premium of **4.41%**. The share count is **173.1 million**, the derived debt share is **45.2870%**, and excess assets are **$32.41694 million**. [U.S. Treasury, November 30 par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Aswath Damodaran, November 1 adjusted-payout implied premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Lithium Argentina, Q3 2026 MD&A, Current Share Data](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm) · [Lithium Argentina, Q3 2026 interim statements, notes 7, 13 and 23](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm)

The historical bridge reproduced Exar trailing revenue of **$618.322 million**, comparable operating income of **$296.025 million** and attributable LAR common income of **$23.530 million**. Compare’s shipment correction reconstructs P1 sales of **$540.868 million** at Exar and **$242.308864 million** at LAR’s economic share. Period-11 net investment recalculates from `(g / R) × NOPAT`, and terminal owner cash flow discounts through period 10. [Minera Exar, FY2025 audited statements, income statement](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-ex99_1.htm) · [Lithium Argentina, FY2025 Form 20-F, income statement and note 7](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm) · [Lithium Argentina, Q3 2026 interim statements, income statement and note 7](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm)

The recomputed Refute-to-Compare values are **A $1.210246 → $1.212872**, **B $5.281437 → $5.284031**, **C $7.128559 → $7.131153**, **D $0.436546 → $0.439117** and **E $0.517016 → $0.519662**. F reproduces **−$0.650199** before the common-equity floor and **$0.00** after it. The full-precision weighted result is **$3.39152767**. The cent-rounded values printed below independently sum to **$3.38900** before final rounding, which also yields **$3.39**. [Independent review script and JSON validation](C:/Users/Dylan/projects/company-reports/LAR/LAR-20261130T210916Z-aa6e/workings/06-review-audit.ps1)

## Applied findings checked

All sources below were reopened on November 30, 2026. Effects are sequential contributions to weighted value per share.

- **R1, +$0.23150233.** Stage 2’s May 9, 2026 admission and the statutory three-year wait support duty relief from May 9, 2029. The filed expansion study supports the 4.31% modeled duty proxy. The P3 calculation applies relief to 206 of 365 days and limits it to qualifying expansion output. [Argentina Ministry of Economy, Resolution 825/2026, arts. 1–2](https://www.boletinoficial.gob.ar/detalleAviso/primera/342818/20260605) · [Argentina, Law 27,742, art. 191](https://www.argentina.gob.ar/normativa/nacional/401266/texto) · [Cauchari-Olaroz technical report, §1.7.1](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm)
- **R2, −$0.01648573, and R3, $0.00000000.** The terminal withholding calculation now deducts the owner-funded share of reinvestment from distributable cash. The P8 ratio stress now includes parent working capital and reproduces each sensitivity-only change. [Original model, pre-fade and terminal calculations](C:/Users/Dylan/projects/company-reports/LAR/LAR-20261130T210916Z-aa6e/workings/03-model-fcfe.ps1:226)
- **R4, +$0.00162376.** The law supports carrying modeled deductible losses within each qualifying project vehicle against later taxable profits. The Salta offset uses C’s conditional RIGI and financing assumptions. [Argentina, Law 27,742, arts. 183 and 192](https://www.argentina.gob.ar/normativa/nacional/401266/texto) · [Argentina, Income Tax Law, arts. 85 and 91](https://www.argentina.gob.ar/normativa/nacional/decreto-824-2019-332890/texto)
- **R5, −$0.01204266.** The JEMSE agreement assigns one-third of eligible dividends to reimburse both sponsors. LAR’s modeled share of that assignment limits receipts to cash available through the dividend waterfall. [Lithium Argentina, FY2025 Form 20-F, Item 4 and note 7, JEMSE receivables](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm)
- **C1, +$0.00247677, and C2, $0.00000000.** Management’s Q4 shipment outlook supports using the filed Q3 volume of 10.488 kt as the quarterly estimate. The December allocation of one-third remains a forecast judgment. The issuer also confirms the proposed ASX listing, which enters B and C as a financing condition with zero assigned proceeds. [Lithium Argentina, November 10 earnings call, BMO Q&A](https://stockanalysis.com/quote/tsx/LAR/transcripts/730087-q3-2026/) · [Q3 MD&A, shipments table](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm) · [Q3 results release, ASX Listing](https://investors.lithium-argentina.com/news-releases/news-release-details/lithium-argentina-reports-third-quarter-2026-results)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Stage One | 0.35 | $1.21 |
| B | Jujuy Buildout | 0.35 | $5.28 |
| C | Salta Development | 0.15 | $7.13 |
| D | Salar Impairment | 0.05 | $0.44 |
| E | Partner Reset | 0.05 | $0.52 |
| F | Creditor Restructuring | 0.05 | $0.00 |

**Weighted fair value $3.39 per share.**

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
  {"name": "Stage One", "probability": 0.35, "fair_value": 1.21},
  {"name": "Jujuy Buildout", "probability": 0.35, "fair_value": 5.28},
  {"name": "Salta Development", "probability": 0.15, "fair_value": 7.13},
  {"name": "Salar Impairment", "probability": 0.05, "fair_value": 0.44},
  {"name": "Partner Reset", "probability": 0.05, "fair_value": 0.52},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```