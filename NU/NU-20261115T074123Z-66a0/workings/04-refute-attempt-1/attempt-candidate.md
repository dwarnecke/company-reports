# Nu Holdings Ltd. — refute stage

The corrected probability-weighted scenario value is **$17.03 per Class A share**, down from **$18.09**. Three applied findings change value:

1. Bank-asset funding was incorrectly treated as explicit debt and generated artificial owner cash through forecast net borrowing.
2. Four growth inputs did not match the outcomes defined in the weigh stage.
3. The branchless operating architecture is a demonstrated cost result, but not an evidenced barrier; O5 therefore cannot earn a terminal return above `r`.

Probabilities remain unchanged. Figures marked **S** are sourced facts, **D** are derived, and **J** are judgments or model estimates.

## Valuation identity and evidence date

The security is **Nu Holdings Ltd. Class A ordinary shares**, ticker **NU**, listed on the **New York Stock Exchange**. The annual filing’s cover identifies the legal name, class, ticker, and exchange. [Nu Holdings, 2025 Form 20-F, cover pp. i–ii](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm).

The valuation date remains **November 15, 2026**, obtained from `Get-Date`. SEC and company sources were rechecked through **02:48 CST** that day; the latest financial filings remained the November 12 Q3 releases, so there is no post-valuation filing to incorporate.

## Findings and corrections

### R1 — bank funding was misclassified as explicit debt

The model set:

- Financial bills: `$3,081.238m S`
- Margin-loan facility: `$1,898.884m S`
- “Debt”: `$4,980.122m D`
- Invested capital: `$14,342.624m equity + $4,980.122m = $19,322.746m D`
- `L = 25.773366% D`

That treatment conflicts with the stated financial-institution funding policy:

- Nu itself includes **financial bills** with deposits in “available funding” supporting the net credit portfolio.
- The margin facility is held by Nu Financeira and collateralized by government securities and sovereign bonds.
- Nu Holdings is not guarantor of these arrangements.

These are operating asset-funding liabilities, analogous to the deposits and asset-backed funding already netted against financial assets—not parent-level debt that supplies incremental owner financing. [Nu Q3 presentation, p.22, “Available Funding” definition](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005275/nu20261112_6k.htm); [9M26 interim statements, Note 24 pp.55–56](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm).

The corrected explicit debt share is therefore:

`L = $0 explicit debt / $14,342.624m operating invested capital = 0% D`

Funding expenses remain inside net income and operating margin. The correction removes forecast `L × net investment` borrowing from owner cash. It does not add back funding expense or subtract the liabilities again.

Impact: O1 `(2.33)`, O2 `(1.49)`, O3 `(0.87)`, O4 `(0.53)`, O5 `(0.48)`, and weighted value `(1.06)` per share.

### R2 — model growth paths contradicted the defined outcomes

The weigh stage set explicit year-one-to-five ranges, but the model transcribed several inputs outside them without new evidence:

| Outcome | Defined path | Modeled input | Correction |
|---|---|---|---|
| O1 | 18%–22% in Y1–Y5 | Y4 17%; Y5 16% | Y4 18%; Y5 18% |
| O2 | 14%–18% in Y1–Y5 | Y5 13% | Y5 14% |
| O3 | 8%–12% in Y1–Y5 | Y1 13% | Y1 12% |
| O4 | Flat to 5% for three years, then 6%–10% | Y4 5% | Y4 6% |

These are transcription errors between the [weigh-stage outcome definitions](</C:/Users/Dylan/projects/company-reports/NU/NU-20261115T074123Z-66a0/02-weigh.md>) and [model assumption register](</C:/Users/Dylan/projects/company-reports/NU/NU-20261115T074123Z-66a0/03-model.md>).

The later O1/O2 growth fade below the weigh-stage range is retained because the separate terminal rule requires growth to approach `g=3.5%` by year ten.

Impact: O1 `+$0.66`, O2 `+$0.18`, O3 `−$0.15`, O4 `+$0.06`, and weighted value `+$0.05`.

### R3 — branchless architecture is not an evidenced moat

