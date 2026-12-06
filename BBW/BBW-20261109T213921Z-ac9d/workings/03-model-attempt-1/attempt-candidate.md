**Constants — `r = 9.2700% = 4.8600%` U.S. Treasury nominal 10-year par yield (November 6, 2026) `+ 4.4100%` Damodaran implied U.S. ERP, trailing 12 months with adjusted payout (November 1, 2026); valuation date November 9, 2026; diluted shares `12.330489m`; excess assets `$0`; `L = $0 debt / $159.993m invested capital = 0%`; schedules are USD millions except percentages and per-share values.** The rate inputs are sourced facts from the [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 2026 table, November 6 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Their decimal sum, `0.0486 + 0.0441 = 0.0927`, is derived without intermediate rounding.

# BBW — Model stage

## Result

The probability-weighted scenario value is **$24.21 per diluted share**. This is a scenario-weighted DCF result, not an empirical expectation or a comparison with BBW’s market quote.

| ID | Outcome | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand platform | 15% | **$43.03** |
| O2 | Store engine | 41% | **$28.18** |
| O3 | External pivot | 18% | **$24.04** |
| O4 | Managed contraction | 23% | **$8.15** |
| O5 | Solvency break | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$24.21** |

No outcome or probability changed from the weigh stage. Every representative forecast passes its intended partition-rule classification. No market quote, analyst estimate, price target, consensus input, or reverse DCF entered the assumptions.

All sources were retrieved November 9, 2026, approximately 16:18–16:45 CST. “Fact” means directly reported; “Derived” means reproduced arithmetic; “Judgment” means a model assumption.

The calculations and audit checks are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261109T213921Z-ac9d/workings/03-model-dcf.ps1). Decimal tests returned `0.1 + 0.2 = 0.3` and `(1.1)^2 = 1.21`. The maximum owner-cash bridge residual was zero; the invested-capital roll residual was less than `$0.00000000000000000000000001m`.

## Starting point and financing

The latest filed balance sheet is August 1, 2026. The operating-capital reconstruction is:

| Component | Amount | Classification |
|---|---:|---|
| Inventory + receivables + prepaids | 108.891 | Operating current assets |
| AP + accrued expenses + gift cards + deferred revenue | (48.462) | Operating current liabilities excluding leases |
| Operating working capital | **60.429** | Derived |
| Net PP&E | **79.058** | Filed |
| ROU asset less lease liabilities, deferred tax and other operating assets net | **5.506** | Derived net other operating assets |
| Minimum operating cash | **15.000** | Research-stage judgment |
| **Invested capital** | **159.993** | Derived |
| Financial debt | **0.000** | Filed |
| **`L`** | **0.000%** | Derived |

The underlying balance-sheet figures—cash `$14.004m`, inventory `$81.130m`, receivables `$16.383m`, prepaids `$11.378m`, PP&E `$79.058m`, ROU assets `$119.760m`, operating lease liabilities `$125.511m`, and no revolver borrowings—come from [Build-A-Bear’s Q2 FY2026 Form 10-Q, balance sheet pp. 4–6 and liquidity pp. 23–24](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm). The `$40m` facility had `$39.5m` available after a letter of credit and expires December 31, 2030, but unused availability does not establish a lender-funded share of incremental investment. Therefore `L=0` remains applicable to every outcome.

Operating lease obligations remain in occupancy economics and the operating balance sheet; they are not added again as financial debt. Interest expense is zero because opening and forecast financial debt are zero. Interest income is also zero because research found no excess cash to value separately.

The diluted share count is held at `12.330489m`: `12.319335m` shares outstanding September 8 plus `0.011154m` latest-quarter incremental dilution. No buyback accretion is forecast. [Q2 10-Q, cover and Notes 8–9](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm).

## Period dates and discount factors

Cash is received at each period end.

| Period | End date | Discount factor `(1+r)^t` | Present-value factor |
|---|---|---:|---:|
| P1 | 2027-11-09 | 1.092700 | 0.915164 |
| P2 | 2028-11-09 | 1.193993 | 0.837526 |
| P3 | 2029-11-09 | 1.304676 | 0.766474 |
| P4 | 2030-11-09 | 1.425620 | 0.701449 |
| P5 | 2031-11-09 | 1.557775 | 0.641941 |
| P6 | 2032-11-09 | 1.702181 | 0.587482 |
| P7 | 2033-11-09 | 1.859973 | 0.537642 |
| P8 | 2034-11-09 | 2.032392 | 0.492031 |
| P9 | 2035-11-09 | 2.220795 | 0.450289 |
| P10 | 2036-11-09 | 2.426663 | 0.412089 |

### Cash between the balance-sheet and valuation dates

The August 1 balance sheet is the latest filed balance sheet. The company subsequently disclosed `$1.5m` of repurchases through August 26, but it did not publish a complete November 9 cash balance. [Q2 results release, “Return of Capital”](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-reports-fiscal-second-quarter-2026-results).

Accordingly:

- August 2–November 9 operating cash, dividends, and repurchases are treated as past transactions, not future receipts.
- The August 1 operating balances are carried to November 9 as the latest measurable proxy.
- Operating cash is normalized to the research-stage `$15m` minimum; excess assets remain zero.
- No unreported Q3 cash flow is added to value.
- P1 begins November 10, 2026. The fiscal Q3 that ended October 31 is not counted as a future receipt.
- Any post-valuation operating shortfall is an owner contribution, valued as negative owner cash at `r` without changing shares.

## Baseline and model evidence

Starting TTM segment revenue is `$471.742m` DTC, `$41.524m` commercial, and `$4.485m` franchise, totaling `$517.751m`. These are derived from FY2025 plus current H1 less prior H1. The latest reported quarter had `$115.291m` revenue, `$11.631m` pretax income, `$8.760m` net income, `$4.112m` D&A, and `$8.552m` capex. [Q2 10-Q, statements pp. 5–6 and segment table pp. 14–15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm).

Management’s current FY2026 guidance is `$500m–$525m` revenue, `$53m–$61m` adjusted pretax income excluding the `$7m` prior-year refund, approximately `$25m` capex, `$17m` D&A, approximately 24% tax, commercial revenue approximately flat, and at least 50 net new global experience locations. [Q2 results release, “2026 Outlook”](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-reports-fiscal-second-quarter-2026-results).

