Constants — `r = 0.0929 = 0.0488` Treasury 10-year par yield (2026-11-09) `+ 0.0441` Damodaran implied U.S. ERP, TTM adjusted payout (2026-11-01); valuation date 2026-11-09; diluted shares 92.770635 million; excess assets $28.664 million; `L = $133.086m / $1,633.750m = 8.146044%`; schedules are USD millions except per-share amounts, shares and percentages.

# Sprouts Farmers Market, Inc. — Model Stage

Sourced facts are marked **S**, derived figures **D**, and forecast judgments **J**. All calculations were performed with decimal arithmetic in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/SFM/SFM-20261109T234031Z-47a7/workings/03-model-dcf.ps1). The script verifies `2 + 3 = 5` before running.

No new primary evidence contradicted the four weigh-stage outcomes or their probabilities. They remain unchanged.

## Rate, opening balance and timing

The newest Treasury observation available on the valuation date was the **4.88% nominal ten-year par yield (S)**. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” row 11/09/2026, column 10 Yr, retrieved 2026-11-09 18:06 CST](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)

Damodaran’s newest monthly **TTM adjusted-payout implied U.S. ERP was 4.41% on November 1, 2026 (S)**. [Aswath Damodaran, “Implied Equity Risk Premiums—United States,” November 2026 observation, retrieved 2026-11-09 18:06 CST](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

With no intermediate rounding:

\[
r=0.0488+0.0441=\mathbf{0.0929}
\]

Discount factors are built by repeated decimal multiplication; for example, the P5 factor is `1.0929^5 = 1.55920109033528225649`.

### Opening operating balance

Operating leases remain operating liabilities because rent remains in EBIT. Including their $2.102 billion liability in debt would count the lease burden twice. Finance leases and the headquarters financing obligation are treated as debt. [SEC, SFM Q3 2026 Form 10-Q, balance sheet and Note 4, pp. 4 and 10–13, retrieved 2026-11-09 17:47 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

| Opening calculation | Amount | Classification |
|---|---:|---|
| September 27, 2026 common equity | $1,529.328 | S |
| Finance obligations | $133.086 | D: $3.509 current + $129.577 long-term |
| Less separately valued excess cash | $(28.664) | D |
| Latest invested capital | **$1,633.750** | D |
| Debt share, `L` | **8.146044%** | D |
| Operating cash retained in the business | $200.000 | J, inherited from research |
| Operating NWC | $(55.884) | D: receivables + inventory + prepaids − AP − accrued liabilities − salaries |
| Residual net long-term operating assets | $1,489.634 | D |

The latest balance sheet precedes the valuation date by 43 days. Those days are not future receipts. The model rolls operating assets forward using latest-quarter annualized D&A and cash capex:

| September 28–November 9 stub | Calculation | Amount |
|---|---|---:|
| D&A | $190.880 × 43 / 365 | $22.487 |
| Cash capex | $377.212 × 43 / 365 | $44.439 |
| Normalized WC investment | J | $0.000 |
| Net investment | Capex − D&A | $21.951 |
| Debt increase | `L × net investment` | $1.788 |
| Valuation-date invested capital | $1,633.750 + $21.951 | **$1,655.701** |
| Valuation-date debt | $133.086 + $1.788 | **$134.874** |

Prevaluation owner cash is excluded from the DCF. The research-stage $28.664 million excess-asset amount is held fixed rather than adding estimated stub cash a second time. The October 26 cover-page share count already captures known share-count changes before valuation.

## Forecast construction and assumption register

SFM has one reportable segment. Revenue is therefore forecast for the consolidated retail segment from transactions, ticket and store growth.

For P2–P10:

\[
\text{Comp}_t=(1+\text{transaction growth}_t)(1+\text{ticket growth}_t)-1
\]

\[
\text{Revenue}_t=\text{Revenue}_{t-1}(1+\text{Comp}_t)
(1+0.65\times\text{net unit growth}_t)
\]

The 65% store-growth contribution is a judgment reflecting openings spread through the year and first-year store maturation. Management targets approximately $13 million of first-year sales, EBITDA break-even in year one and 20%–25% cumulative sales growth over the following four years, but actual cohort economics are not disclosed. [SFM July 2026 Investor Presentation, slide 22, retrieved 2026-11-09 17:53 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm)

| ID | Assumption | Value and application | Evidence and uncertainty |
|---|---|---|---|
| A1 | Equity hurdle | 9.29%, all outcomes and periods | Treasury and Damodaran observations above |
| A2 | Shares | 92.770635m, constant; no buyback accretion | Q3 cover shares plus reported weighted dilution; exact point-in-time treasury-stock dilution is unavailable |
| A3 | Excess assets | $28.664m added once | $228.664m unrestricted cash less $200m operating minimum; restricted cash excluded |
| A4 | Financing share | `L = 8.146044%` of net investment, all outcomes | Latest debt divided by invested capital. No outcome has primary evidence supporting a different lender-provided share |
| A5 | Interest | 5.25% on opening debt in P1–P3; 5.50% in P4–P10 | Judgment informed by finance-obligation interest and the July 25, 2030 revolver maturity. Interest is charged on opening debt |
| A6 | Tax | 25.5% of positive pretax income; no tax benefit on losses | FY2026 guidance approximately 25%; Q3 approximately 25.1% |
| A7 | Unit contribution | 65% of net unit growth enters current-period revenue | J; opening timing and store ramp are not disclosed |
| A8 | WC investment | O1 0.5%, O2 1%, O3/O4 2% of change in revenue | J. Filed annual WC investment ranged from a 1.45%-of-sales release to a 0.45% use, so point estimates are highly timing-sensitive |
| A9 | Other reinvestment | Zero | No recurring non-capex reinvestment separately identifiable in the filings; pre-opening expense remains in operating expense |
| A10 | SBC | O1/O2 0.35%, O3 0.30%, O4 0.20% of revenue | Historical SBC was 0.26%–0.37%. It is already in SG&A and is never added back |
| A11 | Terminal growth | O1/O2 2.5%; O3 1.0%; none for O4 | J, below long-run nominal economic growth; CBO projects approximately 2% PCE inflation and roughly 1.8% average real growth over much of 2027–2036. [CBO, “The Budget and Economic Outlook: 2026 to 2036,” economic projections, retrieved 2026-11-09 18:10 CST](https://www.cbo.gov/publication/62105/) |
| A12 | O4 recovery | Zero common recovery after P4 default | J. Negative pre-event owner cash, failed coverage, operating-lease claims and restructuring costs can exhaust common value despite positive pre-distress book equity |
| A13 | Terminal value | `OCF11 / (r − g)`, discounted from P10 | O4 has no terminal value |
| A14 | Equity floor | Maximum of unfloored equity value and zero | Applies after adding excess assets |
| A15 | Owner shortfalls | Negative owner cash is an equity contribution discounted at `r`, with no share-count change | Required financing convention |
| A16 | Acquisitions/dividends | No separate forecast line | Required convention; ordinary reinvestment and operating effects remain in the schedules |

Exact operating-ratio inputs are:

| Outcome | Ticket growth P1–P10 | Gross-margin path | EBIT-margin path | D&A/revenue | Capex/revenue |
|---|---|---|---|---|---|
| O1 | 1.5, 1.5, 1.5, 1.2, 1.0, 1.0, 1.0, 0.8, 0.7, 0.5% | 37.8, 38.0, 38.3, 38.5, 38.7, then 38.8% | 6.2, 6.5, 6.9, 7.2, 7.5, 7.7, 7.9, 8.2, 8.1, 8.0% | 2.05, 2.00, 1.95, 1.90, 1.85, 1.82, then 1.80% | 3.80, 3.60, 3.40, 3.20, 2.90, 2.90, 2.85, 2.80, 2.75, 2.70% |
| O2 | 1.5, 1.2, 1.0, 1.0, 1.0, 0.8, 0.8, 0.7, 0.6, 0.5% | 37.2, 37.4, 37.6, 37.7, then 37.8% | 5.8, 6.0, 6.2, 6.3, 6.4, 6.4, 6.4, 6.3, 6.2, 6.2% | 2.05, 2.00, 1.95, 1.90, 1.85, 1.83, 1.82, 1.81, 1.80, 1.80% | 3.70, 3.60, 3.50, 3.30, 3.00, 2.95, then 2.90% |
| O3 | 2.0, 1.5, 1.0, then 0.5% | 36.5, 35.8, 35.5, 35.5, 35.6, 35.8, then 36.0% | 4.5, 3.5, 2.5, 1.5, 2.0, 2.5, 3.0, 3.2, 3.4, 3.3% | 2.05, 2.10, 2.10, 2.10, 2.05, 2.05, then 2.00% | 3.20, 2.80, 2.40, 2.20, 2.10, 2.10, 2.20, 2.30, 2.40, 2.45% |
| O4 | 2.0, 1.0, 0, 0%; none after default | 35, 33, 30, 25%; none after default | 2.5, 0, (5), (12)%; none after default | 2.10, 2.10, 2.10, 2.00% | 3.00, 2.00, 1.20, 0.50% |

The historical anchors are five-year gross margins of 36.22%–38.79%, EBIT margins of 5.12%–7.79%, D&A of 1.79%–2.06% of sales and capex of 1.68%–3.30%. [SEC, SFM 2022, 2023 and 2025 Forms 10-K, income statements, cash-flow statements and MD&A, retrieved 2026-11-09 17:44–17:51 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm)

Q3 2026 revenue annualized to $9,218.880 million, EBIT margin was 6.629%, D&A annualized to $190.880 million and cash capex to $377.212 million. Q3 transactions fell 3.3% while ticket rose 2.5%. [SEC, SFM Q3 2026 Form 10-Q, statements and MD&A, pp. 4–7 and 27–32, retrieved 2026-11-09 17:47 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

The TTM $2.648 million closure-cost line receives no mechanical add-back. Ordinary closure costs remain in operating expense; O3/O4 incorporate materially greater closure and exit effects through their lower margins.

## Period 1 construction

Fiscal 2026 guidance implies 52-week revenue of:

\[
8{,}806.159\times1.043=9{,}184.824
\]

The implied 13-week Q4 revenue is $2,225.121 million, plus $190 million from the 53rd week, for $2,415.121 million. P1 contains 55 of those 98 quarter-days plus 310 days of the next annual run rate:

| Outcome | Guided Q4 portion after valuation | Next annual run rate | 310-day component | P1 revenue |
|---|---:|---:|---:|---:|
| O1 | $1,355.425 | $9,873.686 | $8,385.870 | **$9,741.295** |
| O2 | 1,355.425 | 9,644.065 | 8,190.850 | **9,546.275** |
| O3 | 1,355.425 | 9,276.672 | 7,878.817 | **9,234.242** |
| O4 | 1,355.425 | 9,001.127 | 7,644.793 | **9,000.218** |

Company guidance was 4.3% 52-week sales growth, $605 million EBIT, approximately 25% tax, 42 net openings and $310 million capex net of landlord reimbursements; the extra week was expected to contribute $190 million sales and $20 million EBIT. [Sprouts Farmers Market, “Reports Third Quarter 2026 Results,” Outlook table, October 28, 2026, retrieved 2026-11-09 17:52 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000059/sfm-ex992.htm)

### O1 P1 comparison

| Line | O1 P1 | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $9,741.295 | FY2026 52-week $9,184.824; extra week $190 | $9,218.880 | Approximately 10% long-run unit-growth strategy; no signed dollar revenue |
| EBIT margin | 6.20% | FY2026 6.587%; full 14-week Q4 implied 3.426% | 6.629% | 5% described as a hoped-for floor, not guidance |
| Cash capex | $370.169 | $310 net landlord reimbursements, different basis | $377.212 | No P1 cash-capex target |
| D&A | $199.697 | None | $190.880 | None |
| Tax | 25.5% | Approximately 25% | Approximately 25.1% | None |

### O2 P1 comparison

| Line | O2 P1 | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $9,546.275 | FY2026 52-week $9,184.824; extra week $190 | $9,218.880 | Approximately 10% long-run unit-growth strategy; no signed dollar revenue |
| EBIT margin | 5.80% | FY2026 6.587%; Q4 implied 3.426% | 6.629% | 5% hoped-for floor, not guidance |
| Cash capex | $353.212 | $310 net landlord reimbursements, different basis | $377.212 | None |
| D&A | $195.699 | None | $190.880 | None |
| Tax | 25.5% | Approximately 25% | Approximately 25.1% | None |

### O3 P1 comparison

| Line | O3 P1 | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $9,234.242 | FY2026 52-week $9,184.824; extra week $190 | $9,218.880 | Unit-growth target fails later in this outcome |
| EBIT margin | 4.50% | FY2026 6.587%; Q4 implied 3.426% | 6.629% | Below hoped-for 5% floor |
| Cash capex | $295.496 | $310 net landlord reimbursements, different basis | $377.212 | Opening commitments are curtailed |
| D&A | $189.302 | None | $190.880 | None |
| Tax | 25.5% | Approximately 25% | Approximately 25.1% | None |

### O4 P1 comparison

| Line | O4 P1 | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $9,000.218 | FY2026 52-week $9,184.824; extra week $190 | $9,218.880 | Growth strategy fails |
| EBIT margin | 2.50% | FY2026 6.587%; Q4 implied 3.426% | 6.629% | Below hoped-for 5% floor |
| Cash capex | $270.007 | $310 net landlord reimbursements, different basis | $377.212 | Growth capex is stopped progressively |
| D&A | $189.005 | None | $190.880 | None |
| Tax | 25.5% on positive pretax income | Approximately 25% | Approximately 25.1% | No tax benefit modeled after losses begin |

O1 and O2 revenue exceed the fiscal-2026 guidance figure by more than 2% because P1 contains roughly ten months beyond the guided fiscal year and continued net openings. They remain within 10% of the latest-quarter annualized run rate.

O2, O3 and O4 EBIT margins are more than 10% below the Q3 run rate because the mechanisms explicitly require, respectively, broader affordability investment, operating deleverage/retrenchment and severe operating failure. O3/O4 cash capex is more than 10% below the latest-quarter run rate because openings are curtailed. O1/O2 cash capex exceeds the $310 million guidance figure because the latter is net of landlord reimbursements and covers a different fiscal period.

## Partition-rule tests

Tests use the weigh-stage precedence:

1. O4 upon bankruptcy, receivership, coercive restructuring, distress sale or inability to meet obligations.
2. Otherwise O3 upon 51 cumulative underperformance closures/impairments, or a rolling three-period window with at least two negative-transaction endpoints, two pre-financing owner-cash margins below 2%, and two endpoints with unit growth at or below 2% or a formal closure program.
3. Otherwise O1 only if engagement and broader self-distribution benefits are attributable by P5, at least four P5–P10 transaction endpoints are positive, P1–P10 store CAGR is at least 7%, and owner-cash margin is at least 4.5% at P5 and P10.
4. O2 is the residual.

`Engage` and `Supply` are forecast binary disclosure tests. “Assignment” is provisional until the outcome’s complete test can be observed.

# O1 — Engagement Flywheel

Transactions become positive, identifiable engagement economics become observable in P3 and broader distribution savings in P2, while net unit growth fades from 9.5% to 3.5%. P5 owner-cash margin is 4.529%, P10 is 5.058%, and ten-year store CAGR is 7.333%; the schedule therefore passes O1 at P10.

### Income statement

| P | End | Revenue | Gross profit | SG&A ex D&A | D&A | EBIT | Interest | Tax | NI common | SBC memo |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 9,741.295 | 3,682.209 | 2,878.553 | 199.697 | 603.960 | 7.081 | 152.204 | 444.675 | 34.095 |
| 2 | 2028-11-09 | 10,623.938 | 4,037.096 | 3,134.062 | 212.479 | 690.556 | 7.822 | 174.097 | 508.637 | 37.184 |
| 3 | 2029-11-09 | 11,619.574 | 4,450.297 | 3,421.964 | 226.582 | 801.751 | 8.568 | 202.262 | 590.921 | 40.669 |
| 4 | 2030-11-09 | 12,681.685 | 4,882.449 | 3,728.415 | 240.952 | 913.081 | 9.753 | 230.349 | 672.980 | 44.386 |
| 5 | 2031-11-09 | 13,811.408 | 5,345.015 | 4,053.648 | 255.511 | 1,035.856 | 10.515 | 261.462 | 763.879 | 48.340 |
| 6 | 2032-11-09 | 14,995.300 | 5,818.176 | 4,390.624 | 272.914 | 1,154.638 | 11.190 | 291.579 | 851.869 | 52.484 |
| 7 | 2033-11-09 | 16,198.552 | 6,285.038 | 4,713.779 | 291.574 | 1,279.686 | 11.942 | 323.275 | 944.469 | 56.695 |
| 8 | 2034-11-09 | 17,304.237 | 6,714.044 | 4,983.620 | 311.476 | 1,418.947 | 12.731 | 358.585 | 1,047.631 | 60.565 |
| 9 | 2035-11-09 | 18,315.542 | 7,106.430 | 5,293.192 | 329.680 | 1,483.559 | 13.531 | 374.857 | 1,095.170 | 64.104 |
| 10 | 2036-11-09 | 19,108.270 | 7,414.009 | 5,541.398 | 343.949 | 1,528.662 | 14.334 | 386.154 | 1,128.174 | 66.879 |

### Owner-cash bridge

| P | NI | +D&A | −Capex | −WC | −Other | +Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 444.675 | 199.697 | 370.169 | 2.782 | 0 | 14.113 | 285.534 | 2.931% |
| 2 | 508.637 | 212.479 | 382.462 | 4.413 | 0 | 14.206 | 348.447 | 3.280% |
| 3 | 590.921 | 226.582 | 395.066 | 4.978 | 0 | 14.130 | 431.590 | 3.714% |
| 4 | 672.980 | 240.952 | 405.814 | 5.311 | 0 | 13.862 | 516.670 | 4.074% |
| 5 | 763.879 | 255.511 | 400.531 | 5.649 | 0 | 12.274 | 625.484 | 4.529% |
| 6 | 851.869 | 272.914 | 434.864 | 5.919 | 0 | 13.675 | 697.675 | 4.653% |
| 7 | 944.469 | 291.574 | 461.659 | 6.016 | 0 | 14.345 | 782.713 | 4.832% |
| 8 | 1,047.631 | 311.476 | 484.519 | 5.528 | 0 | 14.546 | 883.607 | 5.106% |
| 9 | 1,095.170 | 329.680 | 503.677 | 5.057 | 0 | 14.586 | 930.702 | 5.081% |
| 10 | 1,128.174 | 343.949 | 515.923 | 3.964 | 0 | 14.332 | 966.568 | 5.058% |

### Operating balance sheet

| P | Operating cash | NWC | Net long operating assets | Invested capital | Debt | Equity-funded balance |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 200.000 | (53.102) | 1,682.058 | 1,828.956 | 148.988 | 1,679.969 |
| 2 | 200.000 | (48.688) | 1,852.041 | 2,003.353 | 163.194 | 1,840.159 |
| 3 | 200.000 | (43.710) | 2,020.525 | 2,176.815 | 177.324 | 1,999.490 |
| 4 | 200.000 | (38.400) | 2,185.387 | 2,346.987 | 191.187 | 2,155.801 |
| 5 | 200.000 | (32.751) | 2,330.407 | 2,497.656 | 203.460 | 2,294.195 |
| 6 | 200.000 | (26.832) | 2,492.356 | 2,665.524 | 217.135 | 2,448.389 |
| 7 | 200.000 | (20.815) | 2,662.441 | 2,841.625 | 231.480 | 2,610.145 |
| 8 | 200.000 | (15.287) | 2,835.483 | 3,020.196 | 246.027 | 2,774.170 |
| 9 | 200.000 | (10.230) | 3,009.481 | 3,199.250 | 260.612 | 2,938.638 |
| 10 | 200.000 | (6.267) | 3,181.455 | 3,375.188 | 274.944 | 3,100.244 |

### Partition tests

| P | Txn | Pre-fin OCF | Unit growth | Stores | Store CAGR | Closures | Engage | Supply | Positive P5+ count | O4 | O3 | O1 | Assignment |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0.500% | 2.786% | 9.500% | 559.087 | 9.500% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | O2 |
| 2 | 1.200% | 3.146% | 9.500% | 612.200 | 9.500% | 0 | 0 | 1 | 0 | 0 | 0 | 0 | O2 |
| 3 | 1.800% | 3.593% | 9.000% | 667.298 | 9.333% | 0 | 1 | 1 | 0 | 0 | 0 | 0 | O2 |
| 4 | 2.200% | 3.965% | 8.500% | 724.018 | 9.124% | 0 | 1 | 1 | 0 | 0 | 0 | 0 | O2 |
| 5 | 2.500% | 4.440% | 8.000% | 781.940 | 8.898% | 0 | 1 | 1 | 1 | 0 | 0 | 0 | O2 |
| 6 | 2.500% | 4.561% | 7.500% | 840.585 | 8.664% | 0 | 1 | 1 | 2 | 0 | 0 | 0 | O2 |
| 7 | 2.300% | 4.743% | 7.000% | 899.426 | 8.425% | 0 | 1 | 1 | 3 | 0 | 0 | 0 | O2 |
| 8 | 2.000% | 5.022% | 6.000% | 953.392 | 8.119% | 0 | 1 | 1 | 4 | 0 | 0 | 0 | O2 |
| 9 | 1.800% | 5.002% | 5.000% | 1,001.062 | 7.768% | 0 | 1 | 1 | 5 | 0 | 0 | 0 | O2 |
| 10 | 1.500% | 4.983% | 3.500% | 1,036.099 | 7.333% | 0 | 1 | 1 | 6 | 0 | 0 | 1 | **O1** |

The P1–P9 provisional O2 labels reflect that the complete O1 test cannot be resolved before P10; they do not contradict the representative O1 path.

### Terminal and value

P10 revenue growth is 4.328%, within 1.828 points of the 2.5% terminal rate. EBIT peaks at 8.2% and fades to 8.0%; capex falls to 2.7% of revenue.

| Terminal line | Value |
|---|---:|
| P11 revenue | $19,585.976 |
| EBIT margin | 8.000% |
| D&A | $352.548 |
| Capex | $528.821 |
| WC investment | $2.389 |
| Net investment | $178.662 |
| Net borrowing | $14.554 |
| Owner cash | $991.950 |
| Terminal value | $14,608.983 |
| Reinvestment rate | 15.688% |
| `g / reinvestment rate` | **15.936%** |
| Incremental NOPAT / incremental invested capital | **15.936%** |
| Total terminal NOPAT / invested capital | 32.847% |

The 15.936% incremental return exceeds `r`. It rests on the research-stage **structural installed fresh-food distribution cost advantage** plus the outcome-dependent brand/engagement mechanism. The total return excludes operating leases and is therefore comparable to the approximately 33.7% return derived from company NOPAT and invested capital excluding leases, not to the company’s lower lease-inclusive reported ROIC.

| O1 valuation | Amount |
|---|---:|
| PV of P1–P10 owner cash | $3,726.725 |
| PV of terminal value | 6,009.187 |
| Excess assets | 28.664 |
| Equity value | **$9,764.575** |
| Per share | **$105.255** |
| Per share, net borrowing set to zero | **$103.871** |
| Per share at `r = 8.29%` | $125.999 |
| Per share at `r = 10.29%` | $89.943 |
| Per share with P6 ratios held in terminal | $100.282 |

# O2 — Price Repair

Pricing restores modestly positive transactions without attributable engagement economics. Store growth supplies most revenue growth, fading from 8.0% to 3.5%. P5 and P10 owner-cash margins are 3.596% and 3.512%. The outcome remains the residual because engagement fails and ten-year store CAGR is only 5.740%.

### Income statement

| P | End | Revenue | Gross profit | SG&A ex D&A | D&A | EBIT | Interest | Tax | NI common | SBC memo |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 9,546.275 | 3,551.214 | 2,801.832 | 195.699 | 553.684 | 7.081 | 139.384 | 407.219 | 33.412 |
| 2 | 2028-11-09 | 10,131.795 | 3,789.292 | 2,978.748 | 202.636 | 607.908 | 7.770 | 153.035 | 447.103 | 35.461 |
| 3 | 2029-11-09 | 10,752.214 | 4,042.832 | 3,166.527 | 209.668 | 666.637 | 8.488 | 167.828 | 490.321 | 37.633 |
| 4 | 2030-11-09 | 11,409.108 | 4,301.234 | 3,365.687 | 216.773 | 718.774 | 9.667 | 180.822 | 528.285 | 39.932 |
| 5 | 2031-11-09 | 12,092.330 | 4,570.901 | 3,573.284 | 223.708 | 773.909 | 10.412 | 194.692 | 568.805 | 42.323 |
| 6 | 2032-11-09 | 12,751.076 | 4,819.907 | 3,770.493 | 233.345 | 816.069 | 11.066 | 205.276 | 599.727 | 44.629 |
| 7 | 2033-11-09 | 13,376.976 | 5,056.497 | 3,956.910 | 243.461 | 856.126 | 11.735 | 215.320 | 629.072 | 46.819 |
| 8 | 2034-11-09 | 13,947.819 | 5,272.275 | 4,141.107 | 252.456 | 878.713 | 12.410 | 220.907 | 645.395 | 48.817 |
| 9 | 2035-11-09 | 14,468.306 | 5,469.020 | 4,311.555 | 260.430 | 897.035 | 13.117 | 225.399 | 658.519 | 50.639 |
| 10 | 2036-11-09 | 14,916.062 | 5,638.271 | 4,444.986 | 268.489 | 924.796 | 13.853 | 232.290 | 678.652 | 52.206 |

### Owner-cash bridge

| P | NI | +D&A | −Capex | −WC | −Other | +Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 407.219 | 195.699 | 353.212 | 3.615 | 0 | 13.126 | 259.217 | 2.715% |
| 2 | 447.103 | 202.636 | 364.745 | 5.855 | 0 | 13.682 | 292.821 | 2.890% |
| 3 | 490.321 | 209.668 | 376.327 | 6.204 | 0 | 14.082 | 331.539 | 3.083% |
| 4 | 528.285 | 216.773 | 376.501 | 6.569 | 0 | 13.547 | 375.535 | 3.292% |
| 5 | 568.805 | 223.708 | 362.770 | 6.832 | 0 | 11.885 | 434.796 | 3.596% |
| 6 | 599.727 | 233.345 | 376.157 | 6.587 | 0 | 12.170 | 462.498 | 3.627% |
| 7 | 629.072 | 243.461 | 387.932 | 6.259 | 0 | 12.279 | 490.620 | 3.668% |
| 8 | 645.395 | 252.456 | 404.487 | 5.708 | 0 | 12.850 | 500.505 | 3.588% |
| 9 | 658.519 | 260.430 | 419.581 | 5.205 | 0 | 13.389 | 507.551 | 3.508% |
| 10 | 678.652 | 268.489 | 432.566 | 4.478 | 0 | 13.731 | 523.828 | 3.512% |

### Operating balance sheet

| P | Operating cash | NWC | Net long operating assets | Invested capital | Debt | Equity-funded balance |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 200.000 | (52.269) | 1,669.099 | 1,816.829 | 148.000 | 1,668.830 |
| 2 | 200.000 | (46.414) | 1,831.208 | 1,984.793 | 161.682 | 1,823.111 |
| 3 | 200.000 | (40.210) | 1,997.867 | 2,157.657 | 175.764 | 1,981.893 |
| 4 | 200.000 | (33.641) | 2,157.595 | 2,323.953 | 189.310 | 2,134.643 |
| 5 | 200.000 | (26.809) | 2,296.656 | 2,469.847 | 201.195 | 2,268.653 |
| 6 | 200.000 | (20.221) | 2,439.468 | 2,619.247 | 213.365 | 2,405.882 |
| 7 | 200.000 | (13.962) | 2,583.940 | 2,769.977 | 225.644 | 2,544.334 |
| 8 | 200.000 | (8.254) | 2,735.971 | 2,927.717 | 238.493 | 2,689.224 |
| 9 | 200.000 | (3.049) | 2,895.122 | 3,092.073 | 251.882 | 2,840.191 |
| 10 | 200.000 | 1.428 | 3,059.199 | 3,260.627 | 265.612 | 2,995.015 |

### Partition tests

| P | Txn | Pre-fin OCF | Unit growth | Stores | Store CAGR | Closures | Engage | Supply | Positive P5+ count | O4 | O3 | O1 | Assignment |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | (0.500)% | 2.578% | 8.000% | 551.428 | 8.000% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | O2 |
| 2 | 0.000% | 2.755% | 7.500% | 592.785 | 7.750% | 0 | 0 | 1 | 0 | 0 | 0 | 0 | O2 |
| 3 | 0.500% | 2.952% | 7.000% | 634.280 | 7.499% | 0 | 0 | 1 | 0 | 0 | 0 | 0 | O2 |
| 4 | 0.800% | 3.173% | 6.500% | 675.508 | 7.249% | 0 | 0 | 1 | 0 | 0 | 0 | 0 | O2 |
| 5 | 1.000% | 3.497% | 6.000% | 716.039 | 6.998% | 0 | 0 | 1 | 1 | 0 | 0 | 0 | O2 |
| 6 | 1.000% | 3.532% | 5.500% | 755.421 | 6.747% | 0 | 0 | 1 | 2 | 0 | 0 | 0 | O2 |
| 7 | 0.800% | 3.576% | 5.000% | 793.192 | 6.495% | 0 | 0 | 1 | 3 | 0 | 0 | 0 | O2 |
| 8 | 0.600% | 3.496% | 4.500% | 828.886 | 6.244% | 0 | 0 | 1 | 4 | 0 | 0 | 0 | O2 |
| 9 | 0.500% | 3.415% | 4.000% | 862.041 | 5.992% | 0 | 0 | 1 | 5 | 0 | 0 | 0 | O2 |
| 10 | 0.300% | 3.420% | 3.500% | 892.213 | 5.740% | 0 | 0 | 1 | 6 | 0 | 0 | 0 | **O2** |

### Terminal and value

P10 revenue growth is 3.095%, 0.595 points above terminal growth. EBIT fades from 6.4% to 6.2%.

| Terminal line | Value |
|---|---:|
| P11 revenue | $15,288.963 |
| EBIT margin | 6.200% |
| D&A | $275.201 |
| Capex | $443.380 |
| WC investment | $3.729 |
| Net investment | $171.908 |
| Net borrowing | $14.004 |
| Owner cash | $537.410 |
| Terminal value | $7,914.725 |
| Reinvestment rate | 24.951% |
| `g / reinvestment rate` | **10.020%** |
| Incremental NOPAT / incremental invested capital | **10.020%** |
| Total terminal NOPAT / invested capital | 20.574% |

The incremental return exceeds `r` by only 0.73 percentage points. That narrow spread is attributed solely to the structural fresh-food distribution cost advantage; no engagement or switching-cost moat is assumed.

| O2 valuation | Amount |
|---|---:|
| PV of P1–P10 owner cash | $2,502.791 |
| PV of terminal value | 3,255.604 |
| Excess assets | 28.664 |
| Equity value | **$5,787.059** |
| Per share | **$62.380** |
| Per share, net borrowing set to zero | **$61.059** |
| Per share at `r = 8.29%` | $73.793 |
| Per share at `r = 10.29%` | $53.919 |
| Per share with P6 ratios held in terminal | $63.684 |

# O3 — Expansion Retrenchment

Traffic remains negative through P5, unit growth falls below 2%, and closures accumulate. The rolling three-period O3 test first passes in P4. P5 and P10 owner-cash margins are 1.400% and 1.960%.

### Income statement

| P | End | Revenue | Gross profit | SG&A ex D&A | D&A | EBIT | Interest | Tax | NI common | SBC memo |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 9,234.242 | 3,370.498 | 2,765.656 | 189.302 | 415.541 | 7.081 | 104.157 | 304.303 | 27.703 |
| 2 | 2028-11-09 | 9,364.414 | 3,352.460 | 2,828.053 | 196.653 | 327.754 | 7.539 | 81.655 | 238.560 | 28.093 |
| 3 | 2029-11-09 | 9,376.743 | 3,328.744 | 2,897.413 | 196.912 | 234.419 | 7.831 | 57.780 | 168.808 | 28.130 |
| 4 | 2030-11-09 | 9,208.108 | 3,268.878 | 2,937.386 | 193.370 | 138.122 | 8.331 | 33.097 | 96.694 | 27.624 |
| 5 | 2031-11-09 | 9,088.175 | 3,235.390 | 2,867.319 | 186.308 | 181.764 | 8.357 | 44.219 | 129.188 | 27.265 |
| 6 | 2032-11-09 | 9,074.248 | 3,248.581 | 2,835.702 | 186.022 | 226.856 | 8.367 | 55.715 | 162.775 | 27.223 |
| 7 | 2033-11-09 | 9,119.619 | 3,283.063 | 2,827.082 | 182.392 | 273.589 | 8.386 | 67.627 | 197.576 | 27.359 |
| 8 | 2034-11-09 | 9,195.004 | 3,310.201 | 2,832.061 | 183.900 | 294.240 | 8.471 | 72.871 | 212.898 | 27.585 |
| 9 | 2035-11-09 | 9,271.012 | 3,337.564 | 2,836.930 | 185.420 | 315.214 | 8.602 | 78.186 | 228.426 | 27.813 |
| 10 | 2036-11-09 | 9,347.649 | 3,365.154 | 2,869.728 | 186.953 | 308.472 | 8.775 | 76.423 | 223.275 | 28.043 |

### Owner-cash bridge

| P | NI | +D&A | −Capex | −WC | −Other | +Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 304.303 | 189.302 | 295.496 | 0.988 | 0 | 8.731 | 205.852 | 2.229% |
| 2 | 238.560 | 196.653 | 262.204 | 2.603 | 0 | 5.552 | 175.958 | 1.879% |
| 3 | 168.808 | 196.912 | 225.042 | 0.247 | 0 | 2.312 | 142.743 | 1.522% |
| 4 | 96.694 | 193.370 | 202.578 | (3.373) | 0 | 0.475 | 91.334 | 0.992% |
| 5 | 129.188 | 186.308 | 190.852 | (2.399) | 0 | 0.175 | 127.217 | 1.400% |
| 6 | 162.775 | 186.022 | 190.559 | (0.279) | 0 | 0.347 | 158.863 | 1.751% |
| 7 | 197.576 | 182.392 | 200.632 | 0.907 | 0 | 1.560 | 179.989 | 1.974% |
| 8 | 212.898 | 183.900 | 211.485 | 1.508 | 0 | 2.370 | 186.175 | 2.025% |
| 9 | 228.426 | 185.420 | 222.504 | 1.520 | 0 | 3.145 | 192.967 | 2.081% |
| 10 | 223.275 | 186.953 | 229.017 | 1.533 | 0 | 3.551 | 183.229 | 1.960% |

### Operating balance sheet

| P | Operating cash | NWC | Net long operating assets | Invested capital | Debt | Equity-funded balance |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 200.000 | (54.896) | 1,617.779 | 1,762.884 | 143.605 | 1,619.278 |
| 2 | 200.000 | (52.292) | 1,683.330 | 1,831.038 | 149.157 | 1,681.881 |
| 3 | 200.000 | (52.046) | 1,711.460 | 1,859.415 | 151.469 | 1,707.946 |
| 4 | 200.000 | (55.418) | 1,720.668 | 1,865.250 | 151.944 | 1,713.306 |
| 5 | 200.000 | (57.817) | 1,725.213 | 1,867.396 | 152.119 | 1,715.277 |
| 6 | 200.000 | (58.096) | 1,729.750 | 1,871.654 | 152.466 | 1,719.188 |
| 7 | 200.000 | (57.188) | 1,747.989 | 1,890.801 | 154.025 | 1,736.775 |
| 8 | 200.000 | (55.680) | 1,775.574 | 1,919.894 | 156.395 | 1,763.498 |
| 9 | 200.000 | (54.160) | 1,812.658 | 1,958.498 | 159.540 | 1,798.958 |
| 10 | 200.000 | (52.627) | 1,854.722 | 2,002.095 | 163.092 | 1,839.003 |

### Partition tests

| P | Txn | Pre-fin OCF | Unit growth | Stores | Store CAGR | Closures | Engage | Supply | Positive P5+ count | O4 | O3 | O1 | Assignment |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | (2.500)% | 2.135% | 5.000% | 536.111 | 5.000% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | O2 |
| 2 | (2.000)% | 1.820% | 3.000% | 552.194 | 3.995% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | O2 |
| 3 | (1.500)% | 1.498% | 1.000% | 557.716 | 2.987% | 5 | 0 | 0 | 0 | 0 | 0 | 0 | O2 |
| 4 | (1.000)% | 0.987% | (2.000)% | 546.562 | 1.717% | 15 | 0 | 0 | 0 | 0 | 1 | 0 | **O3** |
| 5 | (0.500)% | 1.398% | (2.000)% | 535.630 | 0.962% | 30 | 0 | 0 | 0 | 0 | 1 | 0 | O3 |
| 6 | 0.000% | 1.747% | (1.000)% | 530.274 | 0.633% | 45 | 0 | 0 | 0 | 0 | 1 | 0 | O3 |
| 7 | 0.000% | 1.957% | 0.000% | 530.274 | 0.542% | 55 | 0 | 0 | 0 | 0 | 1 | 0 | O3 |
| 8 | 0.000% | 1.999% | 0.500% | 532.925 | 0.537% | 60 | 0 | 0 | 0 | 0 | 1 | 0 | O3 |
| 9 | 0.000% | 2.047% | 0.500% | 535.590 | 0.533% | 65 | 0 | 0 | 0 | 0 | 1 | 0 | O3 |
| 10 | 0.000% | 1.922% | 0.500% | 538.268 | 0.529% | 70 | 0 | 0 | 0 | 0 | 1 | 0 | **O3** |

### Terminal and value

P10 revenue growth is 0.827%, close to the 1.0% terminal rate.

| Terminal line | Value |
|---|---:|
| P11 revenue | $9,441.125 |
| EBIT margin | 3.300% |
| D&A | $188.823 |
| Capex | $231.308 |
| WC investment | $1.870 |
| Net investment | $44.355 |
| Net borrowing | $3.613 |
| Owner cash | $184.686 |
| Terminal value | $2,227.816 |
| Reinvestment rate | 19.300% |
| `g / reinvestment rate` | **5.181%** |
| Incremental NOPAT / incremental invested capital | **5.181%** |
| Total terminal NOPAT / invested capital | 11.342% |

Incremental returns are well below `r`; no moat-based excess return is assumed.

| O3 valuation | Amount |
|---|---:|
| PV of P1–P10 owner cash | $1,034.087 |
| PV of terminal value | 916.379 |
| Excess assets | 28.664 |
| Equity value | **$1,979.130** |
| Per share | **$21.334** |
| Per share, net borrowing set to zero | **$21.027** |
| Per share at `r = 8.29%` | $24.279 |
| Per share at `r = 10.29%` | $19.029 |
| Per share with P6 ratios held in terminal | $20.179 |

# O4 — Financing Failure

Revenue and margins collapse, growth capex stops and owner cash becomes deeply negative. The modeled EBITDA-to-interest proxy falls from 23.424 times in P2 to negative 28.199 times in P3, below the facility’s 3.00-times minimum coverage covenant. The path reaches 60 cumulative closures in P3, satisfying O3 first, then experiences a qualifying financing failure in P4; O4 precedence overrides O3. The company’s actual covenant definition may differ from this model proxy. The filed covenant thresholds are a maximum 3.75-times net leverage ratio and minimum 3.00-times interest coverage. [SEC, SFM Q3 2026 Form 10-Q, Note 4 and liquidity discussion, pp. 10–13 and 31–32, retrieved 2026-11-09 18:02 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

### Pre-event statements

| P | End | Revenue | Gross profit | SG&A ex D&A | D&A | EBIT | Interest | Tax | NI common | SBC memo |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 9,000.218 | 3,150.076 | 2,736.066 | 189.005 | 225.005 | 7.081 | 55.571 | 162.354 | 18.000 |
| 2 | 2028-11-09 | 8,267.101 | 2,728.143 | 2,554.534 | 173.609 | 0.000 | 7.412 | 0.000 | (7.412) | 16.534 |
| 3 | 2029-11-09 | 7,111.360 | 2,133.408 | 2,339.637 | 149.339 | (355.568) | 7.313 | 0.000 | (362.881) | 14.223 |
| 4 | 2030-11-09 | 5,568.195 | 1,392.049 | 1,948.868 | 111.364 | (668.183) | 7.271 | 0.000 | (675.455) | 11.136 |
| 5–10 | Post-default | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Owner-cash bridge

| P | NI | +D&A | −Capex | −WC | −Other | +Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 162.354 | 189.005 | 270.007 | (3.692) | 0 | 6.298 | 91.342 | 1.015% |
| 2 | (7.412) | 173.609 | 165.342 | (14.662) | 0 | (1.868) | 13.650 | 0.165% |
| 3 | (362.881) | 149.339 | 85.336 | (23.115) | 0 | (7.097) | (282.861) | (3.978)% |
| 4 | (675.455) | 111.364 | 27.841 | (30.863) | 0 | (9.318) | (570.387) | (10.244)% |
| 5–10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0% |

Cumulative owner cash through default is negative $748.256 million. Negative net borrowing in P2–P4 reflects `L` times negative net investment; it is repayment/release of existing financing rather than new liquidity.

### Pre-default operating balance sheet

| P | Operating cash | NWC | Net long operating assets | Invested capital | Debt | Equity-funded balance |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 200.000 | (59.576) | 1,592.587 | 1,733.011 | 141.172 | 1,591.839 |
| 2 | 200.000 | (74.238) | 1,584.320 | 1,710.082 | 139.304 | 1,570.778 |
| 3 | 200.000 | (97.353) | 1,520.318 | 1,622.965 | 132.207 | 1,490.757 |
| 4 | 200.000 | (128.217) | 1,436.795 | 1,508.579 | 122.889 | 1,385.689 |
| 5–10 | 0 | 0 | 0 | 0 | 0 | 0 |

The positive pre-default accounting balance does not imply common recovery. It excludes operating-lease liabilities from financing debt to avoid double-counting rent in the going-concern schedules; those lease claims matter in restructuring. Derecognition after P4 represents the common recovery mechanism, not physical disappearance of the assets.

### Partition tests

| P | Txn | Pre-fin OCF | Unit growth | Stores | Closures | O4 | O3 | O1 | Assignment |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | (4.000)% | 0.945% | 2.000% | 520.793 | 5 | 0 | 0 | 0 | O2 |
| 2 | (6.000)% | 0.188% | (5.000)% | 494.754 | 25 | 0 | 0 | 0 | O2 |
| 3 | (8.000)% | (3.878)% | (10.000)% | 445.278 | 60 | 0 | 1 | 0 | **O3** |
| 4 | (10.000)% | (10.076)% | (20.000)% | 356.223 | 150 | 1 | 1 | 0 | **O4** |
| 5–10 | Post-liquidation | 0% | 0% | 0 | 150 | 1 | 1 | 0 | **O4** |

This is the required prominent overlap finding: the O4 representative forecast satisfies the O3 closure test in P3. The P4 qualifying financing event assigns it to O4 under first precedence.

### Failure valuation

| O4 valuation | Amount |
|---|---:|
| PV of P1–P4 owner cash | $(521.485) |
| Common recovery | 0.000 |
| Excess assets added once | 28.664 |
| Unfloored common equity | **$(492.821)** |
| Reported equity after floor | **$0.000** |
| Per share | **$0.000** |
| Per share, net borrowing set to zero | **$0.000** |
| Per share at `r ± 100 bp` | **$0.000** |

## Discounting schedule

| P | Discount factor | O1 owner cash / PV | O2 owner cash / PV | O3 owner cash / PV | O4 owner cash / PV |
|---:|---:|---:|---:|---:|---:|
| 1 | 1.092900000 | 285.534 / 261.262 | 259.217 / 237.183 | 205.852 / 188.354 | 91.342 / 83.577 |
| 2 | 1.194430410 | 348.447 / 291.727 | 292.821 / 245.155 | 175.958 / 147.315 | 13.650 / 11.428 |
| 3 | 1.305392995 | 431.590 / 330.620 | 331.539 / 253.976 | 142.743 / 109.348 | (282.861) / (216.686) |
| 4 | 1.426664004 | 516.670 / 362.152 | 375.535 / 263.226 | 91.334 / 64.019 | (570.387) / (399.804) |
| 5 | 1.559201090 | 625.484 / 401.157 | 434.796 / 278.858 | 127.217 / 81.591 | 0 / 0 |
| 6 | 1.704050872 | 697.675 / 409.421 | 462.498 / 271.411 | 158.863 / 93.227 | 0 / 0 |
| 7 | 1.862357198 | 782.713 / 420.281 | 490.620 / 263.440 | 179.989 / 96.646 | 0 / 0 |
| 8 | 2.035370181 | 883.607 / 434.126 | 500.505 / 245.904 | 186.175 / 91.470 | 0 / 0 |
| 9 | 2.224456071 | 930.702 / 418.395 | 507.551 / 228.169 | 192.967 / 86.748 | 0 / 0 |
| 10 | 2.431108040 | 966.568 / 397.583 | 523.828 / 215.469 | 183.229 / 75.369 | 0 / 0 |

The probability-weighted scenario value is:

\[
0.20(105.255025)+0.50(62.380284)+0.28(21.333580)+0.02(0)
=\mathbf{\$58.214550}
\]

This is a scenario value, not a statistical expectation or a market-price target.

Change log: none. The outcomes and probabilities are unchanged, and this is the first stage assigning per-share values.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Engagement Flywheel | 20% | **$105.255** |
| O2 | Price Repair | 50% | **$62.380** |
| O3 | Expansion Retrenchment | 28% | **$21.334** |
| O4 | Financing Failure | 2% | **$0.000** |
| — | Probability-weighted scenario value | 100% | **$58.215** |