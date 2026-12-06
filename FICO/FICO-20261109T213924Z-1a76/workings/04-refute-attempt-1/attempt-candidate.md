# Fair Isaac Corporation — refute stage

The corrected probability-weighted scenario value is **$596.65 per share**, down **$21.52** from $618.17. Three valuation errors were reproduced and corrected:

- Software product revenue was split using ARR rather than the product revenue disclosed in the 10-K.
- `L` used face debt instead of balance-sheet debt.
- Accrued interest and the after-tax litigation settlement were excluded from operations but never deducted from equity.

Outcomes and probabilities remain unchanged. All figures are USD millions except per-share amounts. **S** means sourced fact, **D** derived amount and **J** judgment. Primary sources were rechecked November 9, 2026 at approximately 16:40 CST.

## Findings

### R1 — the forecast used the wrong Platform revenue starting point

The model allocated FY2026 Software product revenue by ARR:

`$808.118 × $452.600 / ($452.600 + $398.300) = $429.844 Platform`

That is not the filed revenue split. FICO reports **$382.782 million Platform product revenue** and **$425.336 million non-Platform product revenue**. ARR and recognized revenue have different timing and composition, so ARR cannot replace the disclosed product table. **S/D** [FY2026 10-K, Note 9 revenue table, pp. 71–74](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

Applying the filed split reduces O1/O2/O3/O4 by respectively **$21.75/$11.36/$39.39/$5.16** per share and weighted value by **$16.88**.

### R2 — `L` used face principal rather than balance-sheet debt

The policy defines `L` as latest balance-sheet debt divided by invested capital. The model used **$5,285.000 million face principal**, but the balance sheet reports **$5,259.104 million carrying debt**, comprising current and long-term portions after unamortized discounts and issuance costs. **S** [FY2026 10-K, balance sheet p. 57 and Note 7 pp. 68–70](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

Face principal remains appropriate for contractual maturities and the interest schedule; it is not the policy numerator for `L`. Correcting the numerator reduces weighted value another **$0.23 per share**.

### R3 — two excluded liabilities were omitted from equity value

The model excluded the $65 million proposed settlement and $52.269 million accrued interest from operating working capital, but did not subtract either from equity. It simultaneously retained the settlement’s $15.600 million deferred-tax asset inside operating assets.

The corrected classification is:

- Operating DTA: `95.663 − 15.600 settlement DTA + 11.503 sale DTL = 91.566`.
- Net settlement liability: `65.000 − 15.600 = 49.400`.
- Accrued interest liability: `52.269`.
- Corrected excess assets: `67.599 excess cash + 36.424 after-tax sale receivable − 49.400 − 52.269 = 2.354`.

Adding back the sale DTL to operating DTA prevents subtracting that tax twice because the sale receivable is already entered net of tax. **S/D** [FY2026 10-K, balance sheet p. 57, accrued-liability table in Note 6, and deferred-tax table in Note 11](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

This reduces weighted value another **$4.40 per share**.

### R4 — TTM owner cash omitted an identified investment

The cash-flow statement reports **$12.810 million of purchases of other investments**. Research instead reported that no other reinvestment was identified. Because the acquired asset was not separately added to valuation, the outflow belongs in the owner-cash bridge. **S/D** [FY2026 10-K, cash-flow statement p. 60](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

Corrected TTM owner cash is:

`834.967 NI + 16.718 D&A − 37.690 capex − (−51.216 WC investment) − 12.810 other investment = 852.401 before borrowing`

After $2,210.000 net borrowing, mechanical owner cash is **$3,062.401**, not $3,075.211. The lower baseline does not change any partition assignment or valuation.

### R5 — the latest-quarter margin audit used rounded inputs

Exact Q4 figures are revenue **$657.049**, operating income **$266.552**, settlement **$65.000**, and restructuring **$27.293**. Normalized margin is therefore:

`(266.552 + 65.000 + 27.293) / 657.049 = 54.614648%`

The model reported 54.642314% from rounded headline inputs. This 2.77-basis-point error affected only its run-rate comparison, not forecast cash flows. **S/D** [FICO, Fourth Quarter Fiscal 2026 Results, consolidated statements](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm)

### R6 — O5 omitted contractual term-loan repayments

O5 assumed no ordinary refinancing and stated that required repayments would reduce owner cash, yet recorded zero net borrowing. The filed maturities require **$337.5 million in FY2027** and **$847.5 million in FY2028**. **S** [FY2026 10-K, Note 7 maturity table, pp. 68–70](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

Corrected O5 owner cash is negative $520.5 in P1 and negative $1,373.2 in P2. Unfloored equity declines by **$990.1 million**, but the common-equity floor already bound, leaving O5 at $0.00.

### Unapplied challenges

- **Share count:** 21.684871 million adds September 30 unvested awards to October 23 shares outstanding. Awards vesting between those dates could be counted twice, but the filing does not disclose intervening activity. The alternative 21.505929 million denominator raises weighted value by $4.96; neither count is demonstrably superior.
- **Period-1 timing:** the “component build” merely allocates annual totals evenly over 365 days. FICO provided no quantitative FY2027 guidance or post-September balance sheet, so a better quarterly allocation cannot be established.
- **O3 and terminal returns:** the 51% P10 Software margin exceeds the filed five-year maximum of 32.61%, and terminal RONIC is 120%–130%. These are disclosed judgments, not sourced company targets. No primary evidence proves them wrong, but no source verifies their magnitude.
- **Unsettled repurchases:** the 10-K discloses $28.162 million of repurchases not yet settled, without identifying the balance-sheet line. If wholly omitted, the direct downside bound is $1.30 per operating-outcome share and $1.26 weighted; it may already reside in other accrued liabilities.
- **Moats:** no reclassification is supported. Classic eligibility was already time-boxed; patents were time-boxed; structural treatment was limited to demonstrated workflow and Platform switching costs, trade secrets and brand. Rival adoption remains the identified erosion channel. [FHFA, “Credit Scores—Current Status”](https://www.fhfa.gov/credit-scores), [Fannie Mae, “Credit Score Models—Adoption”](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models), [Rocket adoption announcement](https://www.rocketcompanies.com/press-release/rocket-mortgage-becomes-first-home-lender-to-use-vantagescore-as-its-preferred-scoring-model-on-all-eligible-loans/)
- **SBC:** the alleged omission is rejected. FY2026 segment operating income exceeded consolidated operating income by $473.789 million; after removing the $92.293 million settlement and restructuring charges, the normalized central-cost residual is $381.496 million, or 15.05% of revenue. That reconciles to the model’s central-cost ratios and shows SBC remained embedded in operating expense rather than added back.

## Corrections

### Shared constants and baseline

`r = 9.29% = 4.88% Treasury 10-year par yield on 2026-11-09 + 4.41% Damodaran implied ERP dated 2026-11-01.` Both terms and their sum were independently rechecked. [US Treasury, Daily Treasury Par Yield Curve Rates, November 9 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

| Corrected constant | Amount | Status |
|---|---:|---|
| Valuation date | 2026-11-09 | S |
| Security | Fair Isaac Corporation common stock, NYSE: FICO | S |
| Diluted shares | 21.684871m | D/J; retained |
| Operating NWC | $181.220 | D |
| Net PPE | 97.142 | S |
| Net other operating assets | 903.463 | D |
| Minimum operating cash | 150.000 | J |
| Opening invested capital | **1,331.825** | D |
| Balance-sheet debt for `L` | **5,259.104** | S |
| `L` | **3.948795074** | D |
| Face debt for interest/maturities | 5,285.000 | S |
| Excess assets net of excluded liabilities | **2.354** | D |
| Hurdle `r` | **9.29%** | D |

The five-year revenue, margin, segment, D&A, capex, working-capital and SBC histories otherwise reconcile to the FY2024 and FY2026 filings. [FY2024 10-K, financial statements pp. 55–57 and segment tables pp. 80–82](https://www.sec.gov/Archives/edgar/data/814547/000162828024045719/fico-20240930.htm)

### Corrected TTM baseline

No FY2027 interim filing existed on the valuation date, so the TTM remains FY2026.

| Line | FY2026/TTM |
|---|---:|
| Revenue | $2,534.873 |
| Common net income | 834.967 |
| D&A | 16.718 |
| Capex | (37.690) |
| Working-capital investment | **(51.216)** |
| Other identified reinvestment | **12.810** |
| Owner cash before borrowing | **852.401** |
| New debt less repayments | 2,210.000 |
| Mechanical owner cash | **3,062.401** |

### Corrected operating schedules

Each row independently satisfies:

`owner cash = NI + D&A − capex − ΔWC + net borrowing`

and:

`invested capital = $150 operating cash + NWC + net PPE + $903.463 other operating assets`.

#### O1 — Direct expansion

| P | End | Scores | Platform | Legacy | Services | Revenue | Op. income | NI | D&A | Capex | ΔWC | Net borrowing | Owner cash | Debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,734.8 | 516.8 | 348.8 | 59.6 | 2,660.0 | 1,453.2 | 854.8 | 18.6 | 47.9 | 5.0 | 135.2 | 955.8 | 5,420.2 |
| 2 | 2028-11-08 | 1,894.1 | 671.8 | 296.5 | 53.7 | 2,916.0 | 1,632.9 | 975.7 | 20.4 | 55.4 | 12.1 | 185.9 | 1,114.6 | 5,606.1 |
| 3 | 2029-11-08 | 2,108.1 | 839.7 | 260.9 | 51.0 | 3,259.7 | 1,869.9 | 1,138.9 | 22.8 | 61.9 | 16.9 | 221.0 | 1,304.0 | 5,827.1 |
| 4 | 2030-11-08 | 2,302.1 | 1,007.7 | 234.8 | 51.0 | 3,595.5 | 2,093.1 | 1,290.2 | 25.2 | 64.7 | 15.0 | 215.3 | 1,451.0 | 6,042.4 |
| 5 | 2031-11-08 | 2,466.0 | 1,189.1 | 216.0 | 52.0 | 3,923.0 | 2,307.3 | 1,439.2 | 27.5 | 66.7 | 13.1 | 206.7 | 1,593.5 | 6,249.1 |
| 6 | 2032-11-08 | 2,616.1 | 1,367.4 | 203.1 | 53.0 | 4,239.6 | 2,492.0 | 1,566.6 | 29.7 | 67.8 | 15.4 | 211.4 | 1,724.5 | 6,460.6 |
| 7 | 2033-11-08 | 2,748.5 | 1,531.5 | 194.9 | 54.1 | 4,529.0 | 2,642.4 | 1,668.5 | 31.7 | 67.9 | 13.1 | 194.9 | 1,814.0 | 6,655.5 |
| 8 | 2034-11-08 | 2,859.4 | 1,684.7 | 189.1 | 55.2 | 4,788.4 | 2,756.2 | 1,744.1 | 33.5 | 71.8 | 15.6 | 212.7 | 1,902.9 | 6,868.2 |
| 9 | 2035-11-08 | 2,960.4 | 1,819.4 | 185.3 | 56.3 | 5,021.4 | 2,861.1 | 1,812.2 | 35.1 | 75.3 | 14.0 | 213.8 | 1,971.9 | 7,082.0 |
| 10 | 2036-11-08 | 3,049.9 | 1,910.4 | 183.4 | 57.4 | 5,201.1 | 2,944.5 | 1,864.5 | 36.4 | 78.0 | 10.8 | 206.9 | 2,019.0 | 7,288.9 |

#### O2 — Contracted durability

| P | End | Scores | Platform | Legacy | Services | Revenue | Op. income | NI | D&A | Capex | ΔWC | Net borrowing | Owner cash | Debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,617.9 | 478.5 | 348.8 | 55.9 | 2,501.0 | 1,320.9 | 756.9 | 17.5 | 42.5 | −1.1 | 94.2 | 827.2 | 5,379.2 |
| 2 | 2028-11-08 | 1,650.2 | 583.7 | 296.5 | 50.3 | 2,580.7 | 1,374.7 | 782.4 | 18.1 | 43.9 | 3.2 | 114.4 | 867.8 | 5,493.6 |
| 3 | 2029-11-08 | 1,708.4 | 688.8 | 260.9 | 47.8 | 2,705.9 | 1,453.7 | 827.8 | 18.9 | 46.0 | 6.2 | 131.3 | 925.8 | 5,624.9 |
| 4 | 2030-11-08 | 1,768.6 | 792.1 | 234.8 | 47.8 | 2,843.3 | 1,539.8 | 879.3 | 19.9 | 45.5 | 6.8 | 127.8 | 974.8 | 5,752.7 |
| 5 | 2031-11-08 | 1,840.0 | 887.2 | 216.0 | 48.8 | 2,992.0 | 1,626.6 | 937.6 | 20.9 | 47.9 | 7.3 | 135.0 | 1,038.4 | 5,887.7 |
| 6 | 2032-11-08 | 1,905.0 | 975.9 | 203.1 | 49.7 | 3,133.7 | 1,698.5 | 984.6 | 21.9 | 47.0 | 6.5 | 124.7 | 1,077.7 | 6,012.4 |
| 7 | 2033-11-08 | 1,972.2 | 1,054.0 | 194.9 | 50.7 | 3,271.8 | 1,761.6 | 1,025.5 | 22.9 | 49.1 | 6.0 | 127.0 | 1,120.3 | 6,139.4 |
| 8 | 2034-11-08 | 2,031.8 | 1,127.8 | 189.1 | 51.7 | 3,400.4 | 1,811.4 | 1,056.5 | 23.8 | 47.6 | 5.1 | 114.1 | 1,141.7 | 6,253.4 |
| 9 | 2035-11-08 | 2,082.9 | 1,195.4 | 185.3 | 52.8 | 3,516.4 | 1,853.4 | 1,082.3 | 24.6 | 49.2 | 7.5 | 127.0 | 1,177.2 | 6,380.4 |
| 10 | 2036-11-08 | 2,135.3 | 1,243.3 | 183.4 | 53.8 | 3,615.8 | 1,887.7 | 1,101.8 | 25.3 | 50.6 | 6.5 | 125.5 | 1,195.5 | 6,505.9 |

#### O3 — Software pivot

| P | End | Scores | Platform | Legacy | Services | Revenue | Op. income | NI | D&A | Capex | ΔWC | Net borrowing | Owner cash | Debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,457.3 | 535.9 | 340.3 | 52.2 | 2,385.6 | 1,188.5 | 658.9 | 19.1 | 52.5 | 9.6 | 169.9 | 785.8 | 5,454.9 |
| 2 | 2028-11-08 | 1,243.9 | 723.5 | 279.0 | 44.3 | 2,290.7 | 1,058.2 | 536.8 | 18.3 | 52.7 | −7.6 | 105.7 | 615.8 | 5,560.6 |
| 3 | 2029-11-08 | 1,097.1 | 940.5 | 237.2 | 39.9 | 2,314.7 | 1,013.9 | 486.9 | 20.8 | 53.2 | −0.4 | 126.4 | 581.3 | 5,687.0 |
| 4 | 2030-11-08 | 1,009.4 | 1,175.6 | 208.7 | 37.9 | 2,431.6 | 1,046.1 | 496.3 | 21.9 | 53.5 | 6.8 | 151.7 | 609.6 | 5,838.7 |
| 5 | 2031-11-08 | 968.5 | 1,434.3 | 187.8 | 37.9 | 2,628.5 | 1,137.2 | 552.0 | 26.3 | 55.2 | 10.1 | 154.1 | 667.1 | 5,992.8 |
| 6 | 2032-11-08 | 958.6 | 1,692.4 | 172.8 | 38.3 | 2,862.1 | 1,236.9 | 613.8 | 28.6 | 57.2 | 12.0 | 160.5 | 733.7 | 6,153.3 |
| 7 | 2033-11-08 | 968.2 | 1,946.3 | 162.4 | 38.7 | 3,115.6 | 1,349.8 | 689.2 | 31.2 | 59.2 | 12.5 | 160.2 | 808.8 | 6,313.5 |
| 8 | 2034-11-08 | 977.9 | 2,179.8 | 154.3 | 39.1 | 3,351.1 | 1,446.7 | 752.9 | 33.5 | 60.3 | 10.3 | 146.4 | 862.1 | 6,459.8 |
| 9 | 2035-11-08 | 992.6 | 2,376.0 | 148.1 | 39.5 | 3,556.2 | 1,563.9 | 832.3 | 35.6 | 60.5 | 14.4 | 155.0 | 948.0 | 6,614.8 |
| 10 | 2036-11-08 | 1,007.5 | 2,494.8 | 145.2 | 39.9 | 3,687.4 | 1,705.0 | 928.8 | 36.9 | 59.0 | 9.2 | 123.6 | 1,021.1 | 6,738.5 |

#### O4 — Core erosion

| P | End | Scores | Platform | Legacy | Services | Revenue | Op. income | NI | D&A | Capex | ΔWC | Net borrowing | Owner cash | Debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,292.0 | 440.2 | 331.8 | 48.4 | 2,112.4 | 936.0 | 458.0 | 14.8 | 25.3 | 8.9 | 76.9 | 515.4 | 5,361.9 |
| 2 | 2028-11-08 | 953.5 | 484.2 | 265.4 | 38.8 | 1,741.9 | 675.0 | 251.5 | 12.2 | 20.9 | −29.9 | −83.5 | 189.1 | 5,278.3 |
| 3 | 2029-11-08 | 745.7 | 523.0 | 217.6 | 34.9 | 1,521.1 | 532.1 | 149.6 | 10.6 | 16.7 | −20.3 | −56.2 | 107.7 | 5,222.1 |
| 4 | 2030-11-08 | 637.5 | 554.3 | 185.0 | 33.1 | 1,410.0 | 481.6 | 114.9 | 9.9 | 15.5 | −13.0 | −29.2 | 93.0 | 5,192.9 |
| 5 | 2031-11-08 | 568.9 | 582.1 | 162.8 | 33.1 | 1,346.9 | 451.3 | 93.8 | 9.4 | 13.5 | −8.4 | −17.1 | 81.0 | 5,175.8 |
| 6 | 2032-11-08 | 551.9 | 605.3 | 146.5 | 33.1 | 1,336.9 | 453.5 | 96.2 | 9.4 | 13.4 | −3.6 | 1.8 | 97.6 | 5,177.6 |
| 7 | 2033-11-08 | 557.4 | 623.5 | 134.8 | 33.1 | 1,348.8 | 474.8 | 111.9 | 9.4 | 13.5 | −1.7 | 9.4 | 118.9 | 5,187.0 |
| 8 | 2034-11-08 | 563.0 | 642.2 | 126.7 | 33.1 | 1,365.0 | 489.3 | 122.2 | 9.6 | 13.7 | −1.4 | 10.8 | 130.2 | 5,197.7 |
| 9 | 2035-11-08 | 574.3 | 658.3 | 120.4 | 33.1 | 1,386.0 | 505.9 | 134.0 | 9.7 | 13.9 | 0.3 | 17.8 | 147.2 | 5,215.5 |
| 10 | 2036-11-08 | 580.0 | 671.4 | 116.8 | 33.1 | 1,401.3 | 519.5 | 143.2 | 9.8 | 14.0 | −0.2 | 16.0 | 155.1 | 5,231.4 |

#### O5 — Financing distress

| P | End | Revenue | Op. income | Interest | NI | D&A | Capex | ΔWC | Debt repayment | Owner cash | Ending debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-08 | 1,832.0 | 274.8 | 422.8 | −148.0 | 18.3 | 18.3 | 35.0 | −337.5 | **−520.5** | 4,947.5 |
| 2 | 2028-11-08 | 1,177.0 | −76.5 | 494.8 | −571.3 | 11.8 | 5.9 | −39.6 | −847.5 | **−1,373.2** | 4,100.0 |

PV of pre-event owner contributions is negative $1,625.9; adding $2.354 of net excess assets produces negative $1,623.6 unfloored equity. Reported common value remains $0.

### Period-1 and partition checks

The exact Q4 annualized revenue run rate is $2,628.196. No numerical FY2027 revenue, margin, capex or D&A guidance existed.

| Outcome | P1 revenue | Versus run rate | P1 margin | Capex | D&A | Result |
|---|---:|---:|---:|---:|---:|---|
| O1 | 2,660.0 | +1.21% | 54.63% | 47.9 | 18.6 | Capex +21.6%; consistent with direct/10T implementation judgment |
| O2 | 2,501.0 | −4.84% | 52.81% | 42.5 | 17.5 | Within ordinary outcome variation |
| O3 | 2,385.6 | −9.23% | 49.82% | 52.5 | 19.1 | Capex +33.4%; required by the Platform replacement mechanism |
| O4 | 2,112.4 | −19.62% | 44.31% | 25.3 | 14.8 | Immediate score and software impairment |
| O5 | 1,832.0 | −30.30% | 15.00% | 18.3 | 18.3 | Distress-causing impairment |

The model’s uniform daily allocation remains an unresolved timing convention. September 30–November 8 cash movements are elapsed and excluded, while the September 30 balance sheet remains the opening balance because no primary disclosure measures those movements.

| Outcome | P5 decisive tests | P10 decisive tests | Assignment |
|---|---|---|---|
| O1 | Direct enabled; share 80%; real Scores 1.352; real OCF 1.474 | Share 85%; real Scores 1.514; real OCF 1.744 | Pass O1 |
| O2 | Direct absent; share 56%; real Scores 1.009; real OCF 0.960 | Share 52%; real Scores 1.060; real OCF 1.030 | Pass O2 after O1 fails |
| O3 | Platform ARR share 90.6%; O1/O2 share tests fail | Software/Score OI 1.884; real OCF 0.864 | Pass O3 |
| O4 | O1/O2 fail | Software/Score OI 0.728; real OCF 0.134 | O4 residual |
| O5 | No event in P1 | Qualifying financing event in P2 | O5 supersedes |

The sequential rule remains mutually exclusive and exhaustive: O5 is tested first; O1, O2 and O3 are tested in order only after prior branches fail; O4 receives every solvent residual. Cross-cutting shocks are assigned by their resulting condition. No probability rationale contradicts the rechecked primary evidence.

### Terminal and valuation recheck

| Item | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| Terminal growth | 3.0% | 3.0% | 3.0% | 2.0% |
| Terminal revenue | 5,357.1 | 3,724.2 | 3,798.0 | 1,429.4 |
| Operating income | 3,032.8 | 1,944.4 | 1,756.1 | 529.9 |
| Operating margin | 56.61% | 52.21% | 46.24% | 37.07% |
| Common NI | 1,920.7 | 1,137.9 | 960.5 | 150.2 |
| D&A | 37.5 | 26.1 | 38.0 | 10.0 |
| Capex | 80.4 | 52.1 | 60.8 | 14.3 |
| ΔWC | 9.4 | 7.1 | 7.7 | 2.2 |
| Net investment | 52.2 | 33.1 | 30.5 | 6.5 |
| Net borrowing | 206.2 | 130.8 | 120.6 | 25.8 |
| Terminal owner cash | 2,074.6 | 1,235.6 | 1,050.5 | 169.4 |
| Terminal value | 32,983.1 | 19,643.8 | 16,700.9 | 2,324.1 |
| PV P1–P10 | 9,483.5 | 6,357.8 | 4,669.6 | 1,144.7 |
| PV terminal | 13,567.1 | 8,080.2 | 6,869.6 | 956.0 |
| Unfloored equity | 23,053.0 | 14,440.3 | 11,541.6 | 2,103.0 |
| Corrected per share | **$1,063.09** | **$665.92** | **$532.24** | **$96.98** |
| Zero-net-borrowing value | $979.54 | $614.25 | $483.50 | $91.25 |
| Value at `r − 100 bp` | $1,275.55 | $793.25 | $638.89 | $110.69 |
| Value at `r + 100 bp` | $909.27 | $573.54 | $455.22 | $86.62 |
| P5 ratios held through P10 | $1,225.37 | $723.23 | $567.59 | $46.22 |
| Terminal reinvestment rate | 2.33% | 2.30% | 2.35% | 1.67% |
| Implied RONIC | 128.93% | 130.33% | 127.69% | 120.10% |
| Balance-sheet RONIC | 125.18% | 126.53% | 123.97% | 117.74% |

All revenue totals, owner-cash bridges and balance-sheet equations reconcile within $0.000001 million. Probabilities sum to exactly 1.00. Discount factors were rebuilt by repeated decimal multiplication. The independent script is [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/FICO/FICO-20261109T213924Z-1a76/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Model inferred Platform product revenue from ARR despite the 10-K reporting $382.782 Platform and $425.336 non-Platform revenue. Use the filed split. | Confirmed | Yes | O1 −$21.75; O2 −$11.36; O3 −$39.39; O4 −$5.16; O5 $0.00; weighted −$16.88. Model-exact estimates. |
| R2 | Calculation error | `L` used $5,285.000 face debt rather than $5,259.104 balance-sheet debt. | Confirmed | Yes | O1 −$0.41; O2 −$0.25; O3 −$0.24; O4 −$0.03; O5 $0.00; weighted −$0.23. Model-exact estimates. |
| R3 | Calculation error | Settlement and accrued-interest liabilities were excluded from operations but not deducted from equity; related deferred taxes were inconsistently classified. Correct excess assets to $2.354 and IC to $1,331.825. | Confirmed | Yes | O1 −$4.43; O2 −$4.53; O3 −$4.54; O4 −$4.67; O5 $0.00 because floor binds; weighted −$4.40. Model-exact estimates. |
| R4 | Calculation error | TTM owner cash omitted $12.810 of purchases of other investments. Correct pre-borrowing owner cash to $852.401 and mechanical owner cash to $3,062.401. | Confirmed | Yes | $0.00 for O1–O5 and weighted value; corrected partition baseline does not change a branch. |
| R5 | Calculation error | Q4 normalized-margin audit used rounded figures; exact result is 54.614648%, not 54.642314%. | Confirmed | Yes | $0.00 for every outcome and weighted value; comparison-table correction only. |
| R6 | Calculation error | O5 omitted $337.5/$847.5 scheduled term-loan repayments despite assuming ordinary refinancing unavailable. | Confirmed | Yes | O5 $0.00 and weighted $0.00 because the equity floor already binds; unfloored equity decreases $990.1m. |
| R7 | Assumption | Valuation-date diluted count may double-count awards vesting between September 30 and the October 23 cover count; intervening activity is undisclosed. | Unresolved | No | Alternative-count estimate: O1 +$8.85; O2 +$5.54; O3 +$4.43; O4 +$0.81; O5 $0.00; weighted +$4.96. |
| R8 | Assumption | P1 “component” schedule is a uniform daily allocation and leaves the September 30 balance sheet unadjusted at November 9. No post-balance quantitative disclosure permits correction. | Unresolved | No | Cannot compute for O1–O5 or weighted value without unsupported quarterly and balance-sheet assumptions. |
| R9 | Assumption | O3’s 51% Software margin and all 120%–130% terminal RONICs lack direct company targets; named structural moats exist but do not quantify these returns. | Unresolved | No | O1/O2/O4/O5 $0.00; O3 and weighted effect cannot be computed without choosing an unsupported margin or redefining O3. |
| R10 | Assumption | $28.162 of unsettled repurchases may be in other accrued liabilities, but the filing does not locate it. Verify before treating it as an additional liability. | Unresolved | No | Downside bound if wholly omitted: O1–O4 −$1.30 each; O5 $0.00; weighted −$1.26. |
| R11 | Assumption | Challenge to moat durability: regulatory standing and patents were already time-boxed; structural treatment was limited to installed switching costs, trade secrets and brand with explicit erosion channels. | Rejected | No | $0.00 for O1–O5 and weighted value. |
| R12 | Calculation error | Challenge that SBC was omitted: normalized segment-to-consolidated reconciliation shows central-cost ratios embed SBC; no addback occurred. | Rejected | No | $0.00 for O1–O5 and weighted value. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Direct expansion | $1,089.69 | **$1,063.09** |
| O2 Contracted durability | 682.06 | **665.92** |
| O3 Software pivot | 576.41 | **532.24** |
| O4 Core erosion | 106.84 | **96.98** |
| O5 Financing distress | 0.00 | **0.00** |
| Probability-weighted | $618.17 | **$596.65** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct expansion | 18% | **$1,063.09** |
| O2 | Contracted durability | 44% | **$665.92** |
| O3 | Software pivot | 18% | **$532.24** |
| O4 | Core erosion | 17% | **$96.98** |
| O5 | Financing distress | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$596.65** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 18% → 18% | $1,089.69 → $1,067.93 |
| R1 | O2 | 44% → 44% | $682.06 → $670.70 |
| R1 | O3 | 18% → 18% | $576.41 → $537.02 |
| R1 | O4 | 17% → 17% | $106.84 → $101.68 |
| R1 | O5 | 3% → 3% | $0.00 → $0.00 |
| R1 | Weighted | 100% → 100% | $618.17 → $601.29 |
| R2 | O1 | 18% → 18% | $1,067.93 → $1,067.52 |
| R2 | O2 | 44% → 44% | $670.70 → $670.45 |
| R2 | O3 | 18% → 18% | $537.02 → $536.78 |
| R2 | O4 | 17% → 17% | $101.68 → $101.65 |
| R2 | O5 | 3% → 3% | $0.00 → $0.00 |
| R2 | Weighted | 100% → 100% | $601.29 → $601.05 |
| R3 | O1 | 18% → 18% | $1,067.52 → $1,063.09 |
| R3 | O2 | 44% → 44% | $670.45 → $665.92 |
| R3 | O3 | 18% → 18% | $536.78 → $532.24 |
| R3 | O4 | 17% → 17% | $101.65 → $96.98 |
| R3 | O5 | 3% → 3% | $0.00 → $0.00 |
| R3 | Weighted | 100% → 100% | $601.05 → $596.65 |
| R4 | O1–O5 | Unchanged | Values unchanged; baseline owner cash corrected |
| R5 | O1–O5 | Unchanged | Values unchanged; run-rate audit corrected |
| R6 | O5 | 3% → 3% | $0.00 → $0.00; unfloored equity reduced $990.1m |