The latest-quarter run rate excludes the identified `$7m` prior-year tariff item because management’s reconciliation reports no such adjustment in Q2. The filing says a remaining inventory-related refund benefit was recognized as inventory sold, but does not quantify the Q2 amount. It therefore cannot be removed; this is a limitation of the “one-off-free” run rate. [Q2 release, GAAP/non-GAAP reconciliation, lines for the 13 and 26 weeks ended August 1](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-reports-fiscal-second-quarter-2026-results).

Historical ratios used to size the paths were:

- Gross margin: 52.5%–55.8% in FY2021–FY2025; normalized TTM approximately 55.3%.
- Pretax margin: 12.3%–13.6% in FY2021–FY2025; normalized TTM approximately 11.7%.
- Capex/revenue: 2.0%–4.8% in FY2021–FY2025; TTM 6.7%.
- D&A/revenue: 2.7%–3.0% in FY2021–FY2025; TTM 3.0%.
- Working-capital investment/revenue: volatile, from 0.2% to 6.4% during FY2021–FY2025.

Sources are Build-A-Bear’s [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [FY2024 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774925012234/bbw20241216_10k.htm), [FY2023 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774924012440/bbw20240123_10k.htm), [FY2022 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774923010169/bbw20221214_10k.htm), and [FY2021 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774922008972/bbw20220129_10k.htm), consolidated statements and MD&A.

## Assumption register

All ten-entry vectors run from P1 through P10 and are judgments. Segment revenue rolls as:

- DTC: prior DTC × `(1 + price)` × `(1 + volume)`.
- Commercial: prior commercial revenue × `(1 + partner-location growth)` × `(1 + revenue-per-partner growth)`.
- Franchise: prior franchise revenue × `(1 + franchise-location growth)` × `(1 + revenue-per-location growth)`.

### Segment drivers

| ID | DTC price % | DTC volume % | Commercial location/unit-revenue % | Franchise location/unit-revenue % |
|---|---|---|---|---|
| O1 | 2.5, 2.5, 2.5, 2.2, 2.2, 2, 2, 2, 2, 2 | −1, 4, 5, 5, 4, 2.5, 1.5, 0.8, 0.8, 1 | 15/5, 18/6, 18/5, 15/5, 12/4, 10/4, 8/4, 6/4, 5/4, 4/4 | 10/5, 15/5, 15/5, 12/4, 10/4, 8/4, 6/4, 5/4, 4/4, 3/4 |
| O2 | 2.5, 2.5, 2.2, 2, 2, 2, 2, 2, 2, 2 | −2.439, 1, 1, 1, 0.5, −1, −1, −1, −1, 0 | 5/2, 6/2, 6/2, 5/2, 4/2, 3/2, 2/2, 2/2, 1/2, 0/2 | 4/1.5, 5/2, 5/2, 4/2, 3/2, 2/2, 2/2, 1/2, 1/2, 0/2 |
| O3 | 2 each year | −5, −3, −2.5, −2, −2, −2, −2, −1.5, −1.5, −1.5 | 10/2, 18/5, 20/5, 18/5, 15/5, 12/4, 10/4, 8/3, 6/3, 4/2 | 5/1, 12/4, 15/4, 15/4, 12/4, 10/4, 8/3, 6/3, 5/3, 4/2 |
| O4 | 2 each year | −8, −8, −7, −6, −5, −5, −4, −3.5, −3, −2 | −5/0, −6/0, −6/0, −5/0, −5/1, −4/1, −3/1, −2/1, −1/1, 0/2 | −3/0, −3/0, −3/0, −2/0, −2/0, −1/1, −1/1, 0/1, 0/1, 0/2 |
| O5 | 0, 0, then operations end | −15, −35, then operations end | −10/0, −30/0, then operations end | −10/0, −30/0, then operations end |

O1’s partner scaling is supported directionally by the existing partner model and the completed Hard Rock and ICON Park openings, but contract economics are undisclosed. O2’s store path uses the company-presented mature 2019–2022 cohort economics: Discovery stores averaged `$1.015m` revenue and `$0.290m` four-wall EBITDA on `$0.280m` investment; concourse/shop-in-shop stores averaged `$0.915m`, `$0.210m`, and `$0.054m`. These figures exclude corporate overhead and survivor bias remains. [Build-A-Bear, May 2026 investor presentation, pp. 14 and 24](https://ir.buildabear.com/static-files/62fbc2db-5335-416c-ac50-8434771bd665).

### Margins and reinvestment

| ID | Gross margin % | Net margin % | D&A/revenue % | Capex/revenue % | WC investment/revenue % | Other/revenue % |
|---|---|---|---|---|---|---|
| O1 | 55.5, 56.5, 57.5, 58, 58, 57, 56, 55, 54, 53 | 8.5, 9.2, 9.6, 9.8, 10, 9, 8, 7, 6.5, 6 | 3.1, 3, 2.9, 2.9, 2.8, 2.8, 2.7, 2.7, 2.6, 2.6 | 5, 5.1, 5, 4.4, 3.8, 3.6, 3.4, 3.2, 3.1, 3 | 1, 1.2, 1.3, 1.4, 1.5, 1.2, 1, 0.8, 0.6, 1 | 0.1 each year |
| O2 | 55, 55.7, 56.3, 56.8, 57, 56, 55, 54, 53, 52 | 8, 8.3, 8.5, 8.6, 8.5, 8, 7.2, 6.3, 5.5, 5 | 3.1, 3.1, 3, 3, 2.9, 2.9, 2.8, 2.8, 2.7, 2.7 | 4.8, 4.7, 4.5, 4.2, 4, 3.9, 3.8, 3.7, 3.6, 3.5 | 1, 0.9, 0.9, 0.8, 0.8, 0.8, 0.7, 0.7, 0.6, 0.6 | 0.1 each year |
| O3 | 54.5, 55.2, 55.8, 56, 55.8, 55, 54.2, 53.5, 52.5, 51.5 | 7, 7.1, 7.2, 7.1, 7, 6.5, 6, 5.5, 5, 4.5 | 3.1, 3, 2.9, 2.8, 2.7, 2.6, 2.5, 2.4, 2.3, 2.3 | 4, 3.8, 3.4, 3, 2.7, 2.5, 2.4, 2.3, 2.2, 2.2 | 1.5, 1.6, 1.8, 1.9, 1.8, 1.6, 1.4, 1.3, 1.2, 1.2 | 0.1 each year |
| O4 | 52, 50, 49, 48, 47.5, 47, 46.8, 46.6, 46.5, 46.5 | 4, 3.5, 3, 2.5, 2, 1.5, 1, 0.8, 0.6, 0.5 | 3.2, 3.2, 3.1, 3, 2.9, 2.8, 2.7, 2.6, 2.5, 2.5 | 2.5, 2.4, 2.3, 2.2, 2.1, 2.1, 2.2, 2.3, 2.4, 2.4 | −1.5, −1.2, −1, −0.8, −0.5, −0.3, −0.2, −0.1, 0, 0 | 0.5, 0.4, 0.3, 0.2, then 0.1 |
| O5 | 40, 25, then zero | −12, −25, then zero | 4, 5, then zero | 1, 0.5, then zero | −3, −8, then zero | 2, 3, then zero |

The tax rate is 24% on positive pretax income, consistent with guidance. No tax benefit is recognized on O5 losses. SBC remains expensed within SG&A and net income and is not added back. Commercial/franchise contribution is assumed positive at 40% in O1 and O3, 35% in O2, 20% in O4, and negative in O5; these are judgments below FY2025 commercial’s reported 53.1% segment contribution margin.

## Period 1 construction

The central O2 full fiscal-Q4 revenue estimate is `$150m`, approximately the FY2026 guidance midpoint less H1 actual revenue and an estimated `$122m` Q3. Only 82 of Q4’s 91 days occur after the valuation date. The following fiscal-year quarters and first ten days of fiscal Q4 2027 are allocated using recent quarterly seasonality.

| ID | FY26 Q4 future 82 days | FY27 Q1 | FY27 Q2 | FY27 Q3 | FY27 Q4 first 10 days | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 139.7 | 129.1 | 124.9 | 123.3 | 17.1 | **534.0** |
| O2 | 135.2 | 126.3 | 122.2 | 120.6 | 16.7 | **520.9** |
| O3 | 133.4 | 122.8 | 118.8 | 117.3 | 16.2 | **508.5** |
| O4 | 121.6 | 119.4 | 115.5 | 114.1 | 15.8 | **486.5** |
| O5 | 108.1 | 109.4 | 105.9 | 104.5 | 14.5 | **442.4** |

### Period 1 comparison

“Guidance” is FY2026 and therefore not date-matched to P1. “Run rate” is Q2 multiplied by four. No signed contract or management target supplies a separate dollar P1 value.

| ID | Line | Outcome P1 | FY2026 guidance | Latest-quarter annualized run rate | P1 management target or signed contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 534.0 | 500–525 | 461.2 | No dollar target; FY26 ≥50 net new locations |
| O1 | Net margin | 8.5% | 8.45% derived midpoint | 7.60% | None |
| O1 | Capex | 26.7 | ≈25.0 | 34.2 | None |
| O1 | D&A | 16.6 | ≈17.0 | 16.4 | None |
| O1 | Tax rate | 24.0% | ≈24.0% | 24.68% | None |
| O2 | Revenue | 520.9 | 500–525 | 461.2 | No dollar target; FY26 ≥50 net new locations |
| O2 | Net margin | 8.0% | 8.45% | 7.60% | None |
| O2 | Capex | 25.0 | ≈25.0 | 34.2 | None |
| O2 | D&A | 16.1 | ≈17.0 | 16.4 | None |
| O2 | Tax rate | 24.0% | ≈24.0% | 24.68% | None |
| O3 | Revenue | 508.5 | 500–525 | 461.2 | No dollar target; commercial approximately flat only for FY26 |
| O3 | Net margin | 7.0% | 8.45% | 7.60% | None |
| O3 | Capex | 20.3 | ≈25.0 | 34.2 | None |
| O3 | D&A | 15.8 | ≈17.0 | 16.4 | None |
| O3 | Tax rate | 24.0% | ≈24.0% | 24.68% | None |
| O4 | Revenue | 486.5 | 500–525 | 461.2 | None |
| O4 | Net margin | 4.0% | 8.45% | 7.60% | None |
| O4 | Capex | 12.2 | ≈25.0 | 34.2 | None |
| O4 | D&A | 15.6 | ≈17.0 | 16.4 | None |
| O4 | Tax rate | 24.0% | ≈24.0% | 24.68% | None |
| O5 | Revenue | 442.4 | 500–525 | 461.2 | None |
| O5 | Net margin | −12.0% | 8.45% | 7.60% | None |
| O5 | Capex | 4.4 | ≈25.0 | 34.2 | None |
| O5 | D&A | 17.7 | ≈17.0 | 16.4 | None |
| O5 | Tax rate | 0.0% | ≈24.0% | 24.68% | No loss tax benefit assumed |

O1 revenue is 4.2% above the guidance midpoint and 15.8% above the Q2 annualized rate because its mechanism requires additive DTC and external-channel growth during the next fiscal year. O2 is 13.0% above the Q2 run rate because Q2 is seasonally weaker than the holiday quarter and P1 incorporates the new-location program. O3 is 10.3% above the run rate because external growth offsets DTC contraction.

Q2 annualized capex of `$34.2m` is materially above management’s `$25m` full-year guidance, indicating project timing rather than a sustainable quarterly rate. O1 and O2 stay near guidance; O3 uses partner-funded expansion; O4 and O5 curtail company-funded investment. O4 and O5 margin differences are the defining contraction and distress mechanisms.

# Outcome schedules

Abbreviations: `Com` commercial revenue; `Fran` franchise revenue; `GP` gross profit; `SG&A` is the residual operating expense including SBC; `ΔWC` is working-capital investment; `Other` is other identified reinvestment; `OCF` is owner cash; `M` is owner-cash margin; `Other op` is net other operating assets. Interest, net borrowing, and debt are zero in every solvent schedule. Operating cash is `$15m` throughout.

## O1 — Brand platform

DTC remains additive in real terms while partner, wholesale, licensing, and franchise channels reach a material share. Early margins improve with scale, then fade after P5 and through the 2032–2033 patent-expiry period.

| P | End | DTC | Com | Fran | Rev | GM | GP | SG&A | Pretax | Tax | NI | D&A | Capex | ΔWC | Other | OCF | M | NWC | PPE | Other op | IC |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 478.7 | 50.1 | 5.2 | 534.0 | 55.5% | 296.4 | 236.7 | 59.7 | 14.3 | 45.4 | 16.6 | 26.7 | 5.3 | 0.5 | 29.4 | 5.5% | 65.8 | 89.2 | 6.0 | 176.0 |
| 2 | 2028-11-09 | 510.3 | 62.7 | 6.3 | 579.3 | 56.5% | 327.3 | 257.2 | 70.1 | 16.8 | 53.3 | 17.4 | 29.5 | 7.0 | 0.6 | 33.6 | 5.8% | 72.7 | 101.4 | 6.6 | 195.7 |
| 3 | 2029-11-09 | 549.2 | 77.7 | 7.6 | 634.5 | 57.5% | 364.8 | 284.7 | 80.1 | 19.2 | 60.9 | 18.4 | 31.7 | 8.2 | 0.6 | 38.7 | 6.1% | 81.0 | 114.7 | 7.3 | 217.9 |
| 4 | 2030-11-09 | 589.4 | 93.8 | 8.8 | 692.0 | 58.0% | 401.3 | 312.1 | 89.2 | 21.4 | 67.8 | 20.1 | 30.4 | 9.7 | 0.7 | 47.1 | 6.8% | 90.7 | 125.1 | 7.9 | 238.7 |
| 5 | 2031-11-09 | 626.4 | 109.3 | 10.1 | 745.8 | 58.0% | 432.5 | 334.4 | 98.1 | 23.6 | 74.6 | 20.9 | 28.3 | 11.2 | 0.7 | 55.2 | 7.4% | 101.8 | 132.5 | 8.7 | 258.1 |
| 6 | 2032-11-09 | 654.9 | 125.0 | 11.3 | 791.2 | 57.0% | 451.0 | 357.3 | 93.7 | 22.5 | 71.2 | 22.2 | 28.5 | 9.5 | 0.8 | 54.6 | 6.9% | 111.3 | 138.9 | 9.5 | 274.7 |
| 7 | 2033-11-09 | 678.0 | 140.4 | 12.5 | 830.9 | 56.0% | 465.3 | 377.9 | 87.5 | 21.0 | 66.5 | 22.4 | 28.3 | 8.3 | 0.8 | 51.5 | 6.2% | 119.6 | 144.7 | 10.3 | 289.6 |
| 8 | 2034-11-09 | 697.1 | 154.8 | 13.6 | 865.5 | 55.0% | 476.0 | 396.3 | 79.7 | 19.1 | 60.6 | 23.4 | 27.7 | 6.9 | 0.9 | 48.5 | 5.6% | 126.6 | 149.0 | 11.2 | 301.8 |
| 9 | 2035-11-09 | 716.8 | 169.1 | 14.7 | 900.5 | 54.0% | 486.3 | 409.3 | 77.0 | 18.5 | 58.5 | 23.4 | 27.9 | 5.4 | 0.9 | 47.7 | 5.3% | 132.0 | 153.5 | 12.1 | 312.6 |
| 10 | 2036-11-09 | 738.4 | 182.9 | 15.8 | 937.0 | 53.0% | 496.6 | 422.6 | 74.0 | 17.8 | 56.2 | 24.4 | 28.1 | 9.4 | 0.9 | 42.2 | 4.5% | 141.3 | 157.3 | 13.0 | 326.6 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − ΔWC | − Other | + Borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 45.4 | 16.6 | (26.7) | (5.3) | (0.5) | 0.0 | **29.4** |
| P5 | 74.6 | 20.9 | (28.3) | (11.2) | (0.7) | 0.0 | **55.2** |
| P10 | 56.2 | 24.4 | (28.1) | (9.4) | (0.9) | 0.0 | **42.2** |

Valuation:

| Explicit-flow PV | Terminal value at P10 | Terminal-value PV | Equity value | Per share | Net borrowing = 0 | `r−100bp` | `r+100bp` | P5 ratios held |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 275.603 | 618.613 | 254.923 | 530.527 | **43.03** | **43.03** | 49.73 | 37.92 | 57.71 |

Partition tests use `value(flag)`. E flag is `E≥20%`; D flags are additive/contraction; C is `C≤322`; M is positive cash; M3 is three-year margin below 3%; X+ is positive external contribution.

| P | E | Real DTC add/contract | C | M positive | M3 <3% | X+ | O5 |
|---|---|---|---|---|---|---|---|
| 1 | 10.4%(0) | 469.3 (0/0) | 390(0) | 5.5%(1) | n/a | 1 | 0 |
| 2 | 11.9%(0) | 490.5 (1/0) | 405(0) | 5.8%(1) | n/a | 1 | 0 |
| 3 | 13.4%(0) | 517.5 (1/0) | 420(0) | 6.1%(1) | 5.8%(0) | 1 | 0 |
| 4 | 14.8%(0) | 544.5 (1/0) | 435(0) | 6.8%(1) | 6.2%(0) | 1 | 0 |
| 5 | 16.0%(0) | 567.4 (1/0) | 450(0) | 7.4%(1) | 6.8%(0) | 1 | 0 |
| 6 | 17.2%(0) | 581.5 (1/0) | 465(0) | 6.9%(1) | 7.0%(0) | 1 | 0 |
| 7 | 18.4%(0) | 590.3 (1/0) | 480(0) | 6.2%(1) | 6.8%(0) | 1 | 0 |
| 8 | 19.5%(0) | 595.0 (1/0) | 495(0) | 5.6%(1) | 6.2%(0) | 1 | 0 |
| 9 | 20.4%(1) | 599.7 (1/0) | 510(0) | 5.3%(1) | 5.7%(0) | 1 | 0 |
| 10 | 21.2%(1) | 605.7 (1/0) | 525(0) | 4.5%(1) | 5.1%(0) | 1 | 0 |

P8–P10 averages are E 20.35%, real DTC `$600.2m`, and M 5.13%; the forecast assigns to **O1**.

## O2 — Store engine

New corporate and partner locations offset ordinary maturity, but external channels remain below 20%. Margins peak at P4–P5 and then fade without a structural moat.

| P | End | DTC | Com | Fran | Rev | GM | GP | SG&A | Pretax | Tax | NI | D&A | Capex | ΔWC | Other | OCF | M | NWC | PPE | Other op | IC |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 471.7 | 44.5 | 4.7 | 520.9 | 55.0% | 286.5 | 231.7 | 54.8 | 13.2 | 41.7 | 16.1 | 25.0 | 5.2 | 0.5 | 27.1 | 5.2% | 65.6 | 87.9 | 6.0 | 174.6 |
| 2 | 2028-11-09 | 488.4 | 48.1 | 5.1 | 541.5 | 55.7% | 301.6 | 242.5 | 59.1 | 14.2 | 44.9 | 16.8 | 25.5 | 4.9 | 0.5 | 30.9 | 5.7% | 70.5 | 96.6 | 6.6 | 188.7 |
| 3 | 2029-11-09 | 504.1 | 52.0 | 5.4 | 561.5 | 56.3% | 316.1 | 253.3 | 62.8 | 15.1 | 47.7 | 16.8 | 25.3 | 5.1 | 0.6 | 33.7 | 6.0% | 75.6 | 105.0 | 7.1 | 202.7 |
| 4 | 2030-11-09 | 519.3 | 55.7 | 5.8 | 580.8 | 56.8% | 329.9 | 264.2 | 65.7 | 15.8 | 49.9 | 17.4 | 24.4 | 4.6 | 0.6 | 37.8 | 6.5% | 80.2 | 112.0 | 7.7 | 214.9 |
| 5 | 2031-11-09 | 532.4 | 59.1 | 6.1 | 597.5 | 57.0% | 340.6 | 273.7 | 66.8 | 16.0 | 50.8 | 17.3 | 23.9 | 4.8 | 0.6 | 38.8 | 6.5% | 85.0 | 118.5 | 8.3 | 226.8 |
| 6 | 2032-11-09 | 537.6 | 62.1 | 6.3 | 605.9 | 56.0% | 339.3 | 275.5 | 63.8 | 15.3 | 48.5 | 17.6 | 23.6 | 4.8 | 0.6 | 37.0 | 6.1% | 89.8 | 124.6 | 8.9 | 238.4 |
| 7 | 2033-11-09 | 542.9 | 64.6 | 6.6 | 614.0 | 55.0% | 337.7 | 279.5 | 58.2 | 14.0 | 44.2 | 17.2 | 23.3 | 4.3 | 0.6 | 33.2 | 5.4% | 94.1 | 130.7 | 9.5 | 249.4 |
| 8 | 2034-11-09 | 548.2 | 67.2 | 6.7 | 622.1 | 54.0% | 335.9 | 284.4 | 51.6 | 12.4 | 39.2 | 17.4 | 23.0 | 4.4 | 0.6 | 28.6 | 4.6% | 98.5 | 136.3 | 10.2 | 260.0 |
| 9 | 2035-11-09 | 553.5 | 69.2 | 7.0 | 629.7 | 53.0% | 333.7 | 288.2 | 45.6 | 10.9 | 34.6 | 17.0 | 22.7 | 3.8 | 0.6 | 24.6 | 3.9% | 102.3 | 142.0 | 10.8 | 270.1 |
| 10 | 2036-11-09 | 564.6 | 70.6 | 7.1 | 642.3 | 52.0% | 334.0 | 291.7 | 42.3 | 10.1 | 32.1 | 17.3 | 22.5 | 3.9 | 0.6 | 22.5 | 3.5% | 106.1 | 147.1 | 11.4 | 279.7 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − ΔWC | − Other | + Borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 41.7 | 16.1 | (25.0) | (5.2) | (0.5) | 0.0 | **27.1** |
| P5 | 50.8 | 17.3 | (23.9) | (4.8) | (0.6) | 0.0 | **38.8** |
| P10 | 32.1 | 17.3 | (22.5) | (3.9) | (0.6) | 0.0 | **22.5** |

Valuation:

| Explicit-flow PV | Terminal value | Terminal-value PV | Equity value | Per share | Net borrowing = 0 | `r−100bp` | `r+100bp` | P5 ratios held |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 201.818 | 353.361 | 145.616 | 347.434 | **28.18** | **28.18** | 32.10 | 25.17 | 38.07 |

Partition tests:

| P | E | Real DTC add/contract | C | M positive | M3 <3% | X+ | O5 |
|---|---|---|---|---|---|---|---|
| 1 | 9.4%(0) | 462.5 (0/0) | 387(0) | 5.2%(1) | n/a | 1 | 0 |
| 2 | 9.8%(0) | 469.4 (0/0) | 395(0) | 5.7%(1) | n/a | 1 | 0 |
| 3 | 10.2%(0) | 475.0 (1/0) | 402(0) | 6.0%(1) | 5.6%(0) | 1 | 0 |
| 4 | 10.6%(0) | 479.8 (1/0) | 408(0) | 6.5%(1) | 6.1%(0) | 1 | 0 |
| 5 | 10.9%(0) | 482.2 (1/0) | 414(0) | 6.5%(1) | 6.3%(0) | 1 | 0 |
| 6 | 11.3%(0) | 477.4 (1/0) | 420(0) | 6.1%(1) | 6.4%(0) | 1 | 0 |
| 7 | 11.6%(0) | 472.6 (1/0) | 426(0) | 5.4%(1) | 6.0%(0) | 1 | 0 |
| 8 | 11.9%(0) | 467.9 (0/0) | 432(0) | 4.6%(1) | 5.4%(0) | 1 | 0 |
| 9 | 12.1%(0) | 463.2 (0/0) | 438(0) | 3.9%(1) | 4.6%(0) | 1 | 0 |
| 10 | 12.1%(0) | 463.2 (0/0) | 444(0) | 3.5%(1) | 4.0%(0) | 1 | 0 |

P8–P10 averages are E 12.02%, real DTC `$464.7m`, and M 4.0%. It is solvent, externally below 20%, and has no two contraction symptoms, so it assigns to residual **O2**.

## O3 — External pivot

DTC declines in real terms while commercial and franchise revenue become the dominant growth source. Partner funding reduces BBW capex, but BBW carries incremental receivables and inventory.

| P | End | DTC | Com | Fran | Rev | GM | GP | SG&A | Pretax | Tax | NI | D&A | Capex | ΔWC | Other | OCF | M | NWC | PPE | Other op | IC |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 457.1 | 46.6 | 4.8 | 508.5 | 54.5% | 277.1 | 230.3 | 46.8 | 11.2 | 35.6 | 15.8 | 20.3 | 7.6 | 0.5 | 22.9 | 4.5% | 68.1 | 83.6 | 6.0 | 172.7 |
| 2 | 2028-11-09 | 452.3 | 57.7 | 5.5 | 515.5 | 55.2% | 284.6 | 236.4 | 48.2 | 11.6 | 36.6 | 15.5 | 19.6 | 8.2 | 0.5 | 23.7 | 4.6% | 76.3 | 87.8 | 6.5 | 185.6 |
| 3 | 2029-11-09 | 449.8 | 72.7 | 6.6 | 529.1 | 55.8% | 295.3 | 245.1 | 50.1 | 12.0 | 38.1 | 15.3 | 18.0 | 9.5 | 0.5 | 25.4 | 4.8% | 85.8 | 90.4 | 7.1 | 198.3 |
| 4 | 2030-11-09 | 449.6 | 90.1 | 7.9 | 547.6 | 56.0% | 306.7 | 255.5 | 51.2 | 12.3 | 38.9 | 15.3 | 16.4 | 10.4 | 0.5 | 26.8 | 4.9% | 96.2 | 91.5 | 7.6 | 210.3 |
| 5 | 2031-11-09 | 449.4 | 108.8 | 9.2 | 567.5 | 55.8% | 316.6 | 264.4 | 52.3 | 12.5 | 39.7 | 15.3 | 15.3 | 10.2 | 0.6 | 28.9 | 5.1% | 106.4 | 91.5 | 8.2 | 221.1 |
| 6 | 2032-11-09 | 449.2 | 126.7 | 10.6 | 586.6 | 55.0% | 322.6 | 272.4 | 50.2 | 12.0 | 38.1 | 15.3 | 14.7 | 9.4 | 0.6 | 28.7 | 4.9% | 115.8 | 90.9 | 8.8 | 230.5 |
| 7 | 2033-11-09 | 449.1 | 145.0 | 11.7 | 605.8 | 54.2% | 328.4 | 280.5 | 47.8 | 11.5 | 36.3 | 15.1 | 14.5 | 8.5 | 0.6 | 27.9 | 4.6% | 124.3 | 90.3 | 9.4 | 239.0 |
| 8 | 2034-11-09 | 451.2 | 161.3 | 12.8 | 625.3 | 53.5% | 334.5 | 289.3 | 45.3 | 10.9 | 34.4 | 15.0 | 14.4 | 8.1 | 0.6 | 26.3 | 4.2% | 132.4 | 89.7 | 10.0 | 247.1 |
| 9 | 2035-11-09 | 453.3 | 176.1 | 13.9 | 643.3 | 52.5% | 337.7 | 295.4 | 42.3 | 10.2 | 32.2 | 14.8 | 14.2 | 7.7 | 0.6 | 24.4 | 3.8% | 140.2 | 89.0 | 10.6 | 254.8 |
| 10 | 2036-11-09 | 455.4 | 186.8 | 14.7 | 657.0 | 51.5% | 338.3 | 299.4 | 38.9 | 9.3 | 29.6 | 15.1 | 14.5 | 7.9 | 0.7 | 21.7 | 3.3% | 148.0 | 88.4 | 11.3 | 262.7 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − ΔWC | − Other | + Borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 35.6 | 15.8 | (20.3) | (7.6) | (0.5) | 0.0 | **22.9** |
| P5 | 39.7 | 15.3 | (15.3) | (10.2) | (0.6) | 0.0 | **28.9** |
| P10 | 29.6 | 15.1 | (14.5) | (7.9) | (0.7) | 0.0 | **21.7** |

Valuation:

| Explicit-flow PV | Terminal value | Terminal-value PV | Equity value | Per share | Net borrowing = 0 | `r−100bp` | `r+100bp` | P5 ratios held |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 162.401 | 325.288 | 134.048 | 296.449 | **24.04** | **24.04** | 27.59 | 21.33 | 29.99 |

Partition tests:

| P | E | Real DTC add/contract | C | M positive | M3 <3% | X+ | O5 |
|---|---|---|---|---|---|---|---|
| 1 | 10.1%(0) | 448.2 (0/0) | 380(0) | 4.5%(1) | n/a | 1 | 0 |
| 2 | 12.3%(0) | 434.7 (0/0) | 376(0) | 4.6%(1) | n/a | 1 | 0 |
| 3 | 15.0%(0) | 423.8 (0/0) | 370(0) | 4.8%(1) | 4.6%(0) | 1 | 0 |
| 4 | 17.9%(0) | 415.4 (0/0) | 365(0) | 4.9%(1) | 4.8%(0) | 1 | 0 |
| 5 | 20.8%(1) | 407.1 (0/0) | 360(0) | 5.1%(1) | 4.9%(0) | 1 | 0 |
| 6 | 23.4%(1) | 398.9 (0/0) | 355(0) | 4.9%(1) | 5.0%(0) | 1 | 0 |
| 7 | 25.9%(1) | 390.9 (0/0) | 350(0) | 4.6%(1) | 4.9%(0) | 1 | 0 |
| 8 | 27.8%(1) | 385.1 (0/0) | 345(0) | 4.2%(1) | 4.6%(0) | 1 | 0 |
| 9 | 29.5%(1) | 379.3 (0/0) | 340(0) | 3.8%(1) | 4.2%(0) | 1 | 0 |
| 10 | 30.7%(1) | 373.6 (0/1) | 335(0) | 3.3%(1) | 3.8%(0) | 1 | 0 |

P8–P10 averages are E 29.35%, real DTC `$379.3m`, and M 3.77%. External share passes 20%, but real DTC fails the additive O1 test, assigning the path to **O3**.

## O4 — Managed contraction

DTC and the corporate fleet contract while inventory and receivables release cash. Capital spending falls below D&A, but owner cash eventually approaches zero.

| P | End | DTC | Com | Fran | Rev | GM | GP | SG&A | Pretax | Tax | NI | D&A | Capex | ΔWC | Other | OCF | M | NWC | PPE | Other op | IC |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 442.7 | 39.4 | 4.4 | 486.5 | 52.0% | 253.0 | 227.4 | 25.6 | 6.1 | 19.5 | 15.6 | 12.2 | −7.3 | 2.4 | 27.7 | 5.7% | 53.1 | 75.7 | 7.9 | 151.7 |
| 2 | 2028-11-09 | 415.4 | 37.1 | 4.2 | 456.7 | 50.0% | 228.4 | 207.3 | 21.0 | 5.0 | 16.0 | 14.6 | 11.0 | −5.5 | 1.8 | 23.3 | 5.1% | 47.7 | 72.0 | 9.8 | 144.4 |
| 3 | 2029-11-09 | 394.1 | 34.9 | 4.1 | 433.0 | 49.0% | 212.2 | 195.1 | 17.1 | 4.1 | 13.0 | 13.4 | 10.0 | −4.3 | 1.3 | 19.5 | 4.5% | 43.3 | 68.5 | 11.1 | 137.9 |
| 4 | 2030-11-09 | 377.8 | 33.1 | 4.0 | 415.0 | 48.0% | 199.2 | 185.5 | 13.6 | 3.3 | 10.4 | 12.4 | 9.1 | −3.3 | 0.8 | 16.2 | 3.9% | 40.0 | 65.2 | 11.9 | 132.1 |
| 5 | 2031-11-09 | 366.1 | 31.8 | 3.9 | 401.8 | 47.5% | 190.9 | 180.3 | 10.6 | 2.5 | 8.0 | 11.7 | 8.4 | −2.0 | 0.4 | 12.9 | 3.2% | 38.0 | 62.0 | 12.3 | 127.3 |
| 6 | 2032-11-09 | 354.8 | 30.8 | 3.9 | 389.5 | 47.0% | 183.1 | 175.4 | 7.7 | 1.8 | 5.8 | 10.9 | 8.2 | −1.2 | 0.4 | 9.3 | 2.4% | 36.8 | 59.3 | 12.7 | 123.8 |
| 7 | 2033-11-09 | 347.4 | 30.2 | 3.9 | 381.5 | 46.8% | 178.5 | 173.5 | 5.0 | 1.2 | 3.8 | 10.3 | 8.4 | −0.8 | 0.4 | 6.1 | 1.6% | 36.1 | 57.4 | 13.1 | 121.5 |
| 8 | 2034-11-09 | 341.9 | 29.9 | 4.0 | 375.8 | 46.6% | 175.1 | 171.2 | 4.0 | 0.9 | 3.0 | 9.8 | 8.6 | −0.4 | 0.4 | 4.1 | 1.1% | 35.7 | 56.2 | 13.4 | 120.4 |
| 9 | 2035-11-09 | 338.3 | 29.9 | 4.0 | 372.2 | 46.5% | 173.1 | 170.1 | 2.9 | 0.7 | 2.2 | 9.3 | 8.9 | 0.0 | 0.4 | 2.2 | 0.6% | 35.7 | 55.9 | 13.8 | 120.4 |
| 10 | 2036-11-09 | 338.2 | 30.5 | 4.1 | 372.7 | 46.5% | 173.3 | 170.9 | 2.5 | 0.6 | 1.9 | 9.3 | 8.9 | 0.0 | 0.4 | 1.9 | 0.5% | 35.7 | 55.5 | 14.2 | 120.4 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − ΔWC | − Other | + Borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 19.5 | 15.6 | (12.2) | **+7.3 release** | (2.4) | 0.0 | **27.7** |
| P5 | 8.0 | 11.7 | (8.4) | **+2.0 release** | (0.4) | 0.0 | **12.9** |
| P10 | 1.9 | 9.3 | (8.9) | 0.0 | (0.4) | 0.0 | **1.9** |

Valuation:

| Explicit-flow PV | Terminal value | Terminal-value PV | Equity value | Per share | Net borrowing = 0 | `r−100bp` | `r+100bp` | P5 ratios held |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 92.007 | 20.506 | 8.450 | 100.457 | **8.15** | **8.15** | 8.55 | 7.81 | 14.47 |

Partition tests:

| P | E | Real DTC add/contract | C | M positive | M3 <3% | X+ | O5 |
|---|---|---|---|---|---|---|---|
| 1 | 9.0%(0) | 434.0 (0/0) | 360(0) | 5.7%(1) | n/a | 1 | 0 |
| 2 | 9.0%(0) | 399.3 (0/0) | 345(0) | 5.1%(1) | n/a | 1 | 0 |
| 3 | 9.0%(0) | 371.3 (0/1) | 330(0) | 4.5%(1) | 5.1%(0) | 1 | 0 |
| 4 | 8.9%(0) | 349.1 (0/1) | 315(1) | 3.9%(1) | 4.5%(0) | 1 | 0 |
| 5 | 8.9%(0) | 331.6 (0/1) | 300(1) | 3.2%(1) | 3.9%(0) | 1 | 0 |
| 6 | 8.9%(0) | 315.0 (0/1) | 290(1) | 2.4%(1) | 3.2%(0) | 1 | 0 |
| 7 | 8.9%(0) | 302.4 (0/1) | 280(1) | 1.6%(1) | 2.4%(1) | 1 | 0 |
| 8 | 9.0%(0) | 291.8 (0/1) | 270(1) | 1.1%(1) | 1.7%(1) | 1 | 0 |
| 9 | 9.1%(0) | 283.1 (0/1) | 260(1) | 0.6%(1) | 1.1%(1) | 1 | 0 |
| 10 | 9.3%(0) | 277.4 (0/1) | 250(1) | 0.5%(1) | 0.7%(1) | 1 | 0 |

P8–P10 averages are E 9.13%, real DTC `$284.1m`, and M 0.73%. It passes all three contraction symptoms and assigns to **O4**.

## O5 — Solvency break

The representative failure path assumes severe demand loss in P1, further collapse in P2, and a restructuring/liquidation trigger at the end of P2. Common recovery is zero as a judgment because the schedule does not establish realizable asset values after lease, vendor, employee, tax, and restructuring claims. Book operating capital is not treated as recoverable value.

| P | End | DTC | Com | Fran | Revenue | GP | SG&A | Pretax | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 401.0 | 37.4 | 4.0 | 442.4 | 177.0 | 230.0 | −53.1 | 0.0 | −53.1 | 17.7 | 4.4 | −13.3 | 8.8 | **−35.4** |
| 2 | 2028-11-09 | 260.6 | 26.2 | 2.8 | 289.6 | 72.4 | 144.8 | −72.4 | 0.0 | −72.4 | 14.5 | 1.4 | −23.2 | 8.7 | **−44.9** |
| 3–10 | 2029-11-09 to 2036-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | **0** |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − ΔWC | − Other | + Borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | −53.1 | 17.7 | (4.4) | **+13.3 release** | (8.8) | 0.0 | **−35.4** |
| P2 | −72.4 | 14.5 | (1.4) | **+23.2 release** | (8.7) | 0.0 | **−44.9** |

The unfloored PV is `−$69.987m`, or **−$5.68 per share**. Zero terminal value and zero common recovery leave the reported value at the common-equity floor of **$0**. The owners are assumed to fund the pre-event shortfall without additional shares; those contributions are negative valued flows.

Partition tests:

| P | E | Real DTC add/contract | C | M positive | M3 <3% | X+ | O5 |
|---|---|---|---|---|---|---|---|
| 1 | 9.4%(0) | 393.1 (0/0) | 350(0) | −8.0%(0) | n/a | 0 | 0 |
| 2 | 10.0%(0) | 250.5 (0/1) | 280(1) | −15.5%(0) | n/a | 0 | **1** |
| 3–10 | 0%(0) | 0 (0/1) | 0(1) | 0%(0) | <3%(1) | 0 | **1** |

The continuous O5 test has priority and assigns the path to **O5** at P2.

# Terminal economics and fade

Terminal growth is **2.0%**, a judgment anchored to the Federal Reserve’s longer-run 2% inflation objective. [Federal Reserve, “Statement on Longer-Run Goals and Monetary Policy Strategy,” reaffirmed January 28, 2026](https://www.federalreserve.gov/newsevents/pressreleases/monetary20260128b.htm).

Research established no structural moat. BBW’s only classified moat was time-boxed issued patent protection expiring in 2032–2033, with undisclosed earnings relevance. Accordingly:

- Revenue growth reaches 3.0%, 2.0%, 2.0%, and approximately 0% in P10 for O1–O4, all within two points of `g`.
- Gross and net margins fade after P5.
- The patent-expiry years coincide with P6–P7.
- Terminal new investment earns no more than `r`.
- O5 receives no terminal value.

For each solvent path, terminal reinvestment is set by:

`reinvestment rate = g / r = 0.0200 / 0.0927 = 21.574973%`

`terminal owner cash = terminal net income × (1 − 21.574973%)`

| ID | Terminal revenue | Net margin | Net income | D&A | Capex | ΔWC | Other | Net reinvestment | OCF margin | Flow RONIC | Balance-sheet incremental return |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 955.8 | 6.0% | 57.3 | 24.8 | 33.4 | 2.8 | 1.0 | 12.4 | 4.71% | **9.27%** | **9.09%** |
| O2 | 655.1 | 5.0% | 32.8 | 17.7 | 22.0 | 2.1 | 0.7 | 7.1 | 3.92% | **9.27%** | **9.09%** |
| O3 | 670.1 | 4.5% | 30.2 | 15.4 | 18.3 | 3.0 | 0.7 | 6.5 | 3.53% | **9.27%** | **9.09%** |
| O4 | 380.2 | 0.5% | 1.9 | 9.5 | 8.8 | 0.7 | 0.4 | 0.4 | 0.39% | **9.27%** | **9.09%** |

The balance-sheet incremental return is `(NI₁₁−NI₁₀)/(IC₁₁−IC₁₀)`. It is slightly below `r` because reinvestment occurs at period end while earnings grow over the period; algebraically it is approximately `r/(1+g)`. No central path assumes new-capital returns above the hurdle.

For context, BBW’s May 2026 presentation reports FY2025 non-GAAP total ROIC of 21% for DTC, 106% for commercial, and 49% for franchising. Those measures include legacy assets and company allocations and are not evidence that incremental returns can persist. The central terminal assumptions are materially lower.

The “P5 ratios held” sensitivity keeps each outcome’s P5 net margin, D&A, capex, working-capital, and other-reinvestment ratios through P10 and perpetuity while retaining central revenue. It raises values to `$57.71`, `$38.07`, `$29.99`, and `$14.47` for O1–O4. It is not the central result because no structural moat supports permanent P5 economics.

## Limitations

- No filed financial statements are available between August 1 and the November 9 valuation date. The model does not treat unreported Q3 cash as a future receipt.
- BBW does not disclose traffic, transactions, price/mix, accessory attachment, partner contract duration, replenishment commitments, current store-cohort returns, or commercial customer concentration. Segment-driver paths are therefore judgments.
- The remaining Q2 inventory-related tariff refund benefit is unquantified, preventing a perfectly clean latest-quarter run rate.
- Working-capital history is volatile and affected by seasonality, inventory timing, gift cards, deferred revenue, and payables. Its outcome vectors have wider uncertainty than D&A.
- O5 common recovery cannot be established from book assets. Zero is a representative-path judgment, not a sourced liquidation appraisal.
- Acquisition spending and dividends are not separate forecast items. Owner cash is the amount available to, or required from, owners after operating reinvestment.
- Rounding in displayed tables may make individual rows differ by `$0.1m`; valuation uses unrounded decimal calculations.

# Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand platform | **15%** | **$43.03** |
| O2 | Store engine | **41%** | **$28.18** |
| O3 | External pivot | **18%** | **$24.04** |
| O4 | Managed contraction | **23%** | **$8.15** |
| O5 | Solvency break | **3%** | **$0.00** |
|  | **Scenario-weighted value** | **100%** | **$24.21** |

**Change log:** none. The model establishes the first per-share values for the unchanged weigh-stage outcomes; it does not revise an earlier outcome value, probability, definition, or partition rule.