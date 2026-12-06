Constants — `r = 9.56% = 5.15%` U.S. nominal 10-year Treasury par yield observed November 13, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP ([Damodaran, Equity Risk Premiums, 11/1/26](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 15, 2026; diluted shares `337.860m`; excess assets `$2,206m = $1,816m` excess cash-like assets `+ $390m` equity investments; `L = $1,549m debt ÷ $5,439m operating invested capital = 28.4795%`, where invested capital is `$6,096m total equity + $1,549m debt − $2,206m separately valued assets`; schedules are in USD millions except percentages and per-share values. Balance-sheet and share inputs: [Yum China Q3 2026 10-Q, cover, pp.6 and 15, Notes 3 and 9](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

# YUMC — Stage 03: Model

Sources were retrieved November 15, 2026 at approximately 2:25 a.m. CST. `S` denotes a sourced fact, `D` a reproduced calculation, and `J` a judgment. All schedule figures are `D` from the stated inputs. Calculations use unrounded PowerShell decimal arithmetic in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261115T074405Z-781c/workings/03-model-dcf.ps1).

## Prominent reconciliation correction

The Weigh stage’s W1 and W2 narrative operating-margin ranges did not mathematically reconcile with its more detailed owner-cash bridges once the filed tax rate, noncontrolling interests and interest expense were applied.

- W1’s stated 9.0%/9.3% year-5/year-10 common-net-income margins require group operating margins of approximately 13.42%/13.83%, not 12%–13%.
- W2’s stated 8.3%/8.5% net-income margins require approximately 12.42%/12.70%, not 11.5%–12%.

I retained all five mechanisms and probabilities and treated the detailed owner-cash bridges as controlling. No probability changed because of a valuation result.

## Model architecture

Segment revenue is calculated as:

`revenue growth = (1 + same-store sales growth) × (1 + net-unit growth × reported-revenue capture) − 1`

The capture factor begins at 60% for KFC and 62% for Pizza Hut, fading to 55% and 57%. It reflects that 40%–50% of new KFC/Pizza Hut units are expected to be franchised and that franchise fees and supply revenue capture less reported revenue than company stores. It is a judgment calibrated to the company’s disclosed franchise mix and franchise-store sales of roughly one-third to two-thirds of standard company-store sales. [Yum China 2025 Investor Day transcript, pp.15 and 42](https://ir.yumchina.com/static-files/49043920-a006-40d5-9828-aac117585ecc).

The common-income and owner-cash calculations are:

`NI attributable to common = (operating profit − interest) × (1 − 27.2% tax) × (1 − 5.2% NCI share)`

`Owner cash = NI common + D&A − capex − WC investment − other reinvestment + net borrowing`

`Net borrowing = 28.4795% × (capex − D&A + WC investment + other reinvestment)`

`Ending invested capital = opening invested capital + net investment`

`Ending debt = opening debt + net borrowing`

Interest is charged on opening debt. Excess-asset interest income, investment gains/losses and equity-method earnings are excluded because the underlying assets are valued separately. SBC remains inside operating expenses and is not added back.

This is an FCFE valuation: existing debt is reflected through interest and future net borrowing, so it is not subtracted again from the DCF. Excess assets are added once.

## Assumption register

| Assumption | Status | Value and period | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Segment starting revenue | D | TTM KFC `$9,513m`; Pizza Hut `$2,453m`; other/corporate `$743m` | All | FY2025 plus 9M26 less 9M25 from [2025 10-K, Note 15, pp.123–127](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm) and [Q3 2026 10-Q, segment tables, pp.23–27](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm). |
| Segment drivers | J | Annual KFC/Pizza Hut net-unit and SSS paths shown below; revenue capture 60%/62% fading to 55%/57% | All | Current openings, franchise mix, franchise AUV and 2027 comp target support the starting range; audited cohort economics are absent. |
| Operating margins | J/D | Outcome paths shown below; calibrated to the Weigh owner-cash bridge | All | Historical group OP margins were 14.07%, 6.57%, 10.07%, 10.28% and 10.93% in 2021–25 and 11.28% TTM. Pizza Hut ownership mechanically removes the former royalty, but commodities and delivery costs remain uncertain. |
| Tax | S/J | 27.2% every period | All | Filed 9M26 effective tax rate was 27.2%; Q3 was 28.2%. [Q3 10-Q, MD&A tax table](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm). Transfer-pricing and separation-tax contingencies are not estimable and are not invented. |
| NCI | D/J | 5.2% of post-tax consolidated income | All | Approximately `$55m` TTM NCI divided by `$1,059m` consolidated net income. Actual subsidiary mix can vary. |
| D&A | J | Outcome-specific, generally 3.2%–4.2% of revenue | All | 2021–25 ratios were 5.24%, 6.29%, 4.13%, 4.21% and 3.80%; TTM was 3.72%. |
| Capex | J | Outcome-specific, 3.2%–5.04% of revenue | All | 2021–25 ratios were 6.99%, 7.10%, 6.47%, 6.24% and 5.31%; TTM was 5.18%. Current FY2026 and average 2026–28 target is `$600m–$700m`. [Q3 results, Outlook](https://www.sec.gov/Archives/edgar/data/1673358/000119312526444429/yumc-ex99_1.htm). |
| Working capital | J | W1 0.20% fading to 0.15%; W2/W3 0.15%; W4 approximately zero; W5 releases 0.10%–0.20% | All | Reported ratios are volatile: −0.25%, −2.12%, −0.22%, 0.27%, 0.92% in 2021–25 and 0.06% TTM. The large 2022 release included VAT refunds and is not treated as recurring. |
| Other reinvestment | J | W1 0.10%; W2 0.05%; W3 0.10%; W4 0.15%–0.40%; W5 0.30%–0.60% | All | Covers category launches and restructuring not captured by ordinary capex. No future acquisitions are separately assumed. |
| Financing share | D | `L = 28.4795%` every period | All | No outcome-specific lender evidence supports changing the latest balance-sheet debt share. When net investment is negative, the formula produces debt repayment. |
| Interest rate | S/J | 1.8% in period 1, 3.0% in period 2, 3.8% thereafter | All | Current short-term weighted rate is 1.8%; the `$1.252bn` bridge is approximately 1.9% and due within twelve months. The 3.8% mature rate is a refinancing judgment anchored to the company’s disclosed 3.8% lease discount rate, not a committed facility quote. [Q3 10-Q, Notes 9–10](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm). |
| Terminal growth | J | W1/W2 2.5%; W3 2.0%; W4 0.5%; W5 −1.0% | By outcome | China’s official 2026 targets are 4.5%–5% GDP growth and approximately 2% CPI; all positive terminal rates are materially below the implied near-term nominal economy. [2026 Government Work Report](https://english.www.gov.cn/2026special/2026npcandcpcc/6979af59c6d00ca5f9a08cd7). |
| Shares | S/D | 337.860m, constant | All | 336,860,181 shares on October 30 plus approximately 1.0m current dilutive awards. No buyback accretion. |
| Excess assets | S/D/J | `$2,206m` | All | `$1,816m` cash-like excess after a `$500m` minimum operating balance plus `$390m` equity investments at carrying amount. The Sunner component’s quoted market value was below carrying value, so this treatment is an explicit limitation. |
| Post-balance-sheet cash | J | No adjustment for unfiled 9/30–11/15 cash generation or spending | All | Period 1 begins November 16. Cash generated before the valuation date is not treated as a future receipt; known repurchases are reflected through the October 30 share count. This conservatively omits any unreported net cash build. |

## Period 1 timing and comparisons

Period 1 covers November 16, 2026 through November 15, 2027:

`46/92 × Q4 2026 + 9M 2027 + 46/92 × Q4 2027`

| Outcome | Full Q4 2026 revenue input | 9M27 input | Full Q4 2027 input | Period-1 revenue |
|---|---:|---:|---:|---:|
| W1 | 3,100.0 J | 10,304.0 J | 3,300.0 J | **13,504.0 D** |
| W2 | 3,075.0 J | 10,227.4 J | 3,250.0 J | **13,389.9 D** |
| W3 | 3,050.0 J | 10,132.8 J | 3,150.0 J | **13,232.8 D** |
| W4 | 2,950.0 J | 9,940.3 J | 3,000.0 J | **12,915.3 D** |
| W5 | 2,800.0 J | 9,583.8 J | 2,700.0 J | **12,333.8 D** |

The normalized Q3 run rate is revenue `$13,908m = $3,477m × 4`; operating margin `13.09% = ($451m OP + $4m closure expense) ÷ $3,477m`; capex `$584m = ($417m 9M − $271m 6M) × 4`; D&A `$484m = ($358m − $237m) × 4`; and tax 28.2%. [Q3 2026 10-Q, pp.3–5](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm); [Q2 2026 10-Q, cash-flow statement p.5](https://ir.yumchina.com/static-files/c309d2f1-c7e0-4750-89aa-2c4903fbd85b).

### W1 period 1

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 13,504.0 | No reported-revenue guidance | 13,908.0 | 2027 system sales mid-to-high single digits; >25,000 stores in 2028 |
| Operating margin | 12.00% | Q4 core margin approximately stable YoY plus 50–60 bps Pizza Hut ownership benefit | 13.09% | ≥11.5% group OP margin in 2028 |
| Capex | 679.9 | FY2026 `$600m–$700m` | 584.0 | Average 2026–28 `$600m–$700m` |
| D&A | 492.9 | None | 484.0 | None |
| Tax rate | 27.2% | None | 28.2% | None |

### W2 period 1

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 13,389.9 | No reported-revenue guidance | 13,908.0 | 2027 system sales mid-to-high single digits; >25,000 stores in 2028 |
| Operating margin | 11.80% | Q4 core margin approximately stable YoY plus 50–60 bps Pizza Hut benefit | 13.09% | ≥11.5% in 2028 |
| Capex | 657.8 | `$600m–$700m` | 584.0 | Average `$600m–$700m` |
| D&A | 495.4 | None | 484.0 | None |
| Tax rate | 27.2% | None | 28.2% | None |

### W3 period 1

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 13,232.8 | No reported-revenue guidance | 13,908.0 | 2027 system sales mid-to-high single digits |
| Operating margin | 10.80% | Q4 core margin approximately stable YoY plus 50–60 bps Pizza Hut benefit | 13.09% | ≥11.5% in 2028 |
| Capex | 630.8 | `$600m–$700m` | 584.0 | Average `$600m–$700m` |
| D&A | 492.3 | None | 484.0 | None |
| Tax rate | 27.2% | None | 28.2% | None |

### W4 period 1

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 12,915.3 | No reported-revenue guidance | 13,908.0 | W4 assumes the unit target loses economic force |
| Operating margin | 9.20% | Q4 core margin approximately stable YoY plus 50–60 bps Pizza Hut benefit | 13.09% | W4 does not achieve the 11.5% 2028 target |
| Capex | 550.1 | `$600m–$700m` | 584.0 | Below the `$600m–$700m` medium-term target |
| D&A | 499.8 | None | 484.0 | None |
| Tax rate | 27.2% | None | 28.2% | None |

### W5 period 1

| Line | Outcome | Guidance | Latest-quarter annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 12,333.8 | No reported-revenue guidance | 13,908.0 | W5 assumes external displacement invalidates the growth target |
| Operating margin | 7.20% | Q4 core margin approximately stable YoY plus 50–60 bps Pizza Hut benefit | 13.09% | W5 does not achieve the 11.5% target |
| Capex | 475.0 | `$600m–$700m` | 584.0 | Expansion is curtailed |
| D&A | 493.4 | None | 484.0 | None |
| Tax rate | 27.2% | None | 28.2% | None |

Threshold justifications:

- W1 capex is 16.4% above the Q3 run rate and 4.6% above guidance midpoint because W1 funds accelerated restaurants, KCOFFEE, KPRO, Burger Bar and retail distribution.
- W2 capex is 12.6% above the Q3 run rate but remains within company guidance.
- W3’s margin is 17.5% below the normalized Q3 run rate because value pricing and delivery economics offset the full Pizza Hut royalty benefit.
- W4’s margin is 29.7% below the run rate and capex is 15.4% below management’s medium-term midpoint because cannibalization triggers retrenchment and impairments.
- W5 revenue is 11.3% below the run rate, margin is 45.0% lower, and capex is 18.7% below the run rate and 26.9% below target midpoint. These are the observable conditions defining displacement rather than ordinary forecast variance.

Management evidence: [Q3 2026 call transcript, pp.11–18](https://ir.yumchina.com/static-files/d8dac412-3927-4243-951e-fe7b71065ec8); [2025 Investor Day transcript, pp.42–45](https://ir.yumchina.com/static-files/49043920-a006-40d5-9828-aac117585ecc).

# Outcome schedules

Abbreviations: `U` = net-unit growth, `SSS` = same-store sales growth, `WC` = working-capital investment, `Other` = other reinvestment, `NB` = net borrowing, `OCF` = owner cash flow, and `OpEq` = consolidated operating equity including NCI.

## W1 — Brand platform, 12%

KFC/Pizza Hut expansion succeeds while the side-by-side concepts and retail distribution become material. Revenue reaches `$22.1bn` in period 10, operating margin reaches 13.83%, and owner-cash margin reaches 8.69%.

### Revenue and income

| t/end | KFC U | KFC SSS | KFC rev | PH U | PH SSS | PH rev | Other rev | Total rev | OP | OP % | Interest | Tax | NCI | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 7.5% | 1.0% | 10,040.6 | 10.0% | 1.0% | 2,631.2 | 832.2 | 13,504.0 | 1,620.5 | 12.00% | 27.9 | 433.2 | 60.3 | 1,099.1 |
| 2 / 2028-11-15 | 9.0% | 2.0% | 10,794.5 | 13.0% | 2.5% | 2,914.3 | 923.7 | 14,632.5 | 1,829.1 | 12.50% | 48.4 | 484.3 | 67.4 | 1,228.9 |
| 3 / 2029-11-15 | 8.5% | 2.2% | 11,585.2 | 12.0% | 2.8% | 3,215.2 | 1,016.1 | 15,816.6 | 2,040.3 | 12.90% | 63.8 | 537.6 | 74.8 | 1,364.1 |
| 4 / 2030-11-15 | 7.5% | 2.2% | 12,364.0 | 10.5% | 2.7% | 3,513.5 | 1,107.5 | 16,985.1 | 2,242.0 | 13.20% | 66.3 | 591.8 | 82.4 | 1,501.6 |
| 5 / 2031-11-15 | 6.5% | 2.0% | 13,086.8 | 9.0% | 2.5% | 3,795.9 | 1,196.1 | 18,078.8 | 2,426.2 | 13.42% | 68.7 | 641.2 | 89.2 | 1,627.0 |
| 6 / 2032-11-15 | 5.5% | 1.8% | 13,747.3 | 7.5% | 2.2% | 4,053.9 | 1,279.9 | 19,081.1 | 2,579.8 | 13.52% | 70.8 | 682.4 | 95.0 | 1,731.5 |
| 7 / 2033-11-15 | 4.7% | 1.6% | 14,341.4 | 6.5% | 1.8% | 4,285.2 | 1,356.7 | 19,983.3 | 2,721.7 | 13.62% | 72.9 | 720.5 | 100.3 | 1,828.0 |
| 8 / 2034-11-15 | 4.0% | 1.4% | 14,873.8 | 5.5% | 1.5% | 4,490.6 | 1,424.5 | 20,788.9 | 2,848.1 | 13.70% | 75.0 | 754.3 | 105.0 | 1,913.8 |
| 9 / 2035-11-15 | 3.5% | 1.2% | 15,347.3 | 4.5% | 1.2% | 4,663.1 | 1,481.5 | 21,491.9 | 2,959.4 | 13.77% | 77.1 | 784.0 | 109.1 | 1,989.2 |
| 10 / 2036-11-15 | 3.2% | 1.0% | 15,773.6 | 3.5% | 1.0% | 4,803.7 | 1,533.3 | 22,110.6 | 3,057.9 | 13.83% | 79.2 | 810.2 | 112.8 | 2,055.7 |

### Owner cash and operating balance sheet

| t | NI common | D&A | Capex | WC | Other | NB | OCF | OCF % | Ending debt | Ending IC | OpEq | PV OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,099.1 | 492.9 | 679.9 | 27.0 | 13.5 | 64.8 | 936.4 | 6.93% | 1,613.8 | 5,666.5 | 4,052.7 | 854.7 |
| 2 | 1,228.9 | 519.5 | 702.4 | 29.3 | 14.6 | 64.6 | 1,066.7 | 7.29% | 1,678.4 | 5,893.3 | 4,215.0 | 888.7 |
| 3 | 1,364.1 | 545.7 | 727.6 | 31.6 | 15.8 | 65.3 | 1,200.1 | 7.59% | 1,743.7 | 6,122.7 | 4,379.0 | 912.5 |
| 4 | 1,501.6 | 577.5 | 747.3 | 34.0 | 17.0 | 62.9 | 1,343.7 | 7.91% | 1,806.6 | 6,343.5 | 4,536.9 | 932.6 |
| 5 | 1,627.0 | 614.7 | 759.3 | 36.2 | 18.1 | 56.6 | 1,484.8 | 8.21% | 1,863.2 | 6,542.4 | 4,679.1 | 940.6 |
| 6 | 1,731.5 | 639.2 | 782.3 | 34.3 | 19.1 | 56.0 | 1,591.0 | 8.34% | 1,919.2 | 6,738.9 | 4,819.7 | 919.9 |
| 7 | 1,828.0 | 659.4 | 799.3 | 34.0 | 20.0 | 55.2 | 1,689.4 | 8.45% | 1,974.4 | 6,932.7 | 4,958.3 | 891.6 |
| 8 | 1,913.8 | 675.6 | 810.8 | 33.3 | 20.8 | 53.9 | 1,778.5 | 8.56% | 2,028.3 | 7,121.9 | 5,093.6 | 856.7 |
| 9 | 1,989.2 | 687.7 | 827.4 | 32.2 | 21.5 | 55.1 | 1,850.9 | 8.61% | 2,083.4 | 7,315.3 | 5,232.0 | 813.8 |
| 10 | 2,055.7 | 707.5 | 840.2 | 33.2 | 22.1 | 53.5 | **1,921.3** | **8.69%** | 2,136.9 | 7,503.3 | 5,366.4 | 771.1 |

Period-10 bridge: `2,055.7 + 707.5 − 840.2 − 33.2 − 22.1 + 53.5 = 1,921.3`.

Terminal year: revenue `$22,663.3m`, OP margin 13.83%, NI common `$2,107.1m`, D&A `$725.2m`, capex `$861.2m`, WC `$34.0m`, other reinvestment `$22.7m`, net borrowing `$54.9m`, owner cash `$1,969.3m`.

Valuation:

`($8,782.2m explicit PV + $11,194.2m terminal PV + $2,206m excess assets) ÷ 337.860m = $65.66/share`

Net-borrowing-zero value: **$63.99/share**. Unfloored value is $65.66; the floor does not bind.

## W2 — White-space compounding, 38%

Core formats and franchising successfully enter genuine lower-tier and strategic-channel white spaces. Revenue reaches `$20.8bn`, OP margin 12.70%, and owner-cash margin 7.75% in period 10.

### Revenue and income

| t/end | KFC U | KFC SSS | KFC rev | PH U | PH SSS | PH rev | Other rev | Total rev | OP | OP % | Interest | Tax | NCI | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 7.0% | 0.5% | 9,962.1 | 9.5% | 0.5% | 2,610.5 | 817.3 | 13,389.9 | 1,580.0 | 11.80% | 27.9 | 422.2 | 58.8 | 1,071.2 |
| 2 / 2028-11-15 | 8.5% | 1.2% | 10,595.8 | 12.5% | 1.5% | 2,855.0 | 890.9 | 14,341.7 | 1,721.0 | 12.00% | 48.1 | 455.0 | 63.3 | 1,154.6 |
| 3 / 2029-11-15 | 8.0% | 1.6% | 11,273.5 | 11.5% | 2.0% | 3,116.4 | 962.1 | 15,352.0 | 1,865.3 | 12.15% | 63.1 | 490.2 | 68.2 | 1,243.8 |
| 4 / 2030-11-15 | 7.0% | 1.7% | 11,938.7 | 10.0% | 2.0% | 3,372.6 | 1,029.5 | 16,340.7 | 2,009.9 | 12.30% | 65.2 | 528.9 | 73.6 | 1,342.1 |
| 5 / 2031-11-15 | 6.0% | 1.6% | 12,551.8 | 8.5% | 1.8% | 3,608.4 | 1,091.2 | 17,251.4 | 2,142.6 | 12.42% | 67.5 | 564.4 | 78.6 | 1,432.2 |
| 6 / 2032-11-15 | 5.2% | 1.5% | 13,124.3 | 7.0% | 1.6% | 3,820.1 | 1,151.3 | 18,095.7 | 2,262.0 | 12.50% | 69.7 | 596.3 | 83.0 | 1,513.0 |
| 7 / 2033-11-15 | 4.5% | 1.4% | 13,649.4 | 6.0% | 1.4% | 4,010.7 | 1,208.8 | 18,868.9 | 2,371.8 | 12.57% | 71.9 | 625.6 | 87.1 | 1,587.2 |
| 8 / 2034-11-15 | 4.0% | 1.3% | 14,142.1 | 5.0% | 1.2% | 4,178.6 | 1,263.2 | 19,583.9 | 2,471.5 | 12.62% | 74.2 | 652.1 | 90.8 | 1,654.5 |
| 9 / 2035-11-15 | 3.5% | 1.2% | 14,592.3 | 4.0% | 1.0% | 4,318.3 | 1,313.8 | 20,224.3 | 2,560.4 | 12.66% | 76.5 | 675.6 | 94.0 | 1,714.2 |
| 10 / 2036-11-15 | 3.2% | 1.0% | 14,997.6 | 3.5% | 1.0% | 4,448.5 | 1,359.7 | 20,805.8 | 2,642.3 | 12.70% | 78.9 | 697.2 | 97.0 | 1,769.1 |

### Owner cash and operating balance sheet

| t | NI common | D&A | Capex | WC | Other | NB | OCF | OCF % | Ending debt | Ending IC | OpEq | PV OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,071.2 | 495.4 | 657.8 | 20.1 | 6.7 | 53.9 | 935.9 | 6.99% | 1,602.9 | 5,628.2 | 4,025.3 | 854.2 |
| 2 | 1,154.6 | 516.3 | 688.4 | 21.5 | 7.2 | 57.2 | 1,011.0 | 7.05% | 1,660.1 | 5,829.0 | 4,168.9 | 842.2 |
| 3 | 1,243.8 | 545.0 | 713.9 | 23.0 | 7.7 | 56.8 | 1,101.0 | 7.17% | 1,716.9 | 6,028.6 | 4,311.7 | 837.2 |
| 4 | 1,342.1 | 571.9 | 743.5 | 24.5 | 8.2 | 58.2 | 1,196.0 | 7.32% | 1,775.1 | 6,232.8 | 4,457.7 | 830.1 |
| 5 | 1,432.2 | 603.8 | 776.3 | 25.9 | 8.6 | 59.0 | 1,284.1 | 7.44% | 1,834.0 | 6,439.8 | 4,605.8 | 813.5 |
| 6 | 1,513.0 | 624.3 | 796.2 | 27.1 | 9.0 | 59.3 | 1,364.1 | 7.54% | 1,893.3 | 6,647.9 | 4,754.6 | 788.8 |
| 7 | 1,587.2 | 641.5 | 811.4 | 28.3 | 9.4 | 59.1 | 1,438.8 | 7.63% | 1,952.4 | 6,855.5 | 4,903.1 | 759.3 |
| 8 | 1,654.5 | 656.1 | 832.3 | 29.4 | 9.8 | 61.4 | 1,500.4 | 7.66% | 2,013.8 | 7,070.9 | 5,057.2 | 722.8 |
| 9 | 1,714.2 | 667.4 | 849.4 | 30.3 | 10.1 | 63.4 | 1,555.1 | 7.69% | 2,077.1 | 7,293.4 | 5,216.3 | 683.7 |
| 10 | 1,769.1 | 686.6 | 863.4 | 31.2 | 10.4 | 62.2 | **1,612.9** | **7.75%** | 2,139.3 | 7,511.8 | 5,372.5 | 647.3 |

Period-10 bridge: `1,769.1 + 686.6 − 863.4 − 31.2 − 10.4 + 62.2 = 1,612.9`.

Terminal year: revenue `$21,326.0m`, OP margin 12.70%, NI common `$1,813.1m`, D&A `$703.8m`, capex `$885.0m`, WC `$32.0m`, other `$10.7m`, net borrowing `$63.8m`, owner cash `$1,652.9m`.

Valuation:

`($7,779.1m + $9,395.7m + $2,206m) ÷ 337.860m = $57.36/share`

Net-borrowing-zero value: **$55.57/share**. Unfloored value is $57.36.

## W3 — Value-volume balance, 28%

Transactions and units grow, but ticket and AUV remain pressured. Revenue reaches `$18.7bn`, OP margin 11.29%, and owner-cash margin 6.61%.

### Revenue and income

| t/end | KFC U | KFC SSS | KFC rev | PH U | PH SSS | PH rev | Other rev | Total rev | OP | OP % | Interest | Tax | NCI | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 6.0% | 0.0% | 9,855.5 | 8.5% | 0.0% | 2,582.3 | 795.0 | 13,232.8 | 1,429.1 | 10.80% | 27.9 | 381.1 | 53.0 | 967.1 |
| 2 / 2028-11-15 | 7.0% | 0.3% | 10,300.2 | 10.0% | 0.5% | 2,756.1 | 842.7 | 13,899.1 | 1,501.1 | 10.80% | 47.9 | 395.3 | 55.0 | 1,002.9 |
| 3 / 2029-11-15 | 6.5% | 0.5% | 10,748.7 | 9.0% | 0.7% | 2,927.8 | 884.8 | 14,561.3 | 1,579.9 | 10.85% | 62.7 | 412.7 | 57.4 | 1,047.1 |
| 4 / 2030-11-15 | 6.0% | 0.7% | 11,207.1 | 8.0% | 0.8% | 3,095.2 | 924.7 | 15,227.0 | 1,662.8 | 10.92% | 64.8 | 434.6 | 60.5 | 1,102.8 |
| 5 / 2031-11-15 | 5.5% | 0.8% | 11,657.2 | 7.0% | 0.9% | 3,254.2 | 961.7 | 15,873.0 | 1,746.0 | 11.00% | 67.1 | 456.7 | 63.6 | 1,158.7 |
| 6 / 2032-11-15 | 5.0% | 0.9% | 12,103.2 | 6.0% | 1.0% | 3,405.1 | 995.3 | 16,503.6 | 1,826.9 | 11.07% | 69.4 | 478.1 | 66.5 | 1,213.0 |
| 7 / 2033-11-15 | 4.5% | 1.0% | 12,537.8 | 5.0% | 1.0% | 3,540.6 | 1,025.2 | 17,103.5 | 1,903.6 | 11.13% | 71.8 | 498.3 | 69.3 | 1,264.2 |
| 8 / 2034-11-15 | 4.0% | 1.0% | 12,951.9 | 4.5% | 1.0% | 3,670.9 | 1,055.9 | 17,678.7 | 1,978.3 | 11.19% | 74.3 | 517.9 | 72.1 | 1,314.0 |
| 9 / 2035-11-15 | 3.5% | 1.0% | 13,337.8 | 4.0% | 1.0% | 3,793.7 | 1,085.5 | 18,216.9 | 2,047.6 | 11.24% | 76.8 | 536.1 | 74.6 | 1,360.1 |
| 10 / 2036-11-15 | 3.0% | 1.0% | 13,693.4 | 3.5% | 1.0% | 3,908.0 | 1,112.6 | 18,714.1 | 2,112.8 | 11.29% | 79.4 | 553.1 | 77.0 | 1,403.4 |

### Owner cash and operating balance sheet

| t | NI common | D&A | Capex | WC | Other | NB | OCF | OCF % | Ending debt | Ending IC | OpEq | PV OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 967.1 | 492.3 | 630.8 | 19.8 | 13.2 | 48.9 | 844.3 | 6.38% | 1,597.9 | 5,610.6 | 4,012.8 | 770.6 |
| 2 | 1,002.9 | 517.0 | 667.2 | 20.8 | 13.9 | 52.6 | 870.7 | 6.26% | 1,650.5 | 5,795.5 | 4,145.0 | 725.4 |
| 3 | 1,047.1 | 538.8 | 698.9 | 21.8 | 14.6 | 56.0 | 906.5 | 6.23% | 1,706.5 | 5,992.1 | 4,285.6 | 689.3 |
| 4 | 1,102.8 | 563.4 | 730.9 | 22.8 | 15.2 | 58.5 | 955.8 | 6.28% | 1,765.1 | 6,197.6 | 4,432.6 | 663.4 |
| 5 | 1,158.7 | 587.3 | 761.9 | 23.8 | 15.9 | 61.0 | 1,005.5 | 6.33% | 1,826.1 | 6,411.9 | 4,585.8 | 637.0 |
| 6 | 1,213.0 | 602.4 | 783.9 | 24.8 | 16.5 | 63.5 | 1,053.6 | 6.38% | 1,889.5 | 6,634.7 | 4,745.2 | 609.2 |
| 7 | 1,264.2 | 615.7 | 803.9 | 25.7 | 17.1 | 65.8 | 1,099.1 | 6.43% | 1,955.3 | 6,865.6 | 4,910.3 | 580.1 |
| 8 | 1,314.0 | 627.6 | 813.2 | 26.5 | 17.7 | 65.5 | 1,149.6 | 6.50% | 2,020.7 | 7,095.4 | 5,074.7 | 553.8 |
| 9 | 1,360.1 | 637.6 | 828.9 | 27.3 | 18.2 | 67.4 | 1,190.8 | 6.54% | 2,088.2 | 7,332.3 | 5,244.1 | 523.5 |
| 10 | 1,403.4 | 655.0 | 842.1 | 28.1 | 18.7 | 66.6 | **1,236.1** | **6.61%** | 2,154.8 | 7,566.2 | 5,411.4 | 496.1 |

Period-10 bridge: `1,403.4 + 655.0 − 842.1 − 28.1 − 18.7 + 66.6 = 1,236.1`.

Terminal year: revenue `$19,088.4m`, OP margin 11.29%, NI common `$1,430.8m`, D&A `$668.1m`, capex `$859.0m`, WC `$28.6m`, other `$19.1m`, net borrowing `$68.0m`, owner cash `$1,260.2m`.

Valuation:

`($6,248.3m + $6,689.3m + $2,206m) ÷ 337.860m = $44.82/share`

Net-borrowing-zero value: **$43.01/share**. Unfloored value is $44.82.

## W4 — Network saturation, 17%

The brands remain relevant, but openings cannibalize existing stores or fail to earn their incremental capital. Revenue broadly plateaus, OP margin bottoms at 8.3% and recovers to 8.9%, and owner-cash margin reaches 5.52% after retrenchment.

### Revenue and income

| t/end | KFC U | KFC SSS | KFC rev | PH U | PH SSS | PH rev | Other rev | Total rev | OP | OP % | Interest | Tax | NCI | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 4.0% | −1.0% | 9,643.9 | 6.0% | −1.5% | 2,506.1 | 765.3 | 12,915.3 | 1,188.2 | 9.20% | 27.9 | 315.6 | 43.9 | 800.8 |
| 2 / 2028-11-15 | 3.5% | −1.2% | 9,728.3 | 4.5% | −1.5% | 2,537.4 | 776.8 | 13,042.4 | 1,147.7 | 8.80% | 47.0 | 299.4 | 41.7 | 759.7 |
| 3 / 2029-11-15 | 2.5% | −1.0% | 9,773.1 | 3.0% | −1.2% | 2,552.8 | 776.8 | 13,102.6 | 1,113.7 | 8.50% | 60.5 | 286.5 | 39.9 | 726.9 |
| 4 / 2030-11-15 | 1.5% | −0.5% | 9,810.2 | 1.5% | −0.8% | 2,555.5 | 769.0 | 13,134.8 | 1,090.2 | 8.30% | 61.7 | 279.7 | 38.9 | 709.8 |
| 5 / 2031-11-15 | 1.0% | 0.0% | 9,867.1 | 0.5% | −0.5% | 2,550.4 | 757.5 | 13,175.0 | 1,113.3 | 8.45% | 63.2 | 285.6 | 39.8 | 724.7 |
| 6 / 2032-11-15 | 0.8% | 0.2% | 9,932.8 | 0.0% | 0.0% | 2,550.4 | 749.9 | 13,233.1 | 1,131.4 | 8.55% | 64.4 | 290.2 | 40.4 | 736.4 |
| 7 / 2033-11-15 | 0.8% | 0.4% | 10,018.0 | 0.5% | 0.3% | 2,565.6 | 749.9 | 13,333.5 | 1,153.3 | 8.65% | 65.5 | 295.9 | 41.2 | 750.8 |
| 8 / 2034-11-15 | 1.0% | 0.5% | 10,125.4 | 1.0% | 0.5% | 2,593.6 | 753.6 | 13,472.7 | 1,178.9 | 8.75% | 66.5 | 302.6 | 42.1 | 767.7 |
| 9 / 2035-11-15 | 1.2% | 0.5% | 10,244.5 | 1.2% | 0.5% | 2,624.7 | 761.2 | 13,630.4 | 1,203.6 | 8.83% | 67.3 | 309.1 | 43.0 | 784.2 |
| 10 / 2036-11-15 | 1.2% | 0.5% | 10,363.6 | 1.2% | 0.5% | 2,655.9 | 768.8 | 13,788.3 | 1,227.2 | 8.90% | 67.9 | 315.3 | 43.9 | 800.0 |

### Owner cash and operating balance sheet

| t | NI common | D&A | Capex | WC | Other | NB | OCF | OCF % | Ending debt | Ending IC | OpEq | PV OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 800.8 | 499.8 | 550.1 | −6.5 | 19.4 | 18.0 | 755.6 | 5.85% | 1,567.0 | 5,502.2 | 3,935.2 | 689.7 |
| 2 | 759.7 | 508.7 | 573.9 | 0.0 | 26.1 | 26.0 | 694.4 | 5.32% | 1,593.0 | 5,593.5 | 4,000.5 | 578.5 |
| 3 | 726.9 | 517.6 | 589.6 | 0.0 | 39.3 | 31.7 | 647.2 | 4.94% | 1,624.7 | 5,704.8 | 4,080.1 | 492.1 |
| 4 | 709.8 | 525.4 | 604.2 | 0.0 | 52.5 | 37.4 | 615.8 | 4.69% | 1,662.1 | 5,836.2 | 4,174.1 | 427.4 |
| 5 | 724.7 | 527.0 | 592.9 | 0.0 | 52.7 | 33.8 | 639.9 | 4.86% | 1,695.9 | 5,954.7 | 4,258.9 | 405.4 |
| 6 | 736.4 | 529.3 | 582.3 | 0.0 | 46.3 | 28.3 | 665.4 | 5.03% | 1,724.1 | 6,054.0 | 4,329.8 | 384.7 |
| 7 | 750.8 | 526.7 | 573.3 | 0.0 | 40.0 | 24.7 | 688.8 | 5.17% | 1,748.8 | 6,140.7 | 4,391.8 | 363.5 |
| 8 | 767.7 | 525.4 | 565.9 | 0.0 | 33.7 | 21.1 | 714.7 | 5.30% | 1,769.9 | 6,214.8 | 4,444.8 | 344.3 |
| 9 | 784.2 | 524.8 | 558.8 | 0.0 | 27.3 | 17.5 | 740.3 | 5.43% | 1,787.4 | 6,276.1 | 4,488.7 | 325.5 |
| 10 | 800.0 | 524.0 | 551.5 | 0.0 | 27.6 | 15.7 | **760.6** | **5.52%** | 1,803.1 | 6,331.3 | 4,528.1 | 305.2 |

Period-10 bridge: `800.0 + 524.0 − 551.5 − 0.0 − 27.6 + 15.7 = 760.6`.

Terminal year: revenue `$13,857.3m`, OP margin 8.90%, NI common `$803.9m`, D&A `$526.6m`, capex `$554.3m`, WC nil, other `$27.7m`, net borrowing `$15.8m`, owner cash `$764.2m`.

Valuation:

`($4,316.4m + $3,385.1m + $2,206m) ÷ 337.860m = $29.32/share`

Net-borrowing-zero value: **$28.77/share**. Unfloored value is $29.32.

## W5 — Brand displacement, 5%

Existing-store demand is structurally displaced even after openings slow. Revenue falls to `$6.7bn`, OP margin stabilizes at 4.44%, and the business harvests capital while remaining solvent.

### Revenue and income

| t/end | KFC U | KFC SSS | KFC rev | PH U | PH SSS | PH rev | Other rev | Total rev | OP | OP % | Interest | Tax | NCI | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 2.0% | −4.0% | 9,242.1 | 3.0% | −6.0% | 2,348.7 | 743.0 | 12,333.8 | 888.0 | 7.20% | 27.9 | 234.0 | 32.6 | 593.6 |
| 2 / 2028-11-15 | 0.0% | −5.0% | 8,780.0 | 0.0% | −7.0% | 2,184.3 | 720.7 | 11,685.0 | 759.5 | 6.50% | 46.5 | 193.9 | 27.0 | 492.1 |
| 3 / 2029-11-15 | −2.0% | −6.0% | 8,155.8 | −2.5% | −8.0% | 1,978.9 | 684.7 | 10,819.4 | 627.5 | 5.80% | 58.9 | 154.7 | 21.5 | 392.4 |
| 4 / 2030-11-15 | −3.0% | −6.0% | 7,530.8 | −4.0% | −8.0% | 1,776.2 | 643.6 | 9,950.5 | 527.4 | 5.30% | 58.9 | 127.4 | 17.7 | 323.3 |
| 5 / 2031-11-15 | −3.5% | −5.5% | 6,972.1 | −5.0% | −7.5% | 1,593.7 | 605.0 | 9,170.7 | 456.7 | 4.98% | 58.9 | 108.2 | 15.1 | 274.5 |
| 6 / 2032-11-15 | −4.0% | −5.0% | 6,469.8 | −5.5% | −7.0% | 1,433.2 | 574.7 | 8,477.8 | 398.5 | 4.70% | 58.9 | 92.4 | 12.9 | 234.3 |
| 7 / 2033-11-15 | −4.0% | −4.5% | 6,037.8 | −5.5% | −6.5% | 1,296.6 | 551.7 | 7,886.1 | 354.9 | 4.50% | 58.8 | 80.5 | 11.2 | 204.3 |
| 8 / 2034-11-15 | −3.5% | −4.0% | 5,680.7 | −5.0% | −6.0% | 1,182.8 | 535.2 | 7,398.7 | 325.5 | 4.40% | 58.6 | 72.6 | 10.1 | 184.2 |
| 9 / 2035-11-15 | −3.0% | −3.5% | 5,389.7 | −4.0% | −5.5% | 1,091.8 | 524.5 | 7,006.1 | 308.3 | 4.40% | 58.4 | 68.0 | 9.5 | 172.4 |
| 10 / 2036-11-15 | −2.5% | −3.0% | 5,156.2 | −3.0% | −5.0% | 1,019.5 | 519.2 | 6,694.9 | 297.3 | 4.44% | 58.2 | 65.0 | 9.1 | 165.0 |

### Owner cash and operating balance sheet

| t | NI common | D&A | Capex | WC | Other | NB | OCF | OCF % | Ending debt | Ending IC | OpEq | PV OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 593.6 | 493.4 | 475.0 | −12.3 | 37.0 | 1.8 | 589.1 | 4.78% | 1,550.8 | 5,445.3 | 3,894.5 | 537.7 |
| 2 | 492.1 | 479.1 | 449.9 | −17.5 | 46.7 | 0.0 | 492.1 | 4.21% | 1,550.8 | 5,445.3 | 3,894.5 | 409.9 |
| 3 | 392.4 | 449.0 | 413.3 | −21.6 | 54.1 | −0.9 | 394.7 | 3.65% | 1,549.9 | 5,442.0 | 3,892.2 | 300.2 |
| 4 | 323.3 | 417.9 | 378.1 | −19.9 | 59.7 | 0.0 | 323.3 | 3.25% | 1,549.9 | 5,442.0 | 3,892.2 | 224.4 |
| 5 | 274.5 | 385.2 | 348.5 | −18.3 | 55.0 | 0.0 | 274.5 | 2.99% | 1,549.9 | 5,442.0 | 3,892.2 | 173.9 |
| 6 | 234.3 | 351.8 | 309.4 | −17.0 | 50.9 | −2.4 | 240.4 | 2.84% | 1,547.5 | 5,433.6 | 3,886.1 | 139.0 |
| 7 | 204.3 | 323.3 | 276.0 | −11.8 | 43.4 | −4.5 | 215.6 | 2.73% | 1,543.0 | 5,417.8 | 3,874.8 | 113.8 |
| 8 | 184.2 | 295.9 | 247.9 | −11.1 | 37.0 | −6.3 | 200.1 | 2.70% | 1,536.6 | 5,395.6 | 3,859.0 | 96.4 |
| 9 | 172.4 | 273.2 | 227.7 | −7.0 | 31.5 | −6.0 | 187.5 | 2.68% | 1,530.7 | 5,374.6 | 3,843.9 | 82.4 |
| 10 | 165.0 | 254.4 | 214.2 | −6.7 | 26.8 | −5.7 | **179.4** | **2.68%** | 1,524.9 | 5,354.5 | 3,829.6 | 72.0 |

Period-10 bridge: `165.0 + 254.4 − 214.2 − (−6.7) − 26.8 − 5.7 = 179.4`.

Terminal year: revenue `$6,628.0m`, OP margin 4.44%, NI common `$163.1m`, D&A `$251.9m`, capex `$212.1m`, WC release `$6.6m`, other `$26.5m`, debt repayment `$5.7m`, owner cash `$177.3m`.

Valuation:

`($2,149.7m + $673.9m + $2,206m) ÷ 337.860m = $14.89/share`

Net-borrowing-zero value: **$14.97/share**. It is slightly higher because the representative path uses operating cash to repay debt as invested capital contracts. Unfloored value is $14.89.

## Terminal economics and sensitivities

The terminal value is period-11 owner cash divided by `r − g`, discounted from the end of period 10. Period-11 revenue grows from period 10 at the terminal rate, while period-10 margins and reinvestment ratios are held constant.

| Outcome | Terminal g | Reinvestment rate, period 10 | `g / reinvestment rate` | Period-10 incremental NOPAT / net investment | Period-10 NOPAT / average IC | r |
|---|---:|---:|---:|---:|---:|---:|
| W1 | 2.50% | 8.44% | 29.61% | 38.14% | 30.05% | 9.56% |
| W2 | 2.50% | 11.36% | 22.01% | 27.31% | 25.99% | 9.56% |
| W3 | 2.00% | 15.21% | 13.15% | 20.30% | 20.65% | 9.56% |
| W4 | 0.50% | 6.17% | 8.10% | 31.15% | 14.17% | 9.56% |
| W5 | −1.00% | −9.28% | 10.77% | 39.92% | 4.03% | 9.56% |

For comparison, TTM NOPAT is `$1,043.224m = $1,433m × (1 − 27.2%)`; dividing by the `$5,439m` opening invested-capital measure gives 19.18%.

W1–W3’s implied new-capital returns above `r` rely on the research-stage structural moats:

- KFC’s exclusive mainland China master licence through October 2066 and its accumulated brand preference.
- Owned mainland Pizza Hut IP and accumulated brand preference.

These barriers are segment-specific and survive beyond period 10 unless brand substitution, legal challenge or licence breach destroys their benefit. [2025 10-K, business and franchising discussion](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm); [amended master licence agreement](https://www.sec.gov/Archives/edgar/data/1673358/000119312526339048/yumc-ex10_1.htm).

W4’s normalized `g/reinvestment` return is below `r`; its high one-year incremental statistic is a small-denominator recovery artifact and is not used to justify terminal excess returns. W5 has negative growth and negative net reinvestment, so `g/reinvestment` is not a positive new-capital return; its 4.03% terminal ROIC is below `r`.

Existing ten-year franchise-contract switching costs are not assumed to survive into the terminal period. Returns after each current contract expires depend on renewal supported by brand and protected IP, not on the expiring contractual lock-in.

### Per-share sensitivities

“Pre-fade held” mechanically holds year-5 unit, SSS, margin, capex, D&A, WC and other-reinvestment ratios through periods 6–10, while retaining the same terminal growth rate. It is a sensitivity, not an additional outcome.

| Outcome | r − 100 bp | Base r | r + 100 bp | Pre-fade held | Net borrowing zero |
|---|---:|---:|---:|---:|---:|
| W1 | $76.16 | **$65.66** | $57.79 | $67.92 | $63.99 |
| W2 | $66.21 | **$57.36** | $50.73 | $58.86 | $55.57 |
| W3 | $50.93 | **$44.82** | $40.16 | $44.85 | $43.01 |
| W4 | $32.23 | **$29.32** | $27.01 | $27.34 | $28.77 |
| W5 | $15.53 | **$14.89** | $14.35 | $14.81 | $14.97 |

## Limitations and unresolved items

- The `$390m` equity-investment add-back uses carrying value as directed by the research baseline. The disclosed Sunner quoted value was below carrying value, so realizable value may be lower.
- Transfer-pricing and potential separation-tax exposures cannot be reasonably estimated from the filing. No invented reserve is deducted.
- Most operations are RMB-denominated, but the schedules are in reported USD and assume no modeled translation change. FX can materially change reported revenue and value without changing local operating economics.
- The 3.8% refinancing rate is a judgment, not a signed long-term debt quote. The filed bridge matures within twelve months and management was still evaluating long-term financing.
- No numerical KFC growth-incentive royalty discount is included because its sales thresholds and payment amounts are redacted.
- No future acquisition is assumed. If W1 requires acquisitions rather than organic modules and distribution, its other-reinvestment line understates funding.
- The DCF removes income earned by excess cash and investments but adds the assets at valuation. Ordinary restaurant lease expense remains in operating margins; operating lease liabilities are not treated as debt.
- Every outcome remains owner-cash positive, so no owner-funded shortfall or equity floor is triggered.
- The probability-weighted value is a scenario value, not an empirical statistical expectation and not a market-price comparison.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — DCF initialized; W1 OP margins reconciled to its detailed owner-cash bridge | W1 | 12% → 12% | Not set → **$65.66** |
| M2 — DCF initialized; W2 OP margins reconciled to its detailed owner-cash bridge | W2 | 38% → 38% | Not set → **$57.36** |
| M3 — DCF initialized from the retained value/volume mechanism | W3 | 28% → 28% | Not set → **$44.82** |
| M4 — DCF initialized with retrenchment and later margin recovery | W4 | 17% → 17% | Not set → **$29.32** |
| M5 — DCF initialized as a solvent declining/harvesting business | W5 | 5% → 5% | Not set → **$14.89** |

Probability-weighted scenario value:

`12% × $65.655510 + 38% × $57.363401 + 28% × $44.822056 + 17% × $29.324222 + 5% × $14.886721 = $47.956383`, or **$47.96 per diluted share**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Brand platform | 12% | **$65.66** |
| W2 | White-space compounding | 38% | **$57.36** |
| W3 | Value-volume balance | 28% | **$44.82** |
| W4 | Network saturation | 17% | **$29.32** |
| W5 | Brand displacement | 5% | **$14.89** |
| **Total / weighted value** |  | **100%** | **$47.96** |