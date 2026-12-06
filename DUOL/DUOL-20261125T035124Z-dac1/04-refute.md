# Duolingo, Inc. — refute stage

**Valuation date:** November 24, 2026  
**Security:** Nasdaq-listed Duolingo, Inc. Class A common stock (`DUOL`)  
**Units:** USD millions except per-share values

**Conclusion:** Two errors were reproduced and corrected. The material one understated valuation-date cash by omitting noncash SBC from the post-quarter cash bridge. Corrected probability-weighted value is **$131.13 per share**, versus **$130.53** modeled. Outcomes, probabilities, discount rate, terminal formulas, and operating assumptions otherwise survive the audit.

Classification: **S** sourced; **D** derived from sourced inputs; **J** judgment.

## Findings

### R1 — the interim cash bridge omitted SBC

The model correctly kept SBC inside operating expenses and did not add it back to forecast owner cash flow. However, it then used owner cash flow to estimate the physical cash accumulated between September 30 and November 24. Physical cash flow must add back SBC because it is a noncash expense.

Management guided FY2026 SBC to approximately 14% of $1,221 million revenue, while nine-month SBC was $120.334 million. [S3] [S4]

- FY2026 SBC estimate: `$1,221.000 × 14% = $170.940 million D`
- Estimated Q4 SBC: `$170.940 − $120.334 = $50.606 million D`
- Estimated SBC through valuation date: `$50.606 × 55/92 = $30.253587 million D`
- Original excess assets: `$1,475.267290 million D`
- Corrected excess assets: `$1,505.520877 million D`
- Per-share correction: `$30.253587 ÷ 50.229 = $0.602313 D`

This is an add-back only in the estimate of cash already accumulated. Forecast owner cash flow continues to expense SBC in full.

The exact interim cash remains an estimate: the 14% guidance is approximate, SBC is prorated evenly, and undisclosed repurchases, acquisitions, cash taxes, or investment movements after October 30 could change the actual balance.

### R2 — goodwill was mechanically amortized

The operating-balance-sheet roll combined finite-lived intangibles and goodwill, then deducted 65% of D&A from the combined amount. Goodwill is not amortized absent impairment. The error becomes visible in O3, where the original combined balance fell to $3.2 million in period 10 despite $40.341 million of existing goodwill and no modeled impairment. [S3] [S5]

The corrected roll:

- Holds goodwill at $40.341 million.
- Applies amortization only to finite-lived intangibles, capped at the available balance.
- Treats the remaining D&A as depreciation of PP&E.
- Leaves total D&A, owner cash flow, total operating assets, and valuation unchanged.

Corrected period-10 balances were:

- O1: goodwill $40.341 million; intangibles $91.112 million; PP&E $502.052 million.
- O2: goodwill $40.341 million; intangibles $16.444 million; PP&E $392.861 million.
- O3: goodwill $40.341 million; intangibles zero; PP&E $155.893 million.

All 30 corrected annual operating balance sheets balance exactly to the displayed $0.000 million precision.

### Challenges rejected

**Lease classification.** The 7% lease-liability row initially appeared to duplicate the current lease obligation already included in accrued expenses. The September balance-sheet anchor was instead the $84.216 million **noncurrent** lease liability—6.9% of FY2026 guided revenue—while the current portion is included in accrued liabilities. The rows therefore represent current lease obligations in accrued expenses and the noncurrent balance separately. [S3] [S5]

**Explicit-to-terminal reinvestment.** Period-10 net investment is $38.691 million in O1, $7.859 million in O2, and negative $6.408 million in O3, followed by terminal-year investment of $153.421 million, $137.153 million, and $47.978 million. The discontinuity is real, but the terminal figures correctly apply the required `(g/R) × period-11 NOPAT` formula. Explicit investment also excludes expensed R&D, whereas terminal investment is an economic steady-state charge. No primary evidence establishes a replacement figure, and the requested pre-fade sensitivity tests the explicit ratios. No correction is supported.

**Terminal `R` and moat gate.** Duolingo acknowledges low switching costs and extensive competition, so habit was correctly treated as outcome-dependent rather than structural. O3 explicitly represents failure of those barriers and uses `R=r`. O1 and O2 retain the existing brand/distribution and scale barriers in the language business, which remains large enough to carry company-level NOPAT under those outcomes. [S5]

The model’s 20% O1 and 15% O2 returns also survive an R&D-adjusted benchmark test. Damodaran reports R&D-adjusted after-tax ROC of 15.94% for Education and 28.30% for Business & Consumer Services, with normalized values of 15.26% and 30.96%, respectively. O2 is approximately the Education benchmark and O1 remains below the broader-services benchmark. [S7] These are benchmarks, not forecasts; the actual `R` values remain judgments conditional on the stated moats.

**Period 1.** The model used the exact $321.572 million required to reconcile nine-month revenue to management’s $1,221 million FY2026 guidance, close to the rounded $322 million Q4 guide. Management also guided Q4 adjusted EBITDA to $84 million and full-year SBC to approximately 14% of revenue. [S4] Using the model’s Q4 D&A assumption:

`($84.000 − $50.606 SBC − $4.502 D&A) ÷ $321.572 = 8.98% D`

That supports the model’s 9% Q4 GAAP operating-margin judgment before minor adjusted-EBITDA differences. Period 1 correctly combines 37/92 of Q4 2026 with 328/365 of FY2027. Outcome-specific divergence after the guided quarter is part of each outcome, not a guidance error.

**Outcomes and probabilities.** O1 concerns transfer of existing distribution and scale into an economically broader learning platform; O2 confines those economics principally to language; O3 assumes general AI defeats the outcome-dependent barriers. They have different causes and are not numerical tails of one another. The Max sunset is already a condition inside O1 and O2. A default outcome remains unsupported by $1.484 billion of September cash and investments, no identified funded debt, and positive operating cash flow. [S3] The probability rationales are present, internally consistent, and sum to 1.00, so they remain 0.30/0.50/0.20.

The SEC filing index showed no later company 10-Q, 10-K, 8-K, or other issuer disclosure between the November 4 10-Q and the November 24 valuation cutoff that changes these conclusions. [S6]

## Corrections and independent recomputation

The independent calculation is in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261125T035124Z-dac1/workings/04-refute-recompute.ps1>). It uses `[decimal]` arithmetic, starts with a known `1.1 + 2.2 = 3.3` check, and constructs discount factors by repeated multiplication.

### Baseline

TTM is FY2025 less nine months ended September 30, 2025, plus nine months ended September 30, 2026. [S3] [S5]

| Line | Calculation | Recomputed TTM |
|---|---:|---:|
| Revenue | 1,037.589 − 754.721 + 899.428 | **1,182.296 D** |
| Operating income | 135.570 − 92.116 + 102.668 | **146.122 D** |
| Net income | 414.065 − 372.111 + 103.783 | **145.737 D** |
| D&A | 14.391 − 10.583 + 12.718 | **16.526 D** |
| Capex | 18.096 − 7.369 + 18.001 | **28.728 D** |
| Capitalized software/intangibles | 9.303 − 6.484 + 8.718 | **11.537 D** |
| Cash acquisitions | 33.100 − 33.100 + 5.006 | **5.006 D** |
| SBC | 137.437 − 101.175 + 120.334 | **156.596 D** |
| Operating cash flow | 387.823 − 280.545 + 328.475 | **435.753 D** |
| Working-capital cash source | 52.997 − 39.133 + 62.040 | **75.904 D** |

Every recomputed baseline figure agrees with the research stage.

### Discounting and terminal values

`r = 4.91% + 4.41% = 9.32% D`. The period-1 discount factor is 0.9147 and the period-10 factor is 0.4102, built through repeated multiplication. The probabilities independently total 1.00. [S1] [S2]

| ID | P1 revenue / margin / owner CF | P10 revenue / growth / margin / net investment / owner CF |
|---|---|---|
| O1 | 1,447.560 / 14.5% / 159.913 | 3,980.480 / 4.62% / 28.0% / 38.691 / 808.355 |
| O2 | 1,375.171 / 13.3% / 128.571 | 3,050.068 / 4.43% / 24.5% / 7.859 / 560.063 |
| O3 | 1,295.662 / 10.0% / 63.314 | 1,353.486 / 3.50% / 12.0% / (6.408) / 129.846 |

Terminal arithmetic:

- **O1:** period-11 NOPAT $876.693; investment `$876.693 × 3.5%/20% = $153.421`; owner cash flow $723.272; terminal value `$723.272/(9.32%−3.5%) = $12,427.346`.
- **O2:** period-11 NOPAT $587.800; investment `$587.800 × 3.5%/15% = $137.153`; owner cash flow $450.647; terminal value $7,743.070.
- **O3:** period-11 NOPAT $127.758; investment `$127.758 × 3.5%/9.32% = $47.978`; owner cash flow $79.780; terminal value $1,370.797.

Present values and corrected equity values:

| ID | PV periods 1–10 | PV terminal value | Corrected excess assets | Equity value | Value/share |
|---|---:|---:|---:|---:|---:|
| O1 | 2,786.231 | 5,097.792 | 1,505.521 | 9,389.544 | **186.9347** |
| O2 | 1,972.235 | 3,176.267 | 1,505.521 | 6,654.023 | **132.4737** |
| O3 | 146.186 | 562.311 | 1,505.521 | 2,214.018 | **44.0785** |

All equity values are positive, so the equity floor does not bind. Because `L=0`, the no-new-borrowing sensitivity equals the corrected base case.

### Remaining limitations

- The corrected cash bridge is still a model-date estimate, not a reported November 24 balance.
- Product-level retention, conversion, margins, and non-language revenue remain undisclosed, so O1 versus O2 cannot presently be settled.
- Holding the share count constant while expensing SBC is required policy; it does not predict actual grants, exercises, repurchases, or treasury-stock dilution.
- Existing deferred-tax assets and low recent cash taxes are not separately valued.
- Terminal value remains a majority of operating value in every outcome; the outcome-specific margin and moat judgments therefore remain important despite the arithmetic checks.

