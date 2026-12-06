# META — Refute stage

**Valuation date:** November 24, 2026  
**Units:** USD billions except shares and per-share amounts.  
**Classification:** **S** = sourced, **D** = derived, **J** = judgment.

## Findings

Two calculation errors were reproduced and corrected. The first omitted the mandatory-convertible preferred dividends from net income to common; the second overstated the preferred offering’s net proceeds by combining rounded amounts. Together they reduce the probability-weighted value by **$0.85 per share**, from **$428.83 to $427.98**.

No evidence justified changing the six outcomes or their probabilities. The independent calculation otherwise reproduced the model’s outcome values, discounting, terminal reinvestment, and sensitivities before applying the two corrections.

### R1 — Preferred dividends omitted

The model included the preferred offering’s proceeds and maximum 23 million conversion shares but did not deduct the preferred holders’ accumulated dividends. That violates the required use of net income to common.

The 287.5 million depositary shares represent 14.375 million preferred shares. The first dividend is approximately $19.1389 per preferred share, followed by ten full-quarter dividends of $16.25 through August 15, 2029. These dividends accumulate even if not paid immediately, and unpaid amounts ultimately increase the conversion consideration.

The corrected forecast deducts:

- Period 1: **$0.975903 billion D**
- Period 2: **$0.934375 billion D**
- Period 3: **$0.700781 billion D**
- Total: **$2.611059 billion D**
- Present value at 9.32%: **$2.210944 billion D**, or **$0.836845 per diluted share D**

This correction applies equally to O1–O5. O6 already recognizes the preferred liquidation claim and remains floored at zero. Contract terms are from Meta’s preferred prospectus, “Dividends,” “Dividend payment dates,” and “Mandatory conversion” sections. ([Meta, Series A Mandatory Convertible Preferred Stock prospectus](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm), retrieved 2026-11-24.)

### R2 — Preferred proceeds overstated

The model used **$14.369 billion**, formed by adding rounded $12.5 billion base proceeds to approximately $1.869 billion of over-allotment proceeds.

The prospectus supplies the more precise underwriting proceeds of $49.8335 per depositary share and approximately $4 million of offering expenses. Full exercise is confirmed in the later filing:

`287.5 million × $49.8335 − $0.004 billion = $14.323131 billion D`

The corrected amount is therefore **$45.869 million lower**, reducing every going-concern outcome by **$0.017361 per share**. ([Meta preferred prospectus, cover table and Use of Proceeds](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm); [Meta euro-note prospectus, Recent Developments, pp. S-2–S-3](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm), retrieved 2026-11-24.)

### Other challenges tested

**Forward-sale timing.** Meta received no cash when the borrowed forward shares were initially sold and expects settlement by November 19, 2027. Treating the expected $28.7 billion as a valuation-date asset without discounting would be wrong, but the model discounted it one year to **$26.253 billion** and paired it with all 46 million settlement shares. Reclassifying it from “excess cash” to a contractual financing receivable does not change value. Actual proceeds remain subject to contractual adjustments. ([Meta, common forward-sale prospectus, Offering and Use of Proceeds, pp. S-3–S-4](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436410/d94886d424b5.htm), retrieved 2026-11-24.)

**Private investments.** Calling all $32.624 billion “excess” was too broad. Meta identifies **$4.732 billion** as equity interests in data-center ventures intended to provide future infrastructure capacity, with associated leases and funding commitments; it also reports $6.75 billion of other unconsolidated VIE exposure. The classification has been changed to **separately valued investments**. No numerical reduction is supported because the forecast excludes their equity-method earnings and other investment income; removing their carrying value without adding those cash flows would omit them entirely. Their realizable value remains uncertain. ([Meta Q3 2026 Form 10-Q, Note 5, pp. 16–18](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), retrieved 2026-11-24.)

**Outcome structure and probabilities.** O5 is not merely a lower numerical tail of O2: O2 assumes continued investment despite poor utilization, while O5 requires a distinct capital-allocation regime change involving cancellations and restructuring. O6 remains separately required because it is a default/restructuring outcome. The November 23 filing postpones the Class C dividend and ATM program but was already incorporated as a condition affecting O5/O6; the model assumes no future ATM proceeds. It does not contradict the current probabilities. ([Meta November 23, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1326801/000162828026075541/meta-20261118.htm), retrieved 2026-11-24.)