Nu’s low service cost is real: Q3 cost to serve was `$1.10` monthly and its efficiency ratio was `19.3%`. But the barrier requirement is not met:

- A digital/cloud platform and absence of branches are reproducible by other digital institutions.
- Nu says competitors may independently develop similar technology or duplicate its services.
- Nu also says open-finance rules make it easier for competitors to offer alternatives and for customers to move obligations.
- The research stage’s own end condition said digital rivals could reproduce the economics.

[Nu 2025 Form 20-F, competition risk pp.107–108 and IP risk pp.150–151](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm); [Q3 presentation, pp.20 and 26](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005275/nu20261112_6k.htm).

“Branchless operating system” is reclassified from **Cost advantage moat** to **Capability/result**. Its cost benefit remains in margins and outcome probabilities, but it cannot support a terminal return above `r`.

O1–O4 retain other outcome-dependent barriers—deposit franchise, customer preference, and proprietary longitudinal data. O5 expressly assumes erosion of funding and customer captivity, leaving no named barrier capable of carrying its prior `13.40%` terminal return.

For O5, other reinvestment is therefore faded from `1.3%` of revenue in year five to `2.445%` in year ten, making:

`terminal reinvestment/NOPAT = g/r = 3.5% / 9.56% = 36.611% D`

`g / reinvestment rate = 9.56% D`

This is a mechanical **J** enforcing an ordinary terminal return, not management guidance. It reduces O5 by `$0.51` and weighted value by `$0.04`.

### R4 — terminal returns were calculated on net income, not NOPAT

The original model used terminal net income as the denominator while separately displaying an operating profit that added explicit-debt interest back to PBT. Under that original classification, the correct NOPAT returns would have been:

| Outcome | Original model’s `g/reinvestment` | Correct result using original-classification NOPAT |
|---|---:|---:|
| O1 | 16.9% | 17.71% |
| O2 | 21.3% | 22.29% |
| O3 | 23.3% | 24.60% |
| O4 | 16.0% | 17.29% |
| O5 | 13.4% | 15.17% |

After R1, financial funding costs are operating, explicit debt is zero, and modeled common NI equals NOPAT for this return test. The corrected NOPAT metrics appear below. This disclosure error did not enter owner cash or DCF formulas, so its direct value effect is zero.

### Other challenges

- **Outcomes and probabilities:** O1–O3 remain hierarchical by geographic scope; O4 requires credit impairment, O5 assumes credit remains broadly viable while customer/funding economics erode, and O6 is the separate recapitalization/resolution tail. The tails do not overlap as defined, rationales remain supported, and probabilities total exactly `1.0000000000 D`. No change is warranted.
- **Shares:** `4,838.534315m` period-end shares plus `44.299m` share-award dilution and `2.108m` acquisition dilution gives `4,884.941315m D`. The filed Q3 weighted-average diluted count is `4,881.109m S`; using that period-average count would add only `$0.01` to weighted value. Mixing period-end basic shares with the latest incremental dilution remains the better valuation-date estimate. [9M26 interim statements, Notes 9 and 31](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm).
- **Excess assets:** Nu reports `$2.1bn S` of holdco cash and securities, but labels the combined capital position as funding growth and global expansion. Entity-level distributability remains unavailable. Zero excess assets therefore remains unresolved rather than disproved. Treating all `$2.1bn` as distributable would be an upper bound of `+$0.43` per solvent outcome and `+$0.43` weighted, but would conflict with the scheduled expansion capital and owner-funded-shortfall convention. [Nu Q3 presentation, p.22](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005275/nu20261112_6k.htm).
- **Revenue drivers:** The model directly forecasts revenue growth and then solves ARPAC as `revenue / active customers`; ARPAC is an implied output, not an independently selected driver. No sufficiently reconciled country ARPAC and active-customer forecasts exist to replace it, so no value adjustment is applied.
- **Operating balance sheet:** The model rolls invested capital and debt but does not contain a complete bank balance sheet of loans, securities, cash, deposits, network payables, and equity. The available roll-forward balances exactly by construction; a full `assets = liabilities + equity` test cannot be performed. This remains a material model limitation.
- **O6 timing:** The six-month loss used `1 + r×0.5 = 1.0478` rather than `sqrt(1+r) = 1.046709`. Correcting it changes the unfloored value from `−$1.18248` to `−$1.18372`; reported common value remains zero because the floor binds.