## Sources

- **S1 — U.S. Department of the Treasury,** [“Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). Exact location: 10-year column and November 24, 2026 row, 4.91%. Retrieved November 24, 2026.
- **S2 — Aswath Damodaran / NYU Stern,** [“Damodaran On-line Home Page — Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444). Exact location: “Implied ERP on November 1, 2026,” 4.41%, trailing 12 months with adjusted payout. Retrieved November 24, 2026.
- **S3 — SEC / Duolingo, Inc.,** [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm), filed November 4, 2026. Exact locations: balance sheet p.5; statements of operations and cash flows pp.6–11; goodwill and intangible-asset disclosures pp.16–17; taxes p.19; SBC, repurchases, EPS, and subsequent events pp.20–23. Retrieved November 24, 2026.
- **S4 — SEC / Duolingo, Inc.,** [Q3 2026 shareholder letter, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm), furnished November 3, 2026. Exact locations: pp.9–10, Q4/FY2026 revenue, adjusted EBITDA, gross margin, tax, SBC, cash, and repurchase guidance. Retrieved November 24, 2026. Furnished management material, not audited financial statements.
- **S5 — SEC / Duolingo, Inc.,** [Form 10-K for the year ended December 31, 2025](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), filed February 27, 2026. Exact locations: competition and switching-cost risks pp.15–40; financial statements pp.83–87; Note 1 goodwill and intangible-asset policies pp.88–93; lease disclosures, including current amounts within accrued liabilities, pp.103–105. Retrieved November 24, 2026.
- **S6 — SEC,** [Duolingo, Inc. EDGAR company filings](https://www.sec.gov/edgar/browse/?CIK=1562088&owner=exclude). Exact location: filing-date rows through November 24, 2026, including the November 3 Form 8-K and November 4 Form 10-Q. Retrieved November 24, 2026.
- **S7 — Aswath Damodaran / NYU Stern,** [“Return on Capital by Sector (US)”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) and [“Margin/ROIC by Sector (US)”](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html), January 2026 data. Exact locations: Education and Business & Consumer Services rows; R&D-adjusted after-tax ROC 15.94% and 28.30%, normalized ROC 15.26% and 30.96%, and unadjusted comparison ROC 18.94% and 31.06%. Retrieved November 24, 2026.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The post-quarter physical-cash bridge used owner cash flow but omitted the noncash SBC add-back; FY2026 SBC guidance and nine-month expense imply $30.254 million of omitted cash. [S3] [S4] | **Confirmed, applied** | **+$0.60/share** |
| R2 | Calculation error | The operating balance sheet amortized combined goodwill and intangibles, causing O3’s balance to fall below existing goodwill without an impairment. [S3] [S5] | **Confirmed, applied** | **+$0.00/share** |
| R3 | Assumption | The lease row appeared to duplicate current lease liabilities, but its 7% anchor corresponds to the separately reported noncurrent liability; current amounts remain within accrued expenses. [S3] [S5] | **Rejected** | — |
| R4 | Assumption | Explicit net investment does jump in period 11, but the terminal amounts correctly apply the required `(g/R) × NOPAT` formula and no sourced replacement is available. | **Rejected** | — |
| R5 | Assumption | O1/O2 terminal returns appeared aggressive, but R&D-adjusted Education and Business & Consumer Services benchmarks support 15% and 20% conditional on the stated moats. [S5] [S7] | **Rejected** | — |
| R6 | Assumption | Period-1 economics appeared inconsistent with Q4 guidance, but the timing bridge reconciles revenue and the guided adjusted EBITDA/SBC imply approximately the modeled 9% Q4 GAAP margin. [S4] | **Rejected** | — |
| R7 | Assumption | The outcomes might have been tails or omitted default, but they represent distinct platform-boundary/moat causes; liquidity and zero funded debt do not support default, and no later filing changes this. [S3] [S6] | **Rejected** | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Learning Platform | $186.33 | **$186.93** |
| O2 Language Incumbent | $131.87 | **$132.47** |
| O3 AI Unbundling | $43.48 | **$44.08** |
| **Probability-weighted** | **$130.53** | **$131.13** |

Before applying R1, the independent values were $186.332412, $131.871405, and $43.476179, reproducing each modeled value to less than half a cent.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $223.02 | $161.52 | $186.93 | $159.22 |
| O2 | $155.18 | $116.43 | $132.47 | $113.27 |
| O3 | $46.83 | $41.93 | $44.08 | $29.33 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Learning Platform | 0.30 | $186.93 |
| O2 | Language Incumbent | 0.50 | $132.47 |
| O3 | AI Unbundling | 0.20 | $44.08 |
| **Probability-weighted** |  | **1.00** | **$131.13** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.30 → 0.30 | $186.33 → $186.93 |
| R1 | O2 | 0.50 → 0.50 | $131.87 → $132.47 |
| R1 | O3 | 0.20 → 0.20 | $43.48 → $44.08 |