**Moat and terminal return.** The social and communication graph remains the only structural moat used beyond period 10. It sits in FoA, which produces essentially all current operating profit. Current evidence—3.64 billion DAP, 10% impression growth, and 14% price growth—does not prove decade-long durability, but it does not disprove the barrier; failure is already isolated in O4, where `R=r`. ([Meta Q3 results, Operational Highlights](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/default.aspx), retrieved 2026-11-24.)

The model’s 33.62% historical ROIC is sensitive to classifying private investments as non-operating. Including every private investment in invested capital reduces that benchmark to approximately **31.35% D**, still well above the outcome-specific `R` values of 12%–15%. Alphabet’s Q3 Google Services margin was **40.66% D** and consolidated margin was 31.8%, supporting the cited margin range without proving Meta will attain it. ([Alphabet Q3 2026 results, pp. 1–2](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000080/googexhibit991q32026.htm), retrieved 2026-11-24.)

**Operating balance sheet.** The historical September balance sheet checks: `$478.836 assets = $206.450 liabilities + $272.386 equity`. Every forecast balance also sums to zero, but common capital is the balancing residual. This proves arithmetic consistency, not that each aggregated asset and liability forecast will occur. The finance-lease liability remains proxied by the disclosed $11.704 billion finance-lease ROU asset because the exact liability is not separately reported. ([Meta Q3 2026 Form 10-Q, balance sheet pp. 6–7 and Note 6 p. 19](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), retrieved 2026-11-24.)

No filing or company release later than the November 24 valuation date existed when retrieved. The latest material filing was the November 23 Class C litigation 8-K.

## Corrections and independent recomputation

### Discount rate and baseline

The discount rate remains correct:

`r = 4.91% Treasury + 4.41% ERP = 9.32% D`

The Treasury figure is the November 24, 2026 nominal ten-year par yield. The ERP is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied U.S. premium. ([U.S. Treasury, Daily Treasury Par Yield Curve, 11/24/2026 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premiums update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), retrieved 2026-11-24.)

The repeated-multiplication check produced `100 / 1.10 / 1.10 = 82.644628099174`.

The independently rebuilt TTM baseline is:

| Line | Recomputed TTM | Classification |
|---|---:|---|
| Revenue | $241.605 | S/D |
| Operating income | $79.380 | S/D |
| Net income | $75.249 | S/D |
| D&A | $24.920 | S/D |
| Capex, including finance-lease principal | $107.961 | S/D |
| Working-capital investment | $(1.007) | D; negative is a cash source |
| Acquisitions, private investments and held-for-sale assets | $8.861 | S/D |
| Net long-term borrowing | $54.816 | S/D |
| Operating income before identified legal and severance charges | $92.450 | D |
| Normalized net income to common | $73.531 | D/J, using 18% normalized tax |
| Normalized owner cash flow | **$37.452** | D |

The TTM owner-cash-flow calculation is:

`$73.531 + $24.920 − $107.961 − (−$1.007) − $8.861 + $54.816 = $37.452 billion`

Finance-lease principal is included in capex, so it is not deducted a second time as debt repayment. Inputs come from Meta’s FY2025 and nine-month 2026/2025 statements. ([Meta 2025 Form 10-K, cash-flow statement and FCF reconciliation pp. 78 and 89–90](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta Q3 2026 Form 10-Q, statements pp. 7–10](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), retrieved 2026-11-24.)

### Corrected common inputs

- Diluted shares: **2.642 billion D**, unchanged.
- Debt share `L`: **25.9336% D**, unchanged.
- Corrected separately valued assets: **$149.584533 billion D/J**, calculated as:

`82.449 + 32.624 + 14.323131 + 14.900 + 8.960×1.12 − 16.000 − 15.000 + 28.700/1.0932`

The $16 billion post-quarter cash use and $15 billion minimum cash remain judgments because no valuation-date balance sheet exists.

### Period-1 owner cash flow

