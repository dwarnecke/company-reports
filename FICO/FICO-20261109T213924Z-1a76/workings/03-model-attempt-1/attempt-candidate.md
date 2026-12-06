Constants — `r = 9.29% = 4.88%` Treasury nominal 10-year par yield (2026-11-09) `+ 4.41%` Damodaran implied US ERP, trailing-12-month adjusted payout (2026-11-01); valuation date `2026-11-09`; security `Fair Isaac Corporation NYSE common stock (FICO)`; diluted shares `21.684871m`; excess assets `$104.023m`; `L = $5,285.000m debt / $1,335.922m operating invested capital = 3.956069`, or `395.6069%` of net investment; schedules are USD millions except ratios and per-share values.

# Fair Isaac Corporation — model stage

The probability-weighted scenario value is **$618.17 per share**. The five outcome values are $1,089.69, $682.06, $576.41, $106.84 and $0.00.

A source recheck corrected a preliminary rate error: Damodaran’s newest published adjusted-payout ERP is **4.41% for November 1**, not October’s 4.20%. All values below use the corrected 9.29% hurdle. Outcomes and probabilities are unchanged.

A second prominent limitation is financing. The weigh-stage narratives contemplated deleveraging in O1–O4, but the model policy requires `L` unless lender evidence supports a different marginal financing share. FICO’s covenant disclosure does not provide enough projected adjusted-EBITDA detail to derive a defensible alternative share. Consequently, the main schedules preserve the filing-date debt/invested-capital ratio and mechanically borrow more than each dollar of net investment. The required zero-net-borrowing values are therefore important cross-checks, not optional commentary.

## Evidence and calculation basis

Labels used below:

- **S** — sourced fact.
- **D** — derived with the calculation script.
- **J** — judgment constrained by the outcome definition and cited evidence.

Primary sources, all retrieved 2026-11-09 at approximately 16:20 CST:

