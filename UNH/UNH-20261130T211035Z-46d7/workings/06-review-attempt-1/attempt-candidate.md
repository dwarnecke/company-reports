# UnitedHealth Group — Review

**Final probability-weighted fair value as of November 30, 2026 is $317.49 per NYSE-listed UNH common share.** The seven printed outcome rows sum to **$317.4869** before rounding. Compare reported **$317.48** using unrounded outcome values. Review corrects the aggregate by **+$0.01** and retains all seven outcome values and probabilities. The probabilities sum to **1.00** exactly, meet Weigh’s step rules, and match the validated JSON. [Compare outcome table](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261130T211035Z-46d7/05-compare.md:156) · [Review calculation and JSON validation](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261130T211035Z-46d7/workings/06-review-check.ps1)

## Recalculation

I rebuilt A, C, D and G from the published operating drivers. The opening checks reproduced **$181.376 billion** of invested capital, a **41.80872883%** debt share and the **901,022,611** diluted-share proxy. Period 1 includes December 2026 and January–November 2027. The rebuilt Q4 stub gives **$109.242 billion** of revenue and **$1.932 billion** of common earnings, bringing the FY2026 common-income bridge to **$17.806 billion** against the issuer’s GAAP guidance floor of **$17.650 billion**. The **4.93%** November 30 Treasury yield and **4.41%** November 1 adjusted-payout equity premium reproduce \(r=9.34\%\). All external sources cited here were reopened November 30, 2026. [UNH, Q3 2026 Form 10-Q, cover, Statements of Operations, Balance Sheets and Note 7](https://financialfilings.com/filings/unitedhealth-group-inc/interim-quarterly-report/2026/75460008/) · [UNH, Q3 earnings exhibit, p. 16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/earningsrelease3q26unh.htm) · [U.S. Treasury, Daily Par Yield Curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Damodaran, Implied ERP, November 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

I recalculated owner cash flows, balanced each annual operating balance sheet, and discounted year-end cash with repeated decimal multiplication. In A, C, D and G order, Period 11 investment from \((g/R)\times\mathrm{NOPAT}\) is **$10.792 / $5.675 / $8.730 / $10.204 billion**. Explicit and terminal present values are **$147.261 / $170.508 billion** for A, **$75.459 / $92.600 billion** for C, **$125.896 / $143.672 billion** for D, and **$137.916 / $159.493 billion** for G. The recomputed per-share values are **$352.68, $186.52, $299.18 and $330.08**, respectively, matching the preceding stages. All ten printed rows for G and all four sensitivities for each rebuilt case also reproduce. [Review workings](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261130T211035Z-46d7/workings/06-review-check.ps1)

## Applied findings checked

- **R1 and R2.** Cigna closed the Medicare-related sale on March 19, 2025, so its FY2025 return mixes pre-sale and post-sale operations. The post-sale trailing return reproduces at **10.10%**, from **$9.775 billion** of EBIT taxed at 22% over **$75.459 billion** of average book capital. The Labor Department rule applies to covered plan years beginning on or after **July 1, 2027**, confirming D’s earlier checkpoint. Both corrections have **$0.00** effect on weighted value. [Cigna, FY2025 Form 10-K, Note 5 and Statements of Income](https://www.sec.gov/Archives/edgar/data/1739940/000173994026000006/ci-20251231.htm) · [Cigna, Q3 2025 Form 10-Q, Balance Sheets](https://www.sec.gov/Archives/edgar/data/1739940/000173994025000037/ci-20250930.htm) · [Cigna, Q3 2026 Form 10-Q, Statements of Income and Balance Sheets](https://www.sec.gov/Archives/edgar/data/1739940/000173994026000071/ci-20260930.htm) · [U.S. Department of Labor, PBM Final Rule, Applicability Dates](https://www.dol.gov/index.php/agencies/ebsa/about-ebsa/our-activities/resource-center/fact-sheets/pharmacy-benefit-manager-fee-disclosure-final-rule)
- **C1.** S.3822’s common-ownership prohibition and one-year divestiture provision support a distinct provider-separation outcome. The bill’s committee status supports treating the outcome as a low-probability judgment. G’s cash flows match A through Period 2 and reflect separation costs from Period 3. Moving five probability points from A to G reproduces **−$1.13** per share. [Congress, S.3822, §§3(a) and 3(d)](https://www.govinfo.gov/content/pkg/BILLS-119s3822is/xhtml/BILLS-119s3822is.html) · [Congress.gov, S.3822 actions](https://www.congress.gov/bill/119th-congress/senate-bill/3822/all-actions)
- **C2.** CMS’s draft proposes extrapolation beginning with payment year 2018 and estimates **$90.2 billion** of industry recoveries for 2027–2036. This supports the probability judgment for C. The estimate is industry-wide, so C retains its existing cash-flow schedule. Moving five points from A to C reproduces **−$8.31** per share. [CMS, November 19 proposed rule, RADV discussion and impact analysis, pp. 74809–74810](https://www.govinfo.gov/content/pkg/FR-2026-11-19/html/2026-23461.htm)
- **C3.** The hospital’s November 30 update extends most affected coverage through **December 31, 2026**. UnitedHealthcare’s notice still displays its earlier deadline. The hospital update supports the revised checkpoint and the **$0.00** valuation effect. [NewYork-Presbyterian, November 30 coverage notice](https://www.nyp.org/unitedhealthcare) · [UnitedHealthcare, Network Negotiations with NewYork-Presbyterian](https://www.uhc.com/nyp)

Compare’s change log contains before-and-after entries for A, C and G. The sole Review correction is to the weighted total.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Underwriting Repair | 0.40 | $352.68 |
| B | Care Delivery Gains | 0.20 | $428.67 |
| C | Public Payer Reset | 0.25 | $186.52 |
| D | Pharmacy Unbundling | 0.06 | $299.18 |
| E | Claims Network Erosion | 0.03 | $319.87 |
| F | Capital Distress | 0.01 | $0.00 |
| G | Provider Separation | 0.05 | $330.08 |

**Weighted fair value** $317.49 per share

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s aggregate used unrounded outcome values, while its printed rows sum to $317.4869 and round to $317.49. [Compare outcome table](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261130T211035Z-46d7/05-compare.md:156) | Confirmed, applied | +$0.01 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Underwriting Repair", "probability": 0.40, "fair_value": 352.68},
  {"name": "Care Delivery Gains", "probability": 0.20, "fair_value": 428.67},
  {"name": "Public Payer Reset", "probability": 0.25, "fair_value": 186.52},
  {"name": "Pharmacy Unbundling", "probability": 0.06, "fair_value": 299.18},
  {"name": "Claims Network Erosion", "probability": 0.03, "fair_value": 319.87},
  {"name": "Capital Distress", "probability": 0.01, "fair_value": 0.00},
  {"name": "Provider Separation", "probability": 0.05, "fair_value": 330.08}
]
```