Period 1 contains 37/92 of guided Q4 2026 and 328/365 of FY2027. The $74.5 billion Q4 midpoint remains consistent with Meta’s $73–76 billion guidance. FY2027 growth, margin, and reinvestment are outcome judgments, not management forecasts. ([Meta Q3 results, CFO Outlook Commentary](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/default.aspx), retrieved 2026-11-24.)

| ID | Revenue | EBIT | NI to common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $299.403 | $115.513 | $88.559 | $33.638 | $170.659 | $(0.343) | $7.485 | $37.387 | $(18.218) |
| O2 | 287.691 | 100.935 | 75.618 | 33.726 | 172.614 | 1.062 | 5.754 | 37.786 | (32.301) |
| O3 | 276.179 | 80.829 | 55.963 | 31.923 | 132.566 | 11.065 | 6.904 | 30.760 | (31.888) |
| O4 | 250.872 | 63.581 | 44.298 | 31.603 | 125.436 | 9.066 | 7.526 | 28.637 | (37.490) |
| O5 | 266.549 | 58.167 | 39.790 | 28.957 | 66.637 | 2.237 | 3.998 | — | (4.126) |

NI to common now includes the Period-1 preferred dividend deduction. SBC remains an operating expense embedded in EBIT and is never added back.

### Terminal and valuation checks

| ID | PV periods 1–10 | Period-10 margin | R | `g/R` reinvestment share | P11 NOPAT | P11 net investment | Terminal value | PV terminal | Corrected equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $563.056 | 41.69% | 15.00% | 23.33% | $208.090 | $48.554 | $2,758.505 | $1,131.560 | $1,844.201 |
| O2 | 162.958 | 34.56% | 13.00% | 26.92% | 121.375 | 32.678 | 1,442.843 | 591.865 | 904.407 |
| O3 | 190.774 | 29.82% | 12.00% | 29.17% | 87.422 | 25.498 | 1,006.661 | 412.940 | 753.299 |
| O4 | 2.801 | 19.90% | 9.32% | 37.55% | 36.458 | 13.691 | 277.708 | 113.918 | 266.303 |
| O5 | 349.665 | 31.93% | 12.00% | 29.17% | 85.162 | 24.839 | 1,016.365 | 416.921 | 916.170 |

Each P11 investment equals `(3.5% / R) × P11 NOPAT`. Discount factors were rolled forward by repeated division. Terminal cash flow uses opening P11 debt interest and `L × net investment`, except in the no-borrowing sensitivity.

O6’s corrected gross recovery assets are **$290.259 billion**, leaving **$(334.569) billion**, or **$(126.63) per share**, before the common-equity floor. Its corrected value remains **$0.00**.

The reproducible independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261124T210026Z-5a15/workings/04-refute-recompute.ps1).

## Source register

All sources were retrieved **2026-11-24**.