1. **US Treasury, “Daily Treasury Par Yield Curve Rates,” 2026 table, November 9 row, 10-year column:** 4.88%. [Treasury rate table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) **S**
2. **Aswath Damodaran, “Equity Risk Premiums,” homepage ERP panel:** November 1, 2026 implied ERP of 4.41%, trailing 12 months with adjusted payout. [Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) **S**
3. **Fair Isaac, FY2026 Form 10-K**, filed November 6, 2026: cover; financial statements pp. 57–60; debt Note 7 pp. 68–70; revenue and restructuring pp. 71–76; compensation and segments pp. 80–86. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm) **S**
4. **Fair Isaac, FY2024 Form 10-K**, financial statements pp. 55–57 and segments pp. 80–82, for five-year historical ratios. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000162828024045719/fico-20240930.htm) **S**
5. **Fair Isaac, Q4 FY2026 Investor Presentation**, pp. 12–15 and 20–28, for ARR, DBNRR, bookings and segment trends. [Presentation](https://investors.fico.com/static-files/788abf33-04a2-4b2f-8ad9-9d9aa8690757) **S**
6. **Fair Isaac, Q4 FY2026 earnings-call transcript**, pp. 4–5 and 7–18, for score pricing, FY2027 tax target, Platform direction, services decline and capital allocation. [Transcript](https://investors.fico.com/static-files/bcb60a83-7b36-4f43-948d-d956c377939e) **S**
7. **Fair Isaac, Q4 FY2026 earnings release, “Outlook”:** no quantitative FY2027 revenue or earnings guidance. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm) **S**
8. **Federal Reserve, January 28, 2026 FOMC statement**, second paragraph: 2% longer-run inflation objective. [Federal Reserve](https://www.federalreserve.gov/newsevents/pressreleases/monetary20260128a.htm) **S**
9. **CBO, *The Budget and Economic Outlook: 2026 to 2036*, “Projections at a Glance—The US Economy”:** inflation converges near 2% by 2030 and stabilizes. [CBO](https://www.cbo.gov/publication/62105) **S**

The complete decimal-arithmetic calculation is reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/FICO/FICO-20261109T213924Z-1a76/workings/03-model-dcf.ps1). Its arithmetic control prints `2 + 3 = 5`; it uses repeated decimal multiplication for discount factors and no floating-point `Pow`.

## Starting balance sheet and valuation mechanics

Adjusted operating working capital is:

`602.946 AR + 43.199 other operating current assets − 34.672 AP − 122.267 accrued compensation − 85.912 other operating accruals − 222.074 deferred revenue = $181.220m`. **D**

Net other operating assets are:

`26.418 ROU assets + 791.867 goodwill + 95.663 deferred-tax assets + 100.547 other assets − 18.816 lease liabilities − 88.119 other liabilities = $907.560m`. **D**

Opening operating invested capital is:

`$150.000m minimum operating cash + $181.220m NWC + $97.142m net PPE + $907.560m other operating assets = $1,335.922m`. **D/J**

The $65 million litigation accrual, interest payable, equity-sale receivable and deferred-compensation securities and obligations are excluded from operating working capital. The latter securities are not added to excess assets because their paired employee obligation would otherwise be omitted.

Excess assets comprise $67.599 million excess cash and the $47.927 million equity-sale receivable less its $11.503 million deferred-tax liability, or $104.023 million. Collection of the receivable remains a limitation. **S/D**

For O1–O4:

- `NWCt = outcome NWC ratio × revenue`.
- `PPEt = PPEt−1 + capex − D&A`.
- `ICt = $150m operating cash + NWCt + PPEt + $907.560m`.
- `Net borrowingt = L × (capex − D&A + ΔNWC + other reinvestment)`.
- `Debtt = Debtt−1 + net borrowing`.
- Interest is charged on opening debt.
- `Owner cash = common NI + D&A − capex − ΔNWC − other reinvestment + net borrowing`.
- SBC remains an operating expense and is not added back.
- No acquisitions, dividends or buyback accretion are modeled; shares remain constant.
- Because this is an equity-cash-flow model after interest and net borrowing, debt is not subtracted again.
- Excess-asset income is removed by forecasting only operating income less interest and tax; excess assets are added once at valuation.

## Assumption register

### Outcome operating drivers

All paths are annual P1 through P10 percentages. Figures are **J**, constrained by the prior outcome definitions and primary evidence in sources 3, 5–7.

| Outcome | Driver paths, P1→P10 |
|---|---|
| O1 Direct expansion | Scores volume: `0, 3, 5, 4, 3, 2.5, 2, 1.5, 1.5, 1.5`; Scores price/mix: `5, 6, 6, 5, 4, 3.5, 3, 2.5, 2, 1.5`; Platform: `35, 30, 25, 20, 18, 15, 12, 10, 8, 5`; legacy: `−18, −15, −12, −10, −8, −6, −4, −3, −2, −1`; services: `−20, −10, −5, 0, 2, 2, 2, 2, 2, 2`. |
| O2 Contracted durability | Scores volume: `−4, 0, 1, 1, 1.5, 1.5, 1.5, 1, 1, 1`; price/mix: `2, 2, 2.5, 2.5, 2.5, 2, 2, 2, 1.5, 1.5`; Platform: `25, 22, 18, 15, 12, 10, 8, 7, 6, 4`; legacy: `−18, −15, −12, −10, −8, −6, −4, −3, −2, −1`; services: `−25, −10, −5, 0, 2, 2, 2, 2, 2, 2`. |
| O3 Software pivot | Scores volume: `−10, −12, −10, −8, −5, −2, 0, 0, 0.5, 0.5`; price/mix: `−2, −3, −2, 0, 1, 1, 1, 1, 1, 1`; Platform: `40, 35, 30, 25, 22, 18, 15, 12, 9, 5`; legacy: `−20, −18, −15, −12, −10, −8, −6, −5, −4, −2`; services: `−30, −15, −10, −5, 0, 1, 1, 1, 1, 1`. |
| O4 Core erosion | Scores volume: `−15, −18, −15, −10, −8, −3, 0, 0, 1, 0`; price/mix: `−8, −10, −8, −5, −3, 0, 1, 1, 1, 1`; Platform: `15, 10, 8, 6, 5, 4, 3, 3, 2.5, 2`; legacy: `−22, −20, −18, −15, −12, −10, −8, −6, −5, −3`; services: `−35, −20, −10, −5, 0, 0, 0, 0, 0, 0`. |
| O5 Financing distress | P1/P2 revenue `$1,832m/$1,177m`; Scores `$1,053m/$505m`; Platform `$451m/$451m`; legacy `$284m/$199m`; services `$44m/$22m`. Ordinary borrowing is unavailable. |

### Margins and financing

| Assumption | Unit and period | Values | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Scores segment margin | % of Scores revenue, P1→P10 | O1 `90→88.5`; O2 `89→86`; O3 `87→72`; O4 `85,82,78,76,74,72,71,70,70,70` | O1–O4 | FY2022–26 filed margins were 87.65%–90.17%. **S/J** Regulatory choice and bureau power drive the downside. |
| Software segment margin | % of Software revenue | O1 `30,32,34,36,38,39,40,40,39,38`; O2 `29,31,33,35,36,36,36,35,35,34`; O3 `30,33,36,39,42,44,45,46,48,51`; O4 `24,24,25,27,29,31,33,34,35,36` | O1–O4 | FY2022–26 range 27.31%–32.61%; Platform DBNRR 156% but management gave no margin target. O3’s 51% is a high-uncertainty outcome condition supported only if installed Platform switching costs permit substantial scale economics. **S/J** |
| Central corporate expense | % of total revenue | O1 `14.5→11`; O2 `15→12.5`; O3 `15→10.5`; O4 `17→13` | O1–O4 | Derived residual allocation; no separate filed central-cost forecast. **J** |
| Tax | % positive pretax income | 26%; no benefit recorded on forecast losses | All | Management FY2027 operating tax target; long-run judgment. **S/J** |
| Interest rate | % opening debt | O1 `5.64→6.0`; O2 `5.64→6.25`; O3 `5.64→6.8`; O4 `6.0` then `6.25`; O5 `8%,10%` | All | Filed instruments range from 4.0% to 6.25%; revolver and term-loan effective rates were 5.873% and 5.761%. O3–O5 spreads are judgments. **S/J** |
| Marginal financing share `L` | Debt / operating invested capital | `395.6069%` | O1–O4 | Required policy convention from filed debt and derived IC. Exact covenant EBITDA is unavailable; resulting debt paths are uncertain. **D/J** |
| O5 recovery | Common recovery | `$0` | O5 | Debt remains far above operating assets after severe impairment; zero common recovery is a conservative judgment, not a sourced liquidation appraisal. **J** |

### Reinvestment and terminal assumptions

| Assumption | Values | Evidence and uncertainty |
|---|---|---|
| D&A/revenue | O1/O2 `0.7%`; O3 `0.8%→1.0%`; O4 `0.7%`; O5 `1.0%` | Filed FY2022–26 range 0.66%–1.49%. **S/J** |
| Capex/revenue | O1 `1.8,1.9,1.9,1.8,1.7,1.6,1.5,1.5,1.5,1.5`; O2 `1.7,1.7,1.7,1.6,1.6,1.5,1.5,1.4,1.4,1.4`; O3 `2.2,2.3,2.3,2.2,2.1,2.0,1.9,1.8,1.7,1.6`; O4 `1.2,1.2,1.1,1.1,1.0…`; O5 `1.0%,0.5%` | Filed FY2022–26 range 0.28%–1.98%, including capitalized internal-use software. O3 temporarily exceeds history to support Platform development. **S/J** |
| Operating NWC/revenue | O1 `7.0→6.0%`; O2 `7.2→6.5%`; O3 `8.0→7.0%`; O4 `9.0→8.0%`; O5 `11.8%,15%` | FY2022–26 working-capital investment/revenue ranged from a 4.19% use to a 2.02% release; FY2026 was distorted by settlement and restructuring accruals. **S/J** |
| SBC/revenue | O1 `7.0→5.0%`; O2 `7.2→5.5%`; O3 `7.5→5.5%`; O4 `8.0→5.5%`; O5 `8%` | FY2022–26 range 7.32%–8.70%. SBC is already expensed. **S/J** |
| Other reinvestment | `$0` | No separately identified recurring item beyond capex and working capital. Capitalized internal-use software is in capex. **J** |
| Partition inflation | 2% annually | Federal Reserve long-run objective. **S/J** |
| Terminal growth | O1–O3 `3%`; O4 `2%`; none for O5 | Below approximately 3.8% nominal macro growth implied by CBO real-growth/inflation context; O4 is limited to inflation-like growth. **J** |
| Diluted shares | `21.684871m`, constant | October 23 actual shares plus outstanding dilutive awards at target and treasury-stock option dilution. **S/D/J** |
| Excess assets | `$104.023m` | Added once; no forecast income. **S/D** |

## Period 1 construction

P1 runs from November 9, 2026 through November 8, 2027. Because FICO issued no quantitative quarterly guidance, each outcome’s annual P1 totals are accrued uniformly across the 365 future days. This is a timing convention, not a claim of quarterly seasonality.

Cash generated or spent from October 1 through November 8, 2026 is already elapsed and is not counted as a future receipt. No reliable primary disclosure measures that 39-day amount, so the September 30 balance sheet is left unadjusted. This creates a stated opening-balance timing limitation.

### Component build

Each cell is `revenue / operating income / capex / D&A / tax`, USD millions. **D**

| Outcome | 11/9–12/31, 53 days | FY27 Q2, 90 days | FY27 Q3, 91 days | FY27 Q4, 92 days | 10/1–11/8/27, 39 days | P1 total |
|---|---|---|---|---|---|---|
| O1 | 389.9 / 211.6 / 7.0 / 2.7 / 43.8 | 662.0 / 359.3 / 11.9 / 4.6 / 74.3 | 669.4 / 363.3 / 12.0 / 4.7 / 75.1 | 676.8 / 367.3 / 12.2 / 4.7 / 76.0 | 286.9 / 155.7 / 5.2 / 2.0 / 32.2 | 2,684.9 / 1,457.1 / 48.3 / 18.8 / 301.3 |
| O2 | 366.1 / 192.2 / 6.2 / 2.6 / 38.7 | 621.7 / 326.4 / 10.6 / 4.4 / 65.8 | 628.6 / 330.0 / 10.7 / 4.4 / 66.5 | 635.5 / 333.6 / 10.8 / 4.4 / 67.2 | 269.4 / 141.4 / 4.6 / 1.9 / 28.5 | 2,521.2 / 1,323.7 / 42.9 / 17.6 / 266.7 |
| O3 | 350.5 / 173.2 / 7.7 / 2.8 / 33.8 | 595.2 / 294.1 / 13.1 / 4.8 / 57.4 | 601.8 / 297.4 / 13.2 / 4.8 / 58.0 | 608.4 / 300.6 / 13.4 / 4.9 / 58.6 | 257.9 / 127.4 / 5.7 / 2.1 / 24.9 | 2,413.8 / 1,192.7 / 53.1 / 19.3 / 232.6 |
| O4 | 309.3 / 136.1 / 3.7 / 2.2 / 23.4 | 525.2 / 231.1 / 6.3 / 3.7 / 39.8 | 531.0 / 233.7 / 6.4 / 3.7 / 40.2 | 536.8 / 236.2 / 6.4 / 3.8 / 40.6 | 227.6 / 100.1 / 2.7 / 1.6 / 17.2 | 2,129.9 / 937.2 / 25.6 / 14.9 / 161.2 |
| O5 | 266.0 / 39.9 / 2.7 / 2.7 / 0 | 451.7 / 67.8 / 4.5 / 4.5 / 0 | 456.7 / 68.5 / 4.6 / 4.6 / 0 | 461.8 / 69.3 / 4.6 / 4.6 / 0 | 195.7 / 29.4 / 2.0 / 2.0 / 0 | 1,832.0 / 274.8 / 18.3 / 18.3 / 0 |

### Guidance, run rate and target comparison

The latest-quarter annualized run rates excluding the $65 million settlement and $27.293 million restructuring charge are: revenue $2,628.0 million; normalized operating margin 54.64%; capex $39.376 million; D&A $18.380 million; effective tax 26.3%. Management’s only numerical P1 operating target among these lines is a 26% tax rate. **S/D**

| Outcome | Line | FY2027 guidance | Q4 annualized run rate | Management target/contract | P1 model |
|---|---|---|---:|---|---:|
| O1 | Revenue | None | 2,628.0 | “Very high” Platform growth; Preferred price is $10 but has no disclosed committed volume | 2,684.9 |
| O1 | Operating margin | None | 54.64% | Directional Software improvement only | 54.3% |
| O1 | Capex | None | 39.376 | None | 48.3 |
| O1 | D&A | None | 18.380 | None | 18.8 |
| O1 | Tax | None | 26.3% | 26% | 26.0% |
| O2 | Revenue | None | 2,628.0 | Same qualitative Platform/services statements | 2,521.2 |
| O2 | Operating margin | None | 54.64% | No numerical target | 52.5% |
| O2 | Capex | None | 39.376 | None | 42.9 |
| O2 | D&A | None | 18.380 | None | 17.6 |
| O2 | Tax | None | 26.3% | 26% | 26.0% |
| O3 | Revenue | None | 2,628.0 | High Platform growth and services contraction | 2,413.8 |
| O3 | Operating margin | None | 54.64% | No numerical Software-margin target | 49.4% |
| O3 | Capex | None | 39.376 | None | 53.1 |
| O3 | D&A | None | 18.380 | None | 19.3 |
| O3 | Tax | None | 26.3% | 26% | 26.0% |
| O4 | Revenue | None | 2,628.0 | No signed downside-volume target | 2,129.9 |
| O4 | Operating margin | None | 54.64% | None | 44.0% |
| O4 | Capex | None | 39.376 | None | 25.6 |
| O4 | D&A | None | 18.380 | None | 14.9 |
| O4 | Tax | None | 26.3% | 26% | 26.0% |
| O5 | Revenue | None | 2,628.0 | No distress target | 1,832.0 |
| O5 | Operating margin | None | 54.64% | None | 15.0% |
| O5 | Capex | None | 39.376 | None | 18.3 |
| O5 | D&A | None | 18.380 | None | 18.3 |
| O5 | Tax | None | 26.3% | 26% operating target; inapplicable after loss | 0% |

Required deviation explanations:

- O1 capex is 22.7% above the run rate because the direct-channel and 10T expansion path requires additional internal-use software and implementation work.
- O3 capex is 34.9% above the run rate because Platform must become the replacement engine; without that reinvestment, the outcome’s mechanism lacks operational support.
- O4 revenue, margin, capex and D&A are respectively 19.0%, 19.5%, 35.1% and 18.9% below their run rates. The outcome assumes immediate score-price/share erosion, lower software implementation, and retrenchment while the company remains solvent.
- O5 revenue, margin and capex are 30.3%, 72.5% and 53.5% below their run rates. These are the operating impairment that causes the financing event. No tax benefit is recognized because realization is uncertain.
- No modeled revenue is more than 2% above a numerical company guidance midpoint because FICO issued no midpoint.

# O1 — Direct expansion

The representative path has operational GSE/direct enablement by P3, increasing funded-loan presence, 10T/direct pricing economics and Platform growth. P10 revenue is $5.416 billion and pre-borrowing owner cash is approximately 34% of revenue. Value is **$1,089.69 per share**, or **$1,002.38** with net borrowing set to zero.

### Income schedule — D

| P | End date | Scores | Platform | Legacy | Services | Revenue | Growth | Op. income | Margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,734.8 | 580.3 | 310.2 | 59.6 | 2,684.9 | 5.9% | 1,457.1 | 54.3% | 298.1 | 301.3 | 857.7 |
| 2 | 2028-11-08 | 1,894.1 | 754.4 | 263.7 | 53.7 | 2,965.8 | 10.5% | 1,641.9 | 55.4% | 314.8 | 345.0 | 982.0 |
| 3 | 2029-11-08 | 2,108.1 | 943.0 | 232.0 | 51.0 | 3,334.1 | 12.4% | 1,885.1 | 56.5% | 331.8 | 403.9 | 1,149.5 |
| 4 | 2030-11-08 | 2,302.1 | 1,131.6 | 208.8 | 51.0 | 3,693.4 | 10.8% | 2,115.6 | 57.3% | 351.3 | 458.7 | 1,305.6 |
| 5 | 2031-11-08 | 2,466.0 | 1,335.2 | 192.1 | 52.0 | 4,045.3 | 9.5% | 2,338.5 | 57.8% | 364.8 | 513.2 | 1,460.6 |
| 6 | 2032-11-08 | 2,616.1 | 1,535.5 | 180.6 | 53.0 | 4,385.3 | 8.4% | 2,531.3 | 57.7% | 377.8 | 559.9 | 1,593.6 |
| 7 | 2033-11-08 | 2,748.5 | 1,719.8 | 173.4 | 54.1 | 4,695.7 | 7.1% | 2,689.0 | 57.3% | 391.1 | 597.5 | 1,700.4 |
| 8 | 2034-11-08 | 2,859.4 | 1,891.8 | 168.2 | 55.2 | 4,974.6 | 5.9% | 2,808.3 | 56.5% | 403.4 | 625.3 | 1,779.6 |
| 9 | 2035-11-08 | 2,960.4 | 2,043.1 | 164.8 | 56.3 | 5,224.6 | 5.0% | 2,916.9 | 55.8% | 416.9 | 650.0 | 1,850.1 |
| 10 | 2036-11-08 | 3,049.9 | 2,145.3 | 163.1 | 57.4 | 5,415.7 | 3.7% | 3,002.4 | 55.4% | 430.3 | 668.7 | 1,903.3 |

### Owner-cash bridge and operating balance sheet — D

Other identified reinvestment is zero in every period.

| P | NI | D&A | Capex | ΔWC | Net investment | Net borrowing | Owner cash | PV | NWC | Net PPE | Invested capital | Debt | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 857.7 | 18.8 | 48.3 | 6.7 | 36.3 | 143.4 | 964.8 | 882.8 | 187.9 | 126.7 | 1,372.2 | 5,428.4 | 187.9 |
| 2 | 982.0 | 20.8 | 56.3 | 13.7 | 49.3 | 195.1 | 1,127.8 | 944.2 | 201.7 | 162.3 | 1,421.5 | 5,623.5 | 198.7 |
| 3 | 1,149.5 | 23.3 | 63.3 | 18.4 | 58.4 | 231.0 | 1,322.1 | 1,012.8 | 220.1 | 202.3 | 1,479.9 | 5,854.5 | 213.4 |
| 4 | 1,305.6 | 25.9 | 66.5 | 16.3 | 57.0 | 225.3 | 1,474.0 | 1,033.2 | 236.4 | 242.9 | 1,536.8 | 6,079.9 | 225.3 |
| 5 | 1,460.6 | 28.3 | 68.8 | 14.4 | 54.9 | 217.1 | 1,622.8 | 1,040.8 | 250.8 | 283.4 | 1,591.7 | 6,297.0 | 234.6 |
| 6 | 1,593.6 | 30.7 | 70.2 | 16.7 | 56.2 | 222.2 | 1,759.6 | 1,032.6 | 267.5 | 322.8 | 1,647.9 | 6,519.1 | 245.6 |
| 7 | 1,700.4 | 32.9 | 70.4 | 14.2 | 51.8 | 205.0 | 1,853.6 | 995.3 | 281.7 | 360.4 | 1,699.7 | 6,724.1 | 253.6 |
| 8 | 1,779.6 | 34.8 | 74.6 | 16.7 | 56.5 | 223.6 | 1,946.7 | 956.4 | 298.5 | 400.2 | 1,756.2 | 6,947.7 | 258.7 |
| 9 | 1,850.1 | 36.6 | 78.4 | 15.0 | 56.8 | 224.7 | 2,018.0 | 907.2 | 313.5 | 442.0 | 1,813.0 | 7,172.4 | 261.2 |
| 10 | 1,903.3 | 37.9 | 81.2 | 11.5 | 54.8 | 216.8 | 2,065.3 | 849.5 | 324.9 | 485.3 | 1,867.8 | 7,389.2 | 270.8 |

### Partition-rule tests — D/J

Thresholds: direct enablement by P3; at P5 and P10 FICO share ≥70%, real Scores revenue ≥1.25× FY2026 and real pre-borrowing owner cash ≥1.00×. Distress must remain absent.

| P | FICO share | Direct | Real Scores | Real owner cash | Platform ARR share | Software/Score OI | Distress | Due-test pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 65% | 0 | 1.029 | 0.931 | 65.2% | 0.183 | 0 | — |
| 2 | 70% | 0 | 1.102 | 1.036 | 74.1% | 0.200 | 0 | — |
| 3 | 75% | 1 | 1.202 | 1.188 | 80.3% | 0.217 | 0 | **1** |
| 4 | 78% | 1 | 1.287 | 1.333 | 84.4% | 0.239 | 0 | — |
| 5 | 80% | 1 | 1.352 | 1.472 | 87.4% | 0.267 | 0 | **1** |
| 6 | 81% | 1 | 1.406 | 1.578 | 89.5% | 0.291 | 0 | — |
| 7 | 82% | 1 | 1.448 | 1.659 | 90.8% | 0.315 | 0 | — |
| 8 | 83% | 1 | 1.477 | 1.700 | 91.8% | 0.331 | 0 | — |
| 9 | 84% | 1 | 1.499 | 1.734 | 92.5% | 0.335 | 0 | — |
| 10 | 85% | 1 | 1.514 | 1.753 | 92.9% | 0.333 | 0 | **1** |

### Terminal value and valuation — D

| Terminal item | Value |
|---|---:|
| Growth | 3.0% |
| Revenue / operating income / common NI | 5,578.2 / 3,092.5 / 1,960.4 |
| D&A / capex / ΔWC | 39.0 / 83.7 / 9.7 |
| Net investment / net borrowing / owner cash | 54.4 / 215.1 / 2,121.1 |
| Terminal value / PV terminal | 33,721.6 / 13,870.9 |
| PV P1–P10 / excess assets | 9,654.8 / 104.0 |
| Equity value / per share | 23,629.7 / **$1,089.69** |
| Per share at 8.29% / 10.29% | $1,306.86 / $932.47 |
| Per share, zero net borrowing | **$1,002.38** |
| Per share, P5 ratios held through P10 | $1,259.55 |
| Terminal reinvestment rate | 2.38% |
| Implied `g/reinvestment` RONIC / balance-sheet RONIC | 126.26% / 122.58% |

The terminal return exceeds `r` because the path retains the research-stage structural moats of embedded score-model workflows and validation history, brand/trust, protected trade-secret know-how and installed Platform switching costs. Classic’s time-boxed regulatory eligibility is not relied upon for terminal excess returns.

# O2 — Contracted durability

Bespoke arrangements retain majority FICO use while Vantage remains material. Platform offsets legacy runoff without becoming the principal consolidated engine. Value is **$682.06 per share**, or **$628.20** with zero net borrowing.

### Income schedule — D

| P | End date | Scores | Platform | Legacy | Services | Revenue | Growth | Op. income | Margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,617.9 | 537.3 | 310.2 | 55.9 | 2,521.2 | −0.5% | 1,323.7 | 52.5% | 298.1 | 266.7 | 759.0 |
| 2 | 2028-11-08 | 1,650.2 | 655.5 | 263.7 | 50.3 | 2,619.7 | 3.9% | 1,381.1 | 52.7% | 317.8 | 276.5 | 786.9 |
| 3 | 2029-11-08 | 1,708.4 | 773.5 | 232.0 | 47.8 | 2,761.7 | 5.4% | 1,464.3 | 53.0% | 335.9 | 293.4 | 835.0 |
| 4 | 2030-11-08 | 1,768.6 | 889.5 | 208.8 | 47.8 | 2,914.7 | 5.5% | 1,555.2 | 53.4% | 352.8 | 312.6 | 889.7 |
| 5 | 2031-11-08 | 1,840.0 | 996.3 | 192.1 | 48.8 | 3,077.1 | 5.6% | 1,646.1 | 53.5% | 361.3 | 334.1 | 950.8 |
| 6 | 2032-11-08 | 1,905.0 | 1,095.9 | 180.6 | 49.7 | 3,231.2 | 5.0% | 1,721.2 | 53.3% | 370.1 | 351.3 | 999.8 |
| 7 | 2033-11-08 | 1,972.2 | 1,183.6 | 173.4 | 50.7 | 3,379.9 | 4.6% | 1,786.9 | 52.9% | 378.3 | 366.2 | 1,042.3 |
| 8 | 2034-11-08 | 2,031.8 | 1,266.4 | 168.2 | 51.7 | 3,518.1 | 4.1% | 1,837.9 | 52.2% | 386.6 | 377.3 | 1,074.0 |
| 9 | 2035-11-08 | 2,082.9 | 1,342.4 | 164.8 | 52.8 | 3,642.8 | 3.5% | 1,881.9 | 51.7% | 394.1 | 386.8 | 1,101.0 |
| 10 | 2036-11-08 | 2,135.3 | 1,396.1 | 163.1 | 53.8 | 3,748.3 | 2.9% | 1,916.2 | 51.1% | 402.4 | 393.6 | 1,120.2 |

### Owner-cash bridge and operating balance sheet — D

| P | NI | D&A | Capex | ΔWC | Net investment | Net borrowing | Owner cash | PV | NWC | Net PPE | Invested capital | Debt | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 759.0 | 17.6 | 42.9 | 0.3 | 25.5 | 101.0 | 834.4 | 763.5 | 181.5 | 122.4 | 1,361.4 | 5,386.0 | 181.5 |
| 2 | 786.9 | 18.3 | 44.5 | 4.5 | 30.7 | 121.3 | 877.5 | 734.7 | 186.0 | 148.6 | 1,392.1 | 5,507.3 | 183.4 |
| 3 | 835.0 | 19.3 | 46.9 | 7.3 | 34.9 | 138.2 | 938.3 | 718.8 | 193.3 | 176.2 | 1,427.0 | 5,645.5 | 187.8 |
| 4 | 889.7 | 20.4 | 46.6 | 7.8 | 34.0 | 134.6 | 990.3 | 694.2 | 201.1 | 202.4 | 1,461.1 | 5,780.1 | 189.5 |
| 5 | 950.8 | 21.5 | 49.2 | 8.1 | 35.8 | 141.7 | 1,056.7 | 677.7 | 209.2 | 230.1 | 1,496.9 | 5,921.8 | 190.8 |
| 6 | 999.8 | 22.6 | 48.5 | 7.2 | 33.1 | 130.9 | 1,097.6 | 644.1 | 216.5 | 255.9 | 1,530.0 | 6,052.8 | 193.9 |
| 7 | 1,042.3 | 23.7 | 50.7 | 6.6 | 33.6 | 133.0 | 1,141.7 | 613.0 | 223.1 | 283.0 | 1,563.6 | 6,185.8 | 196.0 |
| 8 | 1,074.0 | 24.6 | 49.3 | 5.6 | 30.2 | 119.6 | 1,163.3 | 571.6 | 228.7 | 307.6 | 1,593.8 | 6,305.4 | 197.0 |
| 9 | 1,101.0 | 25.5 | 51.0 | 8.1 | 33.6 | 133.0 | 1,200.3 | 539.6 | 236.8 | 333.1 | 1,627.5 | 6,438.3 | 200.4 |
| 10 | 1,120.2 | 26.2 | 52.5 | 6.9 | 33.1 | 130.9 | 1,218.1 | 501.0 | 243.6 | 359.3 | 1,660.5 | 6,569.3 | 206.2 |

### Partition-rule tests — D/J

O1 fails because direct enablement is absent. O2 requires FICO share ≥50%, real Scores ≥0.80 and real pre-borrow owner cash ≥0.70 at P5 and P10.

| P | FICO share | Direct | Real Scores | Real owner cash | Platform ARR share | Software/Score OI | Distress | Due-test pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 62% | 0 | 0.960 | 0.831 | 63.4% | 0.182 | 0 | — |
| 2 | 59% | 0 | 0.960 | 0.840 | 71.3% | 0.206 | 0 | — |
| 3 | 58% | 0 | 0.974 | 0.871 | 76.9% | 0.231 | 0 | **O1: 0** |
| 4 | 57% | 0 | 0.989 | 0.914 | 81.0% | 0.259 | 0 | — |
| 5 | 56% | 0 | 1.009 | 0.958 | 83.8% | 0.278 | 0 | **1** |
| 6 | 55% | 0 | 1.024 | 0.992 | 85.9% | 0.288 | 0 | — |
| 7 | 54% | 0 | 1.039 | 1.015 | 87.2% | 0.297 | 0 | — |
| 8 | 53% | 0 | 1.050 | 1.030 | 88.3% | 0.296 | 0 | — |
| 9 | 52% | 0 | 1.055 | 1.032 | 89.1% | 0.305 | 0 | — |
| 10 | 52% | 0 | 1.060 | 1.031 | 89.5% | 0.299 | 0 | **1** |

### Terminal value and valuation — D

| Terminal item | Value |
|---|---:|
| Growth | 3.0% |
| Revenue / operating income / common NI | 3,860.8 / 1,973.7 / 1,156.7 |
| D&A / capex / ΔWC | 27.0 / 54.1 / 7.3 |
| Net investment / net borrowing / owner cash | 34.3 / 135.8 / 1,258.2 |
| Terminal value / PV terminal | 20,003.4 / 8,228.1 |
| PV P1–P10 / excess assets | 6,458.2 / 104.0 |
| Equity value / per share | 14,790.3 / **$682.06** |
| Per share at 8.29% / 10.29% | $811.72 / $588.00 |
| Per share, zero net borrowing | **$628.20** |
| Per share, P5 ratios held through P10 | $743.28 |
| Reinvestment rate / implied RONIC / BS RONIC | 2.35% / 127.62% / 123.90% |

Terminal excess returns rest on structural score-workflow switching costs, validation history, brand/trust and installed Platform switching costs. Classic regulatory eligibility and undisclosed patent lives are not treated as perpetual.

# O3 — Software pivot

Score economics decline, but Platform becomes the principal Software ARR and profit engine. The model deliberately raises Software margin to 51% by P10; that is the high-uncertainty condition needed for the path to preserve the outcome’s stated owner-cash economics. Value is **$576.41 per share**, or **$523.51** with zero net borrowing.

### Income schedule — D

| P | End date | Scores | Platform | Legacy | Services | Revenue | Growth | Op. income | Margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,457.3 | 601.8 | 302.6 | 52.2 | 2,413.8 | −4.8% | 1,192.7 | 49.4% | 298.1 | 232.6 | 662.0 |
| 2 | 2028-11-08 | 1,243.9 | 812.4 | 248.1 | 44.3 | 2,348.8 | −2.7% | 1,068.9 | 45.5% | 333.4 | 191.2 | 544.3 |
| 3 | 2029-11-08 | 1,097.1 | 1,056.1 | 210.9 | 39.9 | 2,404.1 | 2.4% | 1,033.6 | 43.0% | 357.4 | 175.8 | 500.4 |
| 4 | 2030-11-08 | 1,009.4 | 1,320.2 | 185.6 | 37.9 | 2,553.1 | 6.2% | 1,077.6 | 42.2% | 377.9 | 181.9 | 517.8 |
| 5 | 2031-11-08 | 968.5 | 1,610.6 | 167.1 | 37.9 | 2,784.0 | 9.0% | 1,183.9 | 42.5% | 394.9 | 205.1 | 583.9 |
| 6 | 2032-11-08 | 958.6 | 1,900.5 | 153.7 | 38.3 | 3,051.1 | 9.6% | 1,298.4 | 42.6% | 412.3 | 230.4 | 655.7 |
| 7 | 2033-11-08 | 968.2 | 2,185.6 | 144.5 | 38.7 | 3,336.9 | 9.4% | 1,425.0 | 42.7% | 424.4 | 260.2 | 740.5 |
| 8 | 2034-11-08 | 977.9 | 2,447.8 | 137.2 | 39.1 | 3,602.0 | 7.9% | 1,534.5 | 42.6% | 436.3 | 285.5 | 812.7 |
| 9 | 2035-11-08 | 992.6 | 2,668.1 | 131.8 | 39.5 | 3,832.0 | 6.4% | 1,666.0 | 43.5% | 447.3 | 316.9 | 901.8 |
| 10 | 2036-11-08 | 1,007.5 | 2,801.6 | 129.1 | 39.9 | 3,978.1 | 3.8% | 1,822.7 | 45.8% | 458.8 | 354.6 | 1,009.3 |

### Owner-cash bridge and operating balance sheet — D

| P | NI | D&A | Capex | ΔWC | Net investment | Net borrowing | Owner cash | PV | NWC | Net PPE | Invested capital | Debt | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 662.0 | 19.3 | 53.1 | 11.9 | 45.7 | 180.7 | 797.1 | 729.3 | 193.1 | 130.9 | 1,381.6 | 5,465.7 | 181.0 |
| 2 | 544.3 | 18.8 | 54.0 | −5.2 | 30.0 | 118.8 | 633.1 | 530.0 | 187.9 | 166.2 | 1,411.6 | 5,584.5 | 176.2 |
| 3 | 500.4 | 21.6 | 55.3 | 2.0 | 35.7 | 141.1 | 605.8 | 464.1 | 189.9 | 199.8 | 1,447.3 | 5,725.7 | 175.5 |
| 4 | 517.8 | 23.0 | 56.2 | 9.2 | 42.4 | 167.8 | 643.2 | 450.8 | 199.1 | 233.0 | 1,489.7 | 5,893.4 | 178.7 |
| 5 | 583.9 | 27.8 | 58.5 | 12.4 | 43.1 | 170.4 | 711.2 | 456.1 | 211.6 | 263.6 | 1,532.8 | 6,063.8 | 186.5 |
| 6 | 655.7 | 30.5 | 61.0 | 14.2 | 44.7 | 176.9 | 787.8 | 462.3 | 225.8 | 294.2 | 1,577.5 | 6,240.7 | 195.3 |
| 7 | 740.5 | 33.4 | 63.4 | 14.5 | 44.5 | 176.1 | 872.0 | 468.2 | 240.3 | 324.2 | 1,622.0 | 6,416.7 | 200.2 |
| 8 | 812.7 | 36.0 | 64.8 | 11.9 | 40.7 | 161.0 | 933.0 | 458.4 | 252.1 | 353.0 | 1,662.7 | 6,577.8 | 208.9 |
| 9 | 901.8 | 38.3 | 65.1 | 16.1 | 42.9 | 169.8 | 1,028.7 | 462.4 | 268.2 | 379.8 | 1,705.6 | 6,747.5 | 214.6 |
| 10 | 1,009.3 | 39.8 | 63.6 | 10.2 | 34.1 | 134.9 | 1,110.0 | 456.6 | 278.5 | 403.7 | 1,739.7 | 6,882.4 | 218.8 |

### Partition-rule tests — D/J

O1 and O2 fail because FICO share falls below their thresholds. O3 requires Platform to be the principal Software ARR at P5, and at P10 Software OI > Scores OI with real owner cash ≥0.80.

| P | FICO share | Direct | Real Scores | Real owner cash | Platform ARR share | Software/Score OI | Distress | Due-test pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 55% | 0 | 0.865 | 0.698 | 66.5% | 0.226 | 0 | — |
| 2 | 45% | 0 | 0.724 | 0.571 | 76.6% | 0.349 | 0 | — |
| 3 | 38% | 0 | 0.626 | 0.506 | 83.4% | 0.523 | 0 | O1: **0** |
| 4 | 32% | 0 | 0.564 | 0.508 | 87.7% | 0.746 | 0 | — |
| 5 | 28% | 0 | 0.531 | 0.566 | 90.6% | 1.009 | 0 | Platform test: **1**; O2: **0** |
| 6 | 25% | 0 | 0.515 | 0.627 | 92.5% | 1.264 | 0 | — |
| 7 | 22% | 0 | 0.510 | 0.700 | 93.8% | 1.468 | 0 | — |
| 8 | 20% | 0 | 0.505 | 0.761 | 94.7% | 1.668 | 0 | — |
| 9 | 18% | 0 | 0.503 | 0.831 | 95.3% | 1.881 | 0 | — |
| 10 | 15% | 0 | 0.500 | 0.925 | 95.6% | 2.088 | 0 | **1** |

The corrected schedule passes its own P10 test. An earlier audit version reached only 74.4% of real baseline owner cash and therefore did not belong in O3; the final path increases Platform margin scaling to make the operating path internally consistent. This is a reproduced model correction, not a probability change.

### Terminal value and valuation — D

| Terminal item | Value |
|---|---:|
| Growth | 3.0% |
| Revenue / operating income / common NI | 4,097.4 / 1,877.4 / 1,042.9 |
| D&A / capex / ΔWC | 41.0 / 65.6 / 8.4 |
| Net investment / net borrowing / owner cash | 32.9 / 130.3 / 1,140.3 |
| Terminal value / PV terminal | 18,128.8 / 7,457.0 |
| PV P1–P10 / excess assets | 4,938.3 / 104.0 |
| Equity value / per share | 12,499.4 / **$576.41** |
| Per share at 8.29% / 10.29% | $692.04 / $492.94 |
| Per share, zero net borrowing | **$523.51** |
| Per share, P5 ratios held through P10 | $620.76 |
| Reinvestment rate / implied RONIC / BS RONIC | 2.37% / 126.53% / 122.85% |

The structural moat supporting terminal excess returns is embedded FICO Platform switching cost: customer data, decision rules, audits, staff processes and regulated model governance are integrated into production systems. The 51% terminal Software margin remains an outcome-dependent judgment because FICO has not disclosed Platform gross margin or a margin target.

# O4 — Core erosion

Score share and pricing decline materially, while Platform growth is insufficient for the O3 profit-replacement test. The company remains solvent in the representative path. Value is **$106.84 per share**, or **$100.35** with zero net borrowing.

### Income schedule — D

| P | End date | Scores | Platform | Legacy | Services | Revenue | Growth | Op. income | Margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,292.0 | 494.3 | 295.1 | 48.4 | 2,129.9 | −16.0% | 937.2 | 44.0% | 317.1 | 161.2 | 458.9 |
| 2 | 2028-11-08 | 953.5 | 543.8 | 236.0 | 38.8 | 1,772.1 | −16.8% | 677.1 | 38.2% | 335.5 | 88.8 | 252.8 |
| 3 | 2029-11-08 | 745.7 | 587.3 | 193.6 | 34.9 | 1,561.3 | −11.9% | 535.7 | 34.3% | 330.6 | 53.3 | 151.8 |
| 4 | 2030-11-08 | 637.5 | 622.5 | 164.5 | 33.1 | 1,457.7 | −6.6% | 487.3 | 33.4% | 327.4 | 41.6 | 118.3 |
| 5 | 2031-11-08 | 568.9 | 653.6 | 144.8 | 33.1 | 1,400.5 | −3.9% | 459.1 | 32.8% | 325.8 | 34.7 | 98.7 |
| 6 | 2032-11-08 | 551.9 | 679.8 | 130.3 | 33.1 | 1,395.1 | −0.4% | 463.4 | 33.2% | 324.8 | 36.0 | 102.6 |
| 7 | 2033-11-08 | 557.4 | 700.1 | 119.9 | 33.1 | 1,410.6 | 1.1% | 486.9 | 34.5% | 325.1 | 42.1 | 119.7 |
| 8 | 2034-11-08 | 563.0 | 721.2 | 112.7 | 33.1 | 1,429.9 | 1.4% | 503.0 | 35.2% | 325.7 | 46.1 | 131.1 |
| 9 | 2035-11-08 | 574.3 | 739.2 | 107.1 | 33.1 | 1,453.6 | 1.7% | 520.8 | 35.8% | 326.5 | 50.5 | 143.8 |
| 10 | 2036-11-08 | 580.0 | 754.0 | 103.8 | 33.1 | 1,471.0 | 1.2% | 535.5 | 36.4% | 327.7 | 54.0 | 153.8 |

### Owner-cash bridge and operating balance sheet — D

| P | NI | D&A | Capex | ΔWC | Net investment | Net borrowing | Owner cash | PV | NWC | Net PPE | Invested capital | Debt | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 458.9 | 14.9 | 25.6 | 10.5 | 21.1 | 83.5 | 521.3 | 477.0 | 191.7 | 107.8 | 1,357.0 | 5,368.5 | 170.4 |
| 2 | 252.8 | 12.4 | 21.3 | −28.7 | −19.8 | −78.3 | 194.2 | 162.6 | 163.0 | 116.7 | 1,337.2 | 5,290.2 | 150.6 |
| 3 | 151.8 | 10.9 | 17.2 | −19.4 | −13.1 | −52.0 | 112.9 | 86.5 | 143.6 | 122.9 | 1,324.1 | 5,238.2 | 132.7 |
| 4 | 118.3 | 10.2 | 16.0 | −12.5 | −6.6 | −26.2 | 98.8 | 69.2 | 131.2 | 128.7 | 1,317.5 | 5,212.0 | 116.6 |
| 5 | 98.7 | 9.8 | 14.0 | −8.0 | −3.7 | −14.8 | 87.6 | 56.2 | 123.2 | 132.9 | 1,313.7 | 5,197.2 | 105.0 |
| 6 | 102.6 | 9.8 | 14.0 | −3.3 | 0.9 | 3.6 | 105.3 | 61.8 | 120.0 | 137.1 | 1,314.6 | 5,200.8 | 97.7 |
| 7 | 119.7 | 9.9 | 14.1 | −1.5 | 2.7 | 10.8 | 127.8 | 68.6 | 118.5 | 141.3 | 1,317.4 | 5,211.7 | 91.7 |
| 8 | 131.1 | 10.0 | 14.3 | −1.2 | 3.1 | 12.1 | 140.2 | 68.9 | 117.3 | 145.6 | 1,320.5 | 5,223.8 | 85.8 |
| 9 | 143.8 | 10.2 | 14.5 | 0.5 | 4.9 | 19.2 | 158.1 | 71.1 | 117.7 | 150.0 | 1,325.3 | 5,243.0 | 84.3 |
| 10 | 153.8 | 10.3 | 14.7 | −0.1 | 4.3 | 17.2 | 166.6 | 68.5 | 117.7 | 154.4 | 1,329.6 | 5,260.2 | 80.9 |

### Partition-rule tests — D/J

O1 fails direct/share/economic tests; O2 fails the 50% share and real economic thresholds; O3 fails because Software operating income remains below Scores and real owner cash is below 80%. O4 is therefore the solvent residual.

| P | FICO share | Direct | Real Scores | Real owner cash | Platform ARR share | Software/Score OI | Distress | Due-test pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 50% | 0 | 0.767 | 0.496 | 62.6% | 0.183 | 0 | — |
| 2 | 35% | 0 | 0.555 | 0.303 | 69.7% | 0.251 | 0 | — |
| 3 | 25% | 0 | 0.425 | 0.180 | 75.2% | 0.351 | 0 | O1: **0** |
| 4 | 18% | 0 | 0.356 | 0.133 | 79.1% | 0.457 | 0 | — |
| 5 | 15% | 0 | 0.312 | 0.107 | 81.9% | 0.573 | 0 | O2: **0** |
| 6 | 12% | 0 | 0.297 | 0.104 | 83.9% | 0.658 | 0 | — |
| 7 | 10% | 0 | 0.294 | 0.118 | 85.4% | 0.711 | 0 | — |
| 8 | 8% | 0 | 0.291 | 0.126 | 86.5% | 0.748 | 0 | — |
| 9 | 7% | 0 | 0.291 | 0.134 | 87.3% | 0.766 | 0 | — |
| 10 | 5% | 0 | 0.288 | 0.142 | 87.9% | 0.790 | 0 | O3: **0**; residual O4: **1** |

### Terminal value and valuation — D

| Terminal item | Value |
|---|---:|
| Growth | 2.0% |
| Revenue / operating income / common NI | 1,500.4 / 546.2 / 160.9 |
| D&A / capex / ΔWC | 10.5 / 15.0 / 2.4 |
| Net investment / net borrowing / owner cash | 6.9 / 27.1 / 181.2 |
| Terminal value / PV terminal | 2,485.5 / 1,022.4 |
| PV P1–P10 / excess assets | 1,190.5 / 104.0 |
| Equity value / per share | 2,316.9 / **$106.84** |
| Per share at 8.29% / 10.29% | $121.50 / $95.77 |
| Per share, zero net borrowing | **$100.35** |
| Per share, P5 ratios held through P10 | $55.23 |
| Reinvestment rate / implied RONIC / BS RONIC | 1.70% / 117.94% / 115.63% |

Even O4 retains some installed Platform and score-workflow switching costs, supporting positive terminal economics, but no time-boxed Classic regulatory advantage is carried into perpetuity. The very high reported RONIC is also an artifact of FICO’s low tangible reinvestment base; it should not be read as an independently observable product return.

# O5 — Financing distress

The representative path assumes severe operating impairment, no ordinary new borrowing, a qualifying financing event in P2 and zero common recovery. The unfloored equity value is negative $531.8 million; the common-equity floor binds at **$0.00 per share**.

### Distress schedule — D/J

| P | End date | Scores | Platform | Legacy | Services | Revenue | Growth | Op. income | Margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,053.0 | 451.0 | 284.0 | 44.0 | 1,832.0 | −27.7% | 274.8 | 15.0% | 422.8 | 0 | −148.0 |
| 2 | 2028-11-08 | 505.0 | 451.0 | 199.0 | 22.0 | 1,177.0 | −35.8% | −76.5 | −6.5% | 528.5 | 0 | −605.0 |

| P | NI | D&A | Capex | ΔWC | Net investment | Net borrowing | Owner cash | PV | NWC | Net PPE | Invested capital | Debt | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −148.0 | 18.3 | 18.3 | 35.0 | 35.0 | 0 | −183.0 | −167.4 | 216.2 | 97.1 | 1,370.9 | 5,285.0 | 146.6 |
| 2 | −605.0 | 11.8 | 5.9 | −39.6 | −45.5 | 0 | −559.5 | −468.4 | 176.6 | 91.3 | 1,325.4 | 5,285.0 | 94.2 |

The model stops when the P2 financing event transfers control of value to restructuring or liquidation. P3–P10 operating forecasts are therefore not applicable.

| P | FICO share | Direct | Real Scores | Real owner cash | Platform ARR share | Distress test | Pass |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40% | 0 | 0.625 | −0.207 | 61.4% | No event yet | 0 |
| 2 | 20% | 0 | 0.294 | −0.622 | 68.4% | Default/restructuring condition | **1** |

| Valuation item | Value |
|---|---:|
| PV pre-event owner contributions | −635.8 |
| Common recovery | 0 |
| Excess assets | 104.0 |
| Unfloored equity | −531.8 |
| Floored equity / per share | 0 / **$0.00** |
| ±100 bp, zero borrowing and pre-fade sensitivities | **$0.00** |

## Terminal fade and return assessment

P10 revenue growth is 3.7%, 2.9%, 3.8% and 1.2% in O1–O4, respectively, each within two percentage points of its 3%, 3%, 3% or 2% terminal growth rate. P10 capex/revenue is 1.5%, 1.4%, 1.6% and 1.0%. Terminal margins and reinvestment ratios equal P10 levels.

The “P5 ratios held” sensitivity prevents the P6–P10 fade by holding P5 growth, margin, capex, working-capital, SBC and interest assumptions through P10. Its values are $1,259.55, $743.28, $620.76 and $55.23. O4 falls under this sensitivity because its P5 contraction persists instead of stabilizing.

All terminal RONIC results greatly exceed 9.29%. They arise from small forecast tangible reinvestment relative to operating profit. Named structural moats—not low marginal cost by itself—are the justification:

- O1/O2: embedded score workflows and validation history, brand/trust, trade-secret know-how and installed Platform switching costs.
- O3: installed Platform switching costs in data, decision rules, audits and regulated production workflows.
- O4: only the residual installed-workflow and Platform switching costs that remain after substantial erosion.

No terminal return relies on Classic’s time-boxed regulatory eligibility or on patents with undisclosed expiry dates.

## Reproducibility and limitations

- Every schedule and sensitivity was calculated with `[decimal]` arithmetic in the linked script.
- Probabilities sum exactly to `1.00`; no probability was rescaled.
- The current market quote, analyst targets and consensus estimates were not used.
- FICO does not disclose Platform gross margin, product-level capex, covenant EBITDA adjustments, committed Preferred volumes or the post-September 30 balance-sheet movement. Those omissions are material.
- The O3 margin and O5 recovery are judgments, not sourced facts.
- Main-case values inherit the policy’s unusually high `L`; zero-borrowing values better isolate operating cash generation.
- There is no outcome or probability change from the weigh stage.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct expansion | 18% | **$1,089.69** |
| O2 | Contracted durability | 44% | **$682.06** |
| O3 | Software pivot | 18% | **$576.41** |
| O4 | Core erosion | 17% | **$106.84** |
| O5 | Financing distress | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$618.17** |