## Reverified constants and baseline

`r = 9.5600% D = 5.1500%` Treasury 10-year nominal par yield on November 13, 2026 `+ 4.4100%` Damodaran trailing-12-month adjusted-payout ERP on November 1, 2026; valuation date November 15, 2026; diluted shares `4,884.941315m D`; excess assets `$0 J`; corrected `L=0%`; schedules in US$ millions except per-share amounts.

The rate inputs are confirmed by the [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Damodaran, Equity Risk Premiums, November 1 line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

### TTM baseline recomputation

`TTM = FY2025 + 9M26 − 9M25`.

| Line | FY2025 S | 9M26 S | 9M25 S | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 15,774.741 | 16,301.539 | 11,088.875 | **20,987.405** |
| Net income attributable to parent | 2,868.892 | 3,023.091 | 1,976.514 | **3,915.469** |
| D&A | 97.968 | 120.553 | 69.962 | **148.559** |
| Capex | 340.769 | 344.728 | 278.162 | **407.335** |
| Filed working-capital investment | 11,078.669 | 16,636.040 | 7,364.267 | **20,350.442** |
| SBC expense | 329.456 | 330.852 | 253.074 | **407.234** |
| Filed net borrowing | 2,290.717 | 357.965 | 1,009.417 | **1,639.265** |

The mechanical industrial-company bridge remains:

`3,915.469 + 148.559 − 407.335 − 20,350.442 + 1,639.265 = −15,054.484 D`

It remains unsuitable because filed working capital combines financial assets with operating funding. The corrected forecast instead nets asset funding against those assets and captures required equity through other reinvestment.

Sources: [2025 Form 20-F, statements pp.F-7 and F-14–F-15](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm); [9M26 interim statements, pp.5–12](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm).

## Period-one verification and bridges

Nu provided no line-specific revenue, NI-margin, D&A, capex, or tax guidance. Its quantitative operating guidance was a 2026 efficiency ratio of `19.0%–19.5%`, with a sequential Q4 increase. [Nu Q3 results release, “Efficiency and outlook”](https://nu.com/en/newsroom/company/nu-holdings-ltd-reports-third-quarter-2026-financial-results).

| Line | Q3 annualized run rate D | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|---:|
| Revenue | 23,281.456 | 25,604.634 | 24,555.264 | 23,505.894 | 21,197.279 | 22,036.775 |
| Common NI margin | 20.5966% normalized | 19.5% | 20.0% | 19.0% | 4.0% | 12.0% |
| D&A | 175.276 | 179.232 | 171.887 | 164.541 | 148.381 | 154.257 |
| Capex | 977.016 | 640.116 | 540.216 | 423.106 | 317.959 | 396.662 |
| Tax rate | 19.1614% | 24.0% | 24.5% | 25.0% | 15.0% | 25.0% |

O1 revenue is `9.98%` above the run rate, below the policy’s 10% explanation threshold. O4 and O5 margin differences remain defining conditions of those outcomes. Capex remains below the annualized Q3 level because Q3 contained `$244.254m` of the nine-month total; the forecast ratios remain within filed longer-period history.

Corrected period-one owner-cash bridges are:

| Outcome | Common NI | + D&A | − Capex | − WC | − Other reinvestment | + Net borrowing | Owner cash D |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4,992.904 | 179.232 | (640.116) | — | (1,536.278) | — | **2,995.742** |
| O2 | 4,911.053 | 171.887 | (540.216) | — | (1,227.763) | — | **3,314.961** |
| O3 | 4,466.120 | 164.541 | (423.106) | — | (705.177) | — | **3,502.378** |
| O4 | 847.891 | 148.381 | (317.959) | — | (105.986) | — | **572.327** |
| O5 | 2,644.413 | 154.257 | (396.662) | — | (440.736) | — | **1,961.273** |

SBC remains expensed in NI and is not added back. Period one runs from November 16, 2026 through November 15, 2027. Unreported cash generated from September 30 through the valuation date remains embedded in operating capital rather than separately credited.

## Corrected terminal and valuation checks

| Outcome | PV Y1–Y10 D | PV terminal D | Terminal share | Terminal revenue | Terminal NOPAT | Net investment | `g/reinvestment` | Incremental NOPAT/IC | Per share D |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 44,526.295 | 95,051.503 | 68.10% | 80,410.660 | 18,092.399 | 3,739.096 | 16.94% | 16.36% | **$28.57** |
| O2 | 40,305.696 | 75,384.460 | 65.16% | 63,066.319 | 13,622.325 | 2,238.854 | 21.30% | 20.58% | **$23.68** |
| O3 | 31,802.447 | 49,197.245 | 60.74% | 46,000.348 | 8,740.066 | 1,311.010 | 23.33% | 22.54% | **$16.58** |
| O4 | 10,708.868 | 23,981.217 | 69.13% | 35,677.797 | 4,638.114 | 1,016.817 | 15.97% | 15.43% | **$7.10** |
| O5 | 11,938.397 | 12,192.182 | 50.53% | 32,271.343 | 2,904.421 | 1,063.334 | **9.56%** | **9.24%** | **$4.94** |
| O6 | — | — | — | — | — | — | — | — | **$0.00** |

O1–O4’s excess returns remain conditional on the outcome-dependent deposit, brand, and data barriers identified in research. O5’s terminal return is now at the hurdle because its defining mechanism removes those barriers.

The invested-capital roll-forward was independently rebuilt from opening common equity plus each period’s net investment. Maximum arithmetic imbalance was zero in every outcome. The incomplete full-bank balance sheet limitation remains.

### Terminal-fade sensitivity

This sensitivity holds year-five margin, capex, D&A, and reinvestment ratios through the terminal year:

| Outcome | Corrected value | Ratios held at year five |
|---|---:|---:|
| O1 | $28.57 | $23.13 |
| O2 | $23.68 | $20.71 |
| O3 | $16.58 | $15.94 |
| O4 | $7.10 | $5.65 |
| O5 | $4.94 | $5.95 |

Terminal value remains 51%–69% of solvent-outcome value, making the moat and reinvestment findings material.

The independent PowerShell reproduction, including decimal arithmetic test, inputs, sequential effects, owner-cash bridges, NOPAT returns, balance checks, and non-applied bounds, is in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/NU/NU-20261115T074123Z-66a0/workings/04-refute-recompute.ps1>).

## Source register

All sources were retrieved or rechecked November 15, 2026, by 02:48 CST.

| Publisher and document | Precise locator |
|---|---|
| Nu Holdings/SEC, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm) | Cover; competition pp.107–108; IP pp.150–151; operating metrics pp.160–163; statements pp.F-7 and F-14–F-15; Note 34 pp.F-97–F-98 |
| Nu Holdings/SEC, [9M26 interim financial statements](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm) | Statements pp.5–12; Note 9 EPS; Note 24 pp.55–56; Note 31 p.68 |
| Nu Holdings/SEC, [Q3 2026 earnings presentation](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005275/nu20261112_6k.htm) | pp.20, 22, 26 and accounting appendix |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) | November 13, 2026 row; 10-year column |
| Aswath Damodaran/NYU, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 trailing-12-month adjusted-payout ERP |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | Financial bills are included in Nu’s available operating funding and the margin facility is collateralized by securities; classifying both as explicit debt contradicted the bank-funding policy. Correct `L` from 25.773366% to 0%. | Confirmed | Yes | O1 `−$2.33`; O2 `−$1.49`; O3 `−$0.87`; O4 `−$0.53`; O5 `−$0.48`; O6 `$0.00`; weighted `−$1.06`, estimates |
| R2 | Calculation error | Growth inputs were transcribed outside the retained outcome definitions: O1 Y4/Y5, O2 Y5, O3 Y1, and O4 Y4. Correct to the nearest defined boundary. | Confirmed | Yes | O1 `+$0.66`; O2 `+$0.18`; O3 `−$0.15`; O4 `+$0.06`; O5/O6 `$0.00`; weighted `+$0.05`, reproduced calculations |
| R3 | Assumption | Branchless architecture produces low cost but has no evidenced barrier against digital rivals; Nu acknowledges similar technology can be independently developed. Reclassify it as capability/result and end O5 terminal excess returns. | Confirmed | Yes | O5 `−$0.51`; other outcomes `$0.00`; weighted `−$0.04`, estimate |
| R4 | Calculation error | Terminal returns used common NI rather than NOPAT. Corrected NOPAT tests are shown; after R1, financial funding is operating and NI equals NOPAT for this test. | Confirmed | Yes | `$0.00` for every outcome and weighted value; metric-only correction |
| R5 | Assumption | ARPAC is solved as a residual from predetermined revenue and active customers, so it is not an independent revenue driver. | Confirmed | No | Cannot compute without sourced country-level active-customer and ARPAC paths |
| R6 | Assumption | The model contains an invested-capital roll-forward, not a complete operating bank balance sheet; a full assets-liabilities-equity balance test is unavailable. | Confirmed | No | Cannot compute without product-level asset, funding, and regulatory-capital schedules |
| R7 | Assumption | Filed Q3 diluted weighted-average shares are 4,881.109m versus the 4,884.941m valuation-date construction. Current basic shares plus current dilution remains better supported. | Rejected | No | Alternative effects: O1 `+$0.02`; O2 `+$0.02`; O3 `+$0.01`; O4 `+$0.01`; O5 `$0.00`; O6 `$0.00`; weighted `+$0.01`, estimate |
| R8 | Assumption | The `$2.1bn` holdco cash-and-securities balance might be distributable, but entity restrictions and planned growth use are undisclosed. | Unresolved | No | Upper bound O1–O5 `+$0.43` each; O6 `$0.00`; weighted `+$0.43`; not combined with corrected value |
| R9 | Calculation error | O6 used linear half-year discounting instead of the square root of `1+r`. | Confirmed | No—immaterial | O6 and weighted reported effects `$0.00`; unfloored effect `−$0.00123` |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Global platform | $30.24 | **$28.57** |
| O2 LatAm replication | $24.99 | **$23.68** |
| O3 Brazil compounder | $17.60 | **$16.58** |
| O4 Credit retrenchment | $7.57 | **$7.10** |
| O5 Competitive erosion | $5.93 | **$4.94** |
| O6 Capital failure | $0.00 | **$0.00** |
| **Probability-weighted** | **$18.09** | **$17.03** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Global platform | 0.08 | **$28.57** |
| O2 | LatAm replication | 0.27 | **$23.68** |
| O3 | Brazil compounder | 0.42 | **$16.58** |
| O4 | Credit retrenchment | 0.14 | **$7.10** |
| O5 | Competitive erosion | 0.08 | **$4.94** |
| O6 | Capital failure | 0.01 | **$0.00** |
| **Weighted** | **Scenario value** | **1.00** | **$17.03** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.08 → 0.08 | $30.24 → $27.91 |
| R1 | O2 | 0.27 → 0.27 | $24.99 → $23.50 |
| R1 | O3 | 0.42 → 0.42 | $17.60 → $16.73 |
| R1 | O4 | 0.14 → 0.14 | $7.57 → $7.04 |
| R1 | O5 | 0.08 → 0.08 | $5.93 → $5.45 |
| R1 | Weighted | 1.00 → 1.00 | $18.09 → $17.03 |
| R2 | O1 | 0.08 → 0.08 | $27.91 → $28.57 |
| R2 | O2 | 0.27 → 0.27 | $23.50 → $23.68 |
| R2 | O3 | 0.42 → 0.42 | $16.73 → $16.58 |
| R2 | O4 | 0.14 → 0.14 | $7.04 → $7.10 |
| R2 | Weighted | 1.00 → 1.00 | $17.03 → $17.07 |
| R3 | O5 | 0.08 → 0.08 | $5.45 → $4.94 |
| R3 | Weighted | 1.00 → 1.00 | $17.07 → $17.03 |
| R4 | O1–O5 | Unchanged | Unchanged; NOPAT metric correction only |