- **S1 — U.S. Department of the Treasury:** [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 24, 2026 row, 10-year column.
- **S2 — Aswath Damodaran, NYU Stern:** [Equity Risk Premiums update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), homepage “Implied ERP on November 1, 2026” line.
- **S3 — Meta Platforms, Inc.:** [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), financial statements pp. 6–10; Notes 5–6 pp. 16–19; debt and commitments pp. 20–28; segment and MD&A pp. 31–50.
- **S4 — Meta Platforms, Inc.:** [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm), MD&A pp. 60–80 and financial statements pp. 84–127.
- **S5 — Meta Platforms, Inc.:** [Meta Reports Third Quarter 2026 Results](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/default.aspx), Financial Highlights, Operational Highlights and CFO Outlook Commentary.
- **S6 — Meta Platforms, Inc.:** [Series A Mandatory Convertible Preferred Stock prospectus](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm), cover underwriting table, Summary, Use of Proceeds, Dividends and Mandatory Conversion.
- **S7 — Meta Platforms, Inc.:** [Euro-note prospectus](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm), Recent Developments pp. S-2–S-3 and Use of Proceeds p. S-13.
- **S8 — Meta Platforms, Inc.:** [Common forward-sale prospectus](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436410/d94886d424b5.htm), Offering and Use of Proceeds pp. S-3–S-4.
- **S9 — Meta Platforms, Inc.:** [November 23, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1326801/000162828026075541/meta-20261118.htm), Item 8.01.
- **S10 — Alphabet Inc.:** [Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000080/googexhibit991q32026.htm), pp. 1–2, consolidated and segment results.

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model included maximum preferred conversion shares but omitted $2.611059 billion of pre-conversion preferred dividends from net income to common; Meta preferred prospectus, Dividends and Mandatory Conversion (**S6**). | Confirmed, applied | **$(0.83)** |
| R2 | Calculation error | Preferred net proceeds were $14.323131 billion derived from the underwriting terms, not $14.369 billion formed from rounded figures; prospectus cover and full over-allotment disclosure (**S6–S7**). | Confirmed, applied | **$(0.02)** |
| R3 | Assumption | The objection that forward proceeds were recognized without cash receipt fails because the $28.7 billion was discounted one period and paired with all 46 million settlement shares; forward prospectus (**S8**). | Rejected | $0.00 |
| R4 | Assumption | “Excess assets” overstated liquidity because $4.732 billion of private investments fund data-center ventures, but their earnings are excluded from forecast income, so separate carrying-value treatment is retained; Q3 10-Q Note 5 (**S3**). | Partly confirmed, applied | $0.00 |
| R5 | Assumption | O5 is not an O2 numerical tail: it requires a distinct capital-allocation regime change, while O2 continues the build; the Class C delay is a condition and no ATM proceeds are modeled (**S9**). | Rejected | $0.00 |
| R6 | Assumption | The objection to `R>r` is not established: FoA is large enough to carry the current graph moat, stressed historical ROIC remains about 31.35%, and moat failure is separately represented by O4 with `R=r` (**S3, S5, S10**). | Rejected | $0.00 |
| R7 | Calculation error | Independent reconstruction matched all pre-correction outcome values, `r`, probability total, period-1 bridge, discounting, P11 reinvestment and terminal values; filings and recomputation (**S1–S8**). | Rejected | $0.00 |
| R8 | Assumption | Forecast balance sheets add arithmetically, but common capital is a plug and the finance-lease liability is proxied; this limits evidentiary strength without creating a reproduced valuation error (**S3**). | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 AI Reinforcement | $698.89 | **$698.03** |
| O2 Capacity Glut | 343.17 | **342.32** |
| O3 Regulated Utility | 285.98 | **285.12** |
| O4 Platform Displacement | 101.65 | **100.80** |
| O5 Capital Reset | 347.63 | **346.77** |
| O6 Funding Failure | 0.00 | **0.00** |
| Probability-weighted | $428.83 | **$427.98** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $850.90 | $590.26 | $645.53 | $583.06 |
| O2 | 421.09 | 287.11 | 306.22 | 152.93 |
| O3 | 341.31 | 245.44 | 260.69 | 200.16 |
| O4 | 112.08 | 91.84 | 88.09 | 30.05 |
| O5 | 404.94 | 305.31 | 329.59 | 375.03 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Reinforcement | 0.35 | **$698.03** |
| O2 | Capacity Glut | 0.30 | **342.32** |
| O3 | Regulated Utility | 0.20 | **285.12** |
| O4 | Platform Displacement | 0.10 | **100.80** |
| O5 | Capital Reset | 0.04 | **346.77** |
| O6 | Funding Failure | 0.01 | **0.00** |
| — | **Probability-weighted fair value** | **1.00** | **$427.98** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.35 → 0.35 | $698.89 → $698.05 |
| R1 | O2 | 0.30 → 0.30 | 343.17 → 342.34 |
| R1 | O3 | 0.20 → 0.20 | 285.98 → 285.14 |
| R1 | O4 | 0.10 → 0.10 | 101.65 → 100.81 |
| R1 | O5 | 0.04 → 0.04 | 347.63 → 346.79 |
| R2 | O1 | 0.35 → 0.35 | $698.05 → $698.03 |
| R2 | O2 | 0.30 → 0.30 | 342.34 → 342.32 |
| R2 | O3 | 0.20 → 0.20 | 285.14 → 285.12 |
| R2 | O4 | 0.10 → 0.10 | 100.81 → 100.80 |
| R2 | O5 | 0.04 → 0.04 | 346.79 → 346.77 |