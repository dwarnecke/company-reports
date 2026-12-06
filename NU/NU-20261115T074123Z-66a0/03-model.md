**Constants —** `r = 9.5600% = 5.1500%` U.S. Treasury nominal 10-year par yield observed November 13, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=202611&type=daily_treasury_yield_curve)) `+ 4.4100%` Damodaran implied U.S. ERP, trailing 12-month adjusted payout, November 1, 2026 ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), ERP line); valuation date November 15, 2026; diluted shares `4,884.941315m`; excess assets `$0`; `L = 25.773366% = $4,980.122m debt / ($14,342.624m common equity + $4,980.122m debt − $0 excess assets)`; schedules are US$ millions except per-share values and monthly ARPAC.

# NU model

The probability-weighted scenario value is **$18.09 per share**. With net borrowing set to zero in every outcome, it is **$17.03**. No market quote or outside estimate entered the assumptions.

`S` denotes a sourced fact, `D` a derived amount, and `J` a judgment. The reproducible calculations are in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NU/NU-20261115T074123Z-66a0/workings/03-model-dcf.ps1). Decimal validation produced zero owner-cash bridge error, zero leverage-roll error, and probabilities of exactly `1.00`.

## Primary-source register

All sources were retrieved November 15, 2026, at approximately 02:26 CST.

| ID | Publisher and document | Precise locator |
|---|---|---|
| M1 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=202611&type=daily_treasury_yield_curve) | November 13, 2026 row, 10-year column |
| M2 | Aswath Damodaran/NYU Stern, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | “Implied ERP on November 1, 2026,” trailing 12-month adjusted payout |
| M3 | Nu Holdings/SEC, [9M26 interim financial statements](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm) | Statements pp.3–12; Notes 6, 8, 17, 19, 22–24, 30–31, 34 |
| M4 | Nu Holdings/SEC, [6M26 interim financial statements](https://www.sec.gov/Archives/edgar/data/1691493/000129281426004225/nufs2q26_6k.htm) | Statements pp.3–11; cash-flow statement and Note 19 |
| M5 | Nu Holdings/SEC, [Q3 2026 presentation](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005275/nu20261112_6k.htm) | pp.4, 6–26 and pp.28–32 reconciliations |
| M6 | Nu Holdings/SEC, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1691493/000129281426002166/nuform20f_2025.htm) | pp.F-3–F-15; Notes 10, 24, 29–30, 34 |
| M7 | Nu Holdings/SEC, [2022 Form 20-F](https://www.sec.gov/Archives/edgar/data/1691493/000129281423001671/nuform20f_2022.htm) | MD&A pp.210–213; pp.F-7 and F-13–F-14; Notes 6 and 10 |
| M8 | Banco Central do Brasil, [Focus Report, November 6, 2026](https://www.bcb.gov.br/content/focus/focus/R20261106.pdf) | Median Selic expectations table |
| M9 | Banco Central do Brasil, [November 2026 Copom statement](https://www.bcb.gov.br/en/monetarypolicy/copomstatements) | 282nd meeting, Selic maintained at 13.75% |
| M10 | Federal Reserve, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) | Table 1, longer-run real GDP and PCE inflation |
| M11 | OCC, [Conditional Approval 1362](https://www.occ.gov/topics/charters-and-licensing/interpretations-and-decisions/2026/ca1362.pdf) | pp.1–3 and pre-opening conditions |
| M12 | Banco Central do Brasil, [October 2026 Financial Stability Report](https://www.bcb.gov.br/content/publications/financialstabilityreport/202610/fsrFullRep.pdf) | pp.34 and 68–74 |

## Starting evidence and model convention

### Historical ratios

These are sourced or derived from M3, M6, and M7. SBC remains an expense in net income and is never added back.

| Fiscal period | Net-income margin | D&A/revenue | Capex/revenue | Filed WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | (9.72%) | 1.02% | 1.68% | 219.08% | 13.28% |
| 2022 | (7.61%) | 0.74% | 2.39% | 38.62% | 13.40% |
| 2023 | 12.84% | 0.78% | 2.20% | 58.60% | 3.18% |
| 2024 | 17.12% | 0.67% | 1.52% | 64.18% | 3.24% |
| 2025 | 18.19% | 0.62% | 2.16% | 70.23% | 2.09% |
| TTM to Sep. 2026 | 18.66% | 0.71% | 1.94% | 96.96% | 1.94% |

Filed working capital is not forecast directly: it mixes loans, securities, deposits, and card-network settlement. Deposits, network payables, and repurchase funding are operating liabilities. The model instead identifies required operating-financial-capital retention as “other reinvestment.”

### Latest-quarter run rate excluding the identified one-off

| Line | Calculation | Result |
|---|---|---:|
| Revenue | `$5,820.364 × 4` | `$23,281.456` |
| Normalized quarterly common NI | `$1,090.836 + $133.551 × (1 − $258.735 / $1,350.293)` | `$1,198.797 D` |
| Normalized NI run rate | `$1,198.797 × 4` | `$4,795.187 D` |
| Normalized NI margin | `$1,198.797 / $5,820.364` | `20.5966% D` |
| D&A | `$43.819 × 4` | `$175.276 D` |
| Capex | `($344.728 9M − $100.474 6M) × 4` | `$977.016 D` |
| Effective tax rate | `$258.735 / $1,350.293` | `19.1614% D` |

The `$133.551m` payment-institution ECL is sourced from M3; treating it as non-recurring for the run-rate comparison is a judgment. It remains in the filed TTM baseline.

### Bank funding and operating capital

- M5 reports `$43.7bn` available funding against a `$41.6bn` gross portfolio: `43.7 / 41.6 = 105.05% D`. The modeled funded share is capped at **100% J**. Credit-book growth therefore does not also appear as industrial working-capital investment.
- Regulatory and other required capital is captured in “other reinvestment.” This is the principal uncertainty because Nu does not publish incremental risk-weighted assets by product and country.
- Filed borrowings of `$4,980.122m`—financial bills and the margin-loan facility—remain explicit debt for `L`; deposits, network payables, and repos do not.
- Current `NI / invested capital = $3,915.469 / $19,322.746 = 20.26% D`.
- Period-one debt cost is `11.36% D`, derived from annualized Q3 interest on repos, borrowings, and financing divided by their carrying balances. It fades through `10.5%, 9.5%, 8.5%, 8.0%`, then remains at 8.0%. M8’s Selic medians—13.75%, 12.5%, 11.0%, and 10.25% through 2029—and the USD-linked margin facility support the direction, but the exact blend is a judgment.
- Each period: `net borrowing = L × net investment`; consequently ending debt/ending invested capital remains exactly `L`.

## Period 1

Period 1 is November 16, 2026 through November 15, 2027. With no quarterly revenue guidance, the twelve-month amount is divided by days: 46 days of Q4 2026, 273 days of Q1–Q3 2027, and 46 days of Q4 2027.

| Outcome | Remainder Q4 2026 | Q1–Q3 2027 | Start Q4 2027 | Period-1 revenue |
|---|---:|---:|---:|---:|
| O1 | 3,226.9 | 19,150.9 | 3,226.9 | 25,604.6 |
| O2 | 3,094.6 | 18,366.0 | 3,094.6 | 24,555.3 |
| O3 | 2,988.8 | 17,738.1 | 2,988.8 | 23,715.8 |
| O4 | 2,671.4 | 15,854.4 | 2,671.4 | 21,197.3 |
| O5 | 2,777.2 | 16,482.3 | 2,777.2 | 22,036.8 |

Nu gave no revenue, common-NI-margin, capex, D&A, or tax guidance. Its only current quantitative operating guidance was FY2026 efficiency of 19.0%–19.5%, with a sequential Q4 increase; it is not directly convertible into any line below. The Mexico investment announcement is also not a period-one contract: the `$4.2bn` total includes historical and future spending, while approximately `$2.5bn` combines capex and opex over four years.

| Outcome | Line | Outcome amount | Company guidance | Q3 annualized run rate, ex one-off | Period-1 target or signed contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 25,604.6 | None | 23,281.5 | None line-specific |
| O1 | Common NI margin | 19.5% | None | 20.60% | None |
| O1 | Capex | 640.1 | None | 977.0 | None |
| O1 | D&A | 179.2 | None | 175.3 | None |
| O1 | Tax rate | 24.0% | None | 19.16% | None |
| O2 | Revenue | 24,555.3 | None | 23,281.5 | None line-specific |
| O2 | Common NI margin | 20.0% | None | 20.60% | None |
| O2 | Capex | 540.2 | None | 977.0 | Mexico commitment not period-specific |
| O2 | D&A | 171.9 | None | 175.3 | None |
| O2 | Tax rate | 24.5% | None | 19.16% | None |
| O3 | Revenue | 23,715.8 | None | 23,281.5 | None |
| O3 | Common NI margin | 19.0% | None | 20.60% | None |
| O3 | Capex | 426.9 | None | 977.0 | None |
| O3 | D&A | 166.0 | None | 175.3 | None |
| O3 | Tax rate | 25.0% | None | 19.16% | None |
| O4 | Revenue | 21,197.3 | None | 23,281.5 | None |
| O4 | Common NI margin | 4.0% | None | 20.60% | None |
| O4 | Capex | 318.0 | None | 977.0 | None |
| O4 | D&A | 148.4 | None | 175.3 | None |
| O4 | Tax rate | 15.0% | None | 19.16% | None |
| O5 | Revenue | 22,036.8 | None | 23,281.5 | None |
| O5 | Common NI margin | 12.0% | None | 20.60% | None |
| O5 | Capex | 396.7 | None | 977.0 | None |
| O5 | D&A | 154.3 | None | 175.3 | None |
| O5 | Tax rate | 25.0% | None | 19.16% | None |
| O6 | Six-month pre-event revenue | 10,493.7 | None | 23,281.5 annual | None |
| O6 | Common NI margin | (57.2%) | None | 20.60% | None |
| O6 | Capex | 157.4 | None | 977.0 annual | None |
| O6 | D&A | 73.5 | None | 175.3 annual | None |
| O6 | Tax rate | 0.0% | None | 19.16% | None |

Justifications for differences greater than 10%:

- Q3 capex was unusually concentrated: nine-month capex increased from `$100.474m` at June 30 to `$344.728m` at September 30. Period-one ratios therefore use the 1.5%–2.5% historical/outcome ranges instead of annualizing the quarter.
- O1–O3 and O5 tax rates normalize toward filed 2025 and 2024 effective rates of approximately 25.8% and 29.5%; Q3’s 19.2% rate contained large deferred-tax and jurisdictional effects.
- O4’s revenue, margin, D&A, capex, and tax reflect the outcome’s defining credit retrenchment: elevated losses, curtailed origination, reduced investment, and lower taxable income.
- O5’s margin and spending reflect higher funding/acquisition costs and curtailed expansion.
- O6 is a six-month resolution mechanism, not a going-concern annual run rate.

Cash generated or spent between September 30 and November 15 is not separately credited. It remains operating capital, consistent with the zero excess-asset judgment. Future receipts begin November 16; this avoids counting the unreported stub both in opening assets and forecast cash.

## Assumption register

| ID | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| A1 | Equity hurdle `r=9.56%` | All | M1 + M2; sourced terms, derived sum |
| A2 | Terminal growth `g=3.50%` | O1–O5 | M10 longer-run real GDP 2.0% and inflation 2.0% imply `1.02×1.02−1=4.04% D`; 3.5% is a conservative USD-growth judgment |
| A3 | Revenue driver | O1–O5 | One reportable segment. Q3 managerial revenue and ARPAC imply 117.863m average active customers; IFRS/managerial revenue factor is 92.9993%. Customer and ARPAC paths are judgments anchored to M5 |
| A4 | Common NI margin and tax | O1–O5 | Filed 2021–TTM history above; outcome paths retain SBC expense. Tax normalizes from Q3’s unusual rate |
| A5 | D&A/revenue | O1–O5 | 0.70% initially, fading to 0.65%–0.70%; historical range 0.62%–1.02% |
| A6 | Capex/revenue | O1–O5 | Outcome paths of 1.5%–2.5%, fading toward 1.5%–1.8%; historical 1.52%–2.39% |
| A7 | Filed working-capital investment | O1–O5 | Zero after netting deposits/network funding against financial assets; M3 and M5 |
| A8 | Other reinvestment | O1–O5 | Required regulatory and operating-financial capital, outcome-specific 0.25%–6.0% of revenue; judgment because product-country RWA is undisclosed |
| A9 | Operating funding share | O1–O5 | 100%; available funding/gross portfolio is 105.05%, M5 |
| A10 | Explicit financing | O1–O5 | `L=25.773366%`; net borrowing equals `L×net investment`; filed facilities and maturities from M3 Note 24 |
| A11 | Shares and excess assets | All | 4,884.941315m constant diluted shares; zero excess assets; no repurchase accretion |
| A12 | O6 event | O6 | Six-month `$6.0bn` loss sized to exhaust the disclosed `$5.7bn` capital above requirements, `$2.0bn` book contraction, zero common recovery; labeled judgment |

Exact annual percentage assumptions:

| Outcome | Revenue growth, Y1–Y10 | Active-customer growth, Y1–Y10 |
|---|---|---|
| O1 | 22, 20, 18, 17, 16, 13, 11, 9, 7, 5.2% | 6, 10, 9, 8, 7, 6, 5, 4, 3, 2% |
| O2 | 17, 16, 15, 14, 13, 11, 9, 7, 5.5, 4.8% | 4, 9, 8, 7, 6, 5, 4, 3, 2, 1.5% |
| O3 | 13, 11, 10, 9, 8, 7, 6, 5.5, 5, 4.7% | 3, 6, 5, 4, 3, 2.5, 2, 1.5, 1, 1% |
| O4 | 1, 0, 2, 5, 8, 9, 8, 7, 5.5, 4.8% | 0, (2), 0, 2, 4, 4, 3, 2, 1.5, 1% |
| O5 | 5, 5, 4.5, 4, 3.5, 3.2, 3.2, 3.5, 4, 4.5% | 1, 2, 2, 2, 1.5, 1, 1, 1, 1, 1% |

| Outcome | Common NI margin, Y1–Y10 | Tax rate, Y1–Y10 |
|---|---|---|
| O1 | 19.5, 20, 20.5, 21, 21.5, 22, 22.2, 22.3, 22.4, 22.5% | 24, 24.5, 25, 25, 25.5, 25.5, 26, 26, 26, 26% |
| O2 | 20, 20.5, 20.8, 21, 21.2, 21.4, 21.5, 21.6, 21.6, 21.6% | 24.5, 25, 25, 25.5, 25.5, 26, 26, 26, 26, 26% |
| O3 | 19, 19.2, 19.3, 19.4, 19.4, 19.3, 19.2, 19.1, 19, 19% | 25, 25.5, 26, 26, 26.5, 26.5, 27, 27, 27, 27% |
| O4 | 4, 3, 5, 8, 10, 11, 12, 12.5, 13, 13% | 15, 15, 20, 23, 25, 26, 27, 27, 27, 27% |
| O5 | 12, 11.5, 11, 10.5, 10, 9.5, 9.2, 9, 9, 9% | 25, 25.5, 26, 26.5, 27, 27.5, 28, 28, 28, 28% |

| Outcome | Capex/revenue, Y1–Y10 | Other reinvestment/revenue, Y1–Y10 |
|---|---|---|
| O1 | 2.5% Y1–Y5; 2.3, 2.1, 1.9, 1.8, 1.8% | 6% Y1–Y5; 5.5, 5, 4.5, 4, 3.5% |
| O2 | 2.2% Y1–Y5; 2, 1.9, 1.8, 1.7, 1.7% | 5% Y1–Y4; 4.5, 4, 3.5, 3, 2.8, 2.5% |
| O3 | 1.8% Y1–Y5; 1.7, 1.6, 1.5, 1.5, 1.5% | 3% Y1–Y5; 2.8, 2.5, 2.3, 2.1, 2% |
| O4 | 1.5% throughout | 0.5, 0.25, 0.5, 1, 1.5, 1.8, 2, 2, 2, 2% |
| O5 | 1.8% Y1–Y5; 1.6, 1.5, 1.5, 1.5, 1.5% | 2, 2, 1.8, 1.5, 1.3, 1.2, 1.2, 1.2, 1.3, 1.5% |

## Owner-cash bridges, period 1

`Owner cash = common NI + D&A − capex − WC investment − other reinvestment + net borrowing`.

| Outcome | Common NI | + D&A | − Capex | − WC | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4,992.9 | 179.2 | (640.1) | — | (1,536.3) | 514.7 | 3,510.5 |
| O2 | 4,911.1 | 171.9 | (540.2) | — | (1,227.8) | 411.4 | 3,726.3 |
| O3 | 4,506.0 | 166.0 | (426.9) | — | (711.5) | 250.6 | 3,784.3 |
| O4 | 847.9 | 148.4 | (318.0) | — | (106.0) | 71.0 | 643.3 |
| O5 | 2,644.4 | 154.3 | (396.7) | — | (440.7) | 176.1 | 2,137.3 |
| O6, six months | (6,000.0) | 73.5 | (157.4) | — | +2,000.0 contraction | (493.8) | (4,577.8) |

# Outcome schedules

“Operating profit” below means profit before tax plus explicit borrowing interest; deposit and other operating-funding costs remain inside the operating margin.

## O1 — Global platform

Central mechanism: current Latin American economics persist while the U.S./Global products obtain final approvals, earn primary relationships, and develop positive local credit economics. Owner-cash margin rises from 13.7% to 19.0%.

| t | End date | Active customers, m | ARPAC/month | Growth | Revenue | Operating profit | Interest | PBT | Tax rate / tax | Common NI / margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 124.9 | 18.36 | 22.0% | 25,604.6 | 7,135.4 | 565.7 | 6,569.6 | 24.0% / 1,576.7 | 4,992.9 / 19.5% |
| 2 | 2028-11-15 | 137.4 | 20.03 | 20.0% | 30,725.6 | 8,716.2 | 577.0 | 8,139.2 | 24.5% / 1,994.1 | 6,145.1 / 20.0% |
| 3 | 2029-11-15 | 149.8 | 21.69 | 18.0% | 36,256.2 | 10,490.7 | 580.7 | 9,910.0 | 25.0% / 2,477.5 | 7,432.5 / 20.5% |
| 4 | 2030-11-15 | 161.8 | 23.50 | 17.0% | 42,419.7 | 12,459.0 | 581.5 | 11,877.5 | 25.0% / 2,969.4 | 8,908.1 / 21.0% |
| 5 | 2031-11-15 | 173.1 | 25.47 | 16.0% | 49,206.9 | 14,816.2 | 615.5 | 14,200.6 | 25.5% / 3,621.2 | 10,579.5 / 21.5% |
| 6 | 2032-11-15 | 183.5 | 27.15 | 13.0% | 55,603.8 | 17,114.6 | 694.7 | 16,419.9 | 25.5% / 4,187.1 | 12,232.8 / 22.0% |
| 7 | 2033-11-15 | 192.7 | 28.71 | 11.0% | 61,720.2 | 19,292.1 | 776.1 | 18,516.1 | 26.0% / 4,814.2 | 13,701.9 / 22.2% |
| 8 | 2034-11-15 | 200.4 | 30.09 | 9.0% | 67,275.0 | 21,131.2 | 857.8 | 20,273.4 | 26.0% / 5,271.1 | 15,002.3 / 22.3% |
| 9 | 2035-11-15 | 206.4 | 31.25 | 7.0% | 71,984.2 | 22,727.1 | 937.3 | 21,789.8 | 26.0% / 5,665.4 | 16,124.5 / 22.4% |
| 10 | 2036-11-15 | 210.5 | 32.23 | 5.2% | 75,727.4 | 24,038.8 | 1,013.5 | 23,025.2 | 26.0% / 5,986.6 | 17,038.7 / 22.5% |

| t | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending invested capital | Ending debt | DF | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 179.2 | 640.1 | — | 1,536.3 | 1,997.2 | 514.7 | 3,510.5 | 21,319.9 | 5,494.9 | 0.9127 | 3,204.2 |
| 2 | 215.1 | 768.1 | — | 1,843.5 | 2,396.6 | 617.7 | 4,366.2 | 23,716.5 | 6,112.5 | 0.8331 | 3,637.5 |
| 3 | 253.8 | 906.4 | — | 2,175.4 | 2,828.0 | 728.9 | 5,333.4 | 26,544.5 | 6,841.4 | 0.7604 | 4,055.5 |
| 4 | 296.9 | 1,060.5 | — | 2,545.2 | 3,308.7 | 852.8 | 6,452.2 | 29,853.2 | 7,694.2 | 0.6941 | 4,478.1 |
| 5 | 344.4 | 1,230.2 | — | 2,952.4 | 3,838.1 | 989.2 | 7,730.6 | 33,691.4 | 8,683.4 | 0.6335 | 4,897.2 |
| 6 | 389.2 | 1,278.9 | — | 3,058.2 | 3,947.9 | 1,017.5 | 9,302.5 | 37,639.2 | 9,700.9 | 0.5782 | 5,378.8 |
| 7 | 419.7 | 1,296.1 | — | 3,086.0 | 3,962.4 | 1,021.3 | 10,760.7 | 41,601.7 | 10,722.1 | 0.5278 | 5,679.1 |
| 8 | 450.7 | 1,278.2 | — | 3,027.4 | 3,854.9 | 993.5 | 12,141.0 | 45,456.5 | 11,715.7 | 0.4817 | 5,848.4 |
| 9 | 475.1 | 1,295.7 | — | 2,879.4 | 3,700.0 | 953.6 | 13,378.1 | 49,156.5 | 12,669.3 | 0.4397 | 5,882.0 |
| 10 | 492.2 | 1,363.1 | — | 2,650.5 | 3,521.3 | 907.6 | 14,424.9 | 52,677.8 | 13,576.8 | 0.4013 | 5,788.9 |

Valuation: explicit-period PV `$48,849.7m`; terminal PV `$98,869.1m`; equity value `$147,718.8m`; **$30.24/share**. With net borrowing zero: **$27.91**. Holding year-five operating ratios through years 6–10: **$25.96**. Rate sensitivity at 8.56% / 9.56% / 10.56%: **$37.14 / $30.24 / $25.33**.

## O2 — LatAm replication

Mexico and Colombia reproduce the funding, engagement, and credit economics; U.S./Global remains immaterial. Owner-cash margin rises from 15.2% to 19.0%.

| t | End date | Active customers, m | ARPAC/month | Growth | Revenue | Operating profit | Interest | PBT | Tax rate / tax | Common NI / margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 122.6 | 17.95 | 17.0% | 24,555.3 | 7,070.4 | 565.7 | 6,504.7 | 24.5% / 1,593.7 | 4,911.1 / 20.0% |
| 2 | 2028-11-15 | 133.6 | 19.10 | 16.0% | 28,484.1 | 8,351.8 | 566.1 | 7,785.7 | 25.0% / 1,946.4 | 5,839.2 / 20.5% |
| 3 | 2029-11-15 | 144.3 | 20.34 | 15.0% | 32,756.7 | 9,642.1 | 557.5 | 9,084.5 | 25.0% / 2,271.1 | 6,813.4 / 20.8% |
| 4 | 2030-11-15 | 154.4 | 21.67 | 14.0% | 37,342.7 | 11,071.6 | 545.5 | 10,526.1 | 25.5% / 2,684.2 | 7,842.0 / 21.0% |
| 5 | 2031-11-15 | 163.7 | 23.10 | 13.0% | 42,197.2 | 12,571.2 | 563.4 | 12,007.8 | 25.5% / 3,062.0 | 8,945.8 / 21.2% |
| 6 | 2032-11-15 | 171.8 | 24.42 | 11.0% | 46,838.9 | 14,160.9 | 615.6 | 13,545.3 | 26.0% / 3,521.8 | 10,023.5 / 21.4% |
| 7 | 2033-11-15 | 178.7 | 25.60 | 9.0% | 51,054.4 | 15,500.4 | 667.0 | 14,833.4 | 26.0% / 3,856.7 | 10,976.7 / 21.5% |
| 8 | 2034-11-15 | 184.1 | 26.59 | 7.0% | 54,628.2 | 16,662.3 | 716.8 | 15,945.5 | 26.0% / 4,145.8 | 11,799.7 / 21.6% |
| 9 | 2035-11-15 | 187.8 | 27.50 | 5.5% | 57,632.8 | 17,586.0 | 763.4 | 16,822.5 | 26.0% / 4,373.9 | 12,448.7 / 21.6% |
| 10 | 2036-11-15 | 190.6 | 28.40 | 4.8% | 60,399.1 | 18,439.2 | 809.2 | 17,630.0 | 26.0% / 4,583.8 | 13,046.2 / 21.6% |

| t | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending invested capital | Ending debt | DF | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 171.9 | 540.2 | — | 1,227.8 | 1,596.1 | 411.4 | 3,726.3 | 20,918.8 | 5,391.5 | 0.9127 | 3,401.2 |
| 2 | 199.4 | 626.7 | — | 1,424.2 | 1,851.5 | 477.2 | 4,465.0 | 22,770.3 | 5,868.7 | 0.8331 | 3,719.7 |
| 3 | 229.3 | 720.6 | — | 1,637.8 | 2,129.2 | 548.8 | 5,233.0 | 24,899.5 | 6,417.4 | 0.7604 | 3,979.2 |
| 4 | 261.4 | 821.5 | — | 1,867.1 | 2,427.3 | 625.6 | 6,040.3 | 27,326.8 | 7,043.0 | 0.6941 | 4,192.3 |
| 5 | 295.4 | 928.3 | — | 1,898.9 | 2,531.8 | 652.5 | 7,066.5 | 29,858.6 | 7,695.6 | 0.6335 | 4,476.6 |
| 6 | 318.5 | 936.8 | — | 1,873.6 | 2,491.8 | 642.2 | 8,173.9 | 32,350.4 | 8,337.8 | 0.5782 | 4,726.3 |
| 7 | 342.1 | 970.0 | — | 1,786.9 | 2,414.9 | 622.4 | 9,184.2 | 34,765.3 | 8,960.2 | 0.5278 | 4,847.1 |
| 8 | 360.5 | 983.3 | — | 1,638.8 | 2,261.6 | 582.9 | 10,121.0 | 37,026.9 | 9,543.1 | 0.4817 | 4,875.4 |
| 9 | 374.6 | 979.8 | — | 1,613.7 | 2,218.9 | 571.9 | 10,801.7 | 39,245.8 | 10,115.0 | 0.4397 | 4,749.2 |
| 10 | 392.6 | 1,026.8 | — | 1,510.0 | 2,144.2 | 552.6 | 11,454.7 | 41,389.9 | 10,667.6 | 0.4013 | 4,596.9 |

Valuation: explicit-period PV `$43,563.7m`; terminal PV `$78,510.9m`; equity value `$122,074.6m`; **$24.99/share**. With net borrowing zero: **$23.50**. Pre-fade ratios held: **$22.69**. Rate sensitivity: **$30.50 / $24.99 / $21.06**.

## O3 — Brazil compounder

Brazil remains high-return while foreign businesses earn ordinary or immaterial returns. Owner-cash margin moves from 16.0% to 16.9%.

| t | End date | Active customers, m | ARPAC/month | Growth | Revenue | Operating profit | Interest | PBT | Tax rate / tax | Common NI / margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 121.4 | 17.51 | 13.0% | 23,715.8 | 6,573.7 | 565.7 | 6,008.0 | 25.0% / 1,502.0 | 4,506.0 / 19.0% |
| 2 | 2028-11-15 | 128.7 | 18.33 | 11.0% | 26,324.5 | 7,333.5 | 549.2 | 6,784.3 | 25.5% / 1,730.0 | 5,054.3 / 19.2% |
| 3 | 2029-11-15 | 135.1 | 19.20 | 10.0% | 28,957.0 | 8,075.6 | 523.3 | 7,552.3 | 26.0% / 1,963.6 | 5,588.7 / 19.3% |
| 4 | 2030-11-15 | 140.5 | 20.13 | 9.0% | 31,563.1 | 8,768.9 | 494.3 | 8,274.6 | 26.0% / 2,151.4 | 6,123.2 / 19.4% |
| 5 | 2031-11-15 | 144.7 | 21.10 | 8.0% | 34,088.1 | 9,489.3 | 491.9 | 8,997.4 | 26.5% / 2,384.3 | 6,613.1 / 19.4% |
| 6 | 2032-11-15 | 148.4 | 22.03 | 7.0% | 36,474.3 | 10,098.3 | 520.7 | 9,577.6 | 26.5% / 2,538.1 | 7,039.5 / 19.3% |
| 7 | 2033-11-15 | 151.3 | 22.89 | 6.0% | 38,662.8 | 10,718.3 | 549.4 | 10,168.8 | 27.0% / 2,745.6 | 7,423.2 / 19.2% |
| 8 | 2034-11-15 | 153.6 | 23.80 | 5.5% | 40,789.2 | 11,249.0 | 576.8 | 10,672.2 | 27.0% / 2,881.5 | 7,790.7 / 19.1% |
| 9 | 2035-11-15 | 155.1 | 24.74 | 5.0% | 42,828.7 | 11,750.4 | 603.2 | 11,147.2 | 27.0% / 3,009.7 | 8,137.4 / 19.0% |
| 10 | 2036-11-15 | 156.7 | 25.65 | 4.7% | 44,841.6 | 12,300.3 | 629.2 | 11,671.1 | 27.0% / 3,151.2 | 8,519.9 / 19.0% |

| t | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending invested capital | Ending debt | DF | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 166.0 | 426.9 | — | 711.5 | 972.3 | 250.6 | 3,784.3 | 20,295.1 | 5,230.7 | 0.9127 | 3,454.0 |
| 2 | 184.3 | 473.8 | — | 789.7 | 1,079.3 | 278.2 | 4,253.2 | 21,374.4 | 5,508.9 | 0.8331 | 3,543.3 |
| 3 | 202.7 | 521.2 | — | 868.7 | 1,187.2 | 306.0 | 4,707.4 | 22,561.6 | 5,814.9 | 0.7604 | 3,579.6 |
| 4 | 220.9 | 568.1 | — | 946.9 | 1,294.1 | 333.5 | 5,162.7 | 23,855.7 | 6,148.4 | 0.6941 | 3,583.2 |
| 5 | 238.6 | 613.6 | — | 1,022.6 | 1,397.6 | 360.2 | 5,575.7 | 25,253.3 | 6,508.6 | 0.6335 | 3,532.1 |
| 6 | 248.0 | 620.1 | — | 1,021.3 | 1,393.3 | 359.1 | 6,005.3 | 26,646.6 | 6,867.7 | 0.5782 | 3,472.4 |
| 7 | 259.0 | 618.6 | — | 966.6 | 1,326.1 | 341.8 | 6,438.9 | 27,972.8 | 7,209.5 | 0.5278 | 3,398.2 |
| 8 | 269.2 | 611.8 | — | 938.2 | 1,280.8 | 330.1 | 6,840.1 | 29,253.6 | 7,539.6 | 0.4817 | 3,294.9 |
| 9 | 278.4 | 642.4 | — | 899.4 | 1,263.4 | 325.6 | 7,199.6 | 30,517.0 | 7,865.3 | 0.4397 | 3,165.5 |
| 10 | 291.5 | 672.6 | — | 896.8 | 1,278.0 | 329.4 | 7,571.3 | 31,795.0 | 8,194.6 | 0.4013 | 3,038.4 |

Valuation: explicit-period PV `$34,061.6m`; terminal PV `$51,894.1m`; equity value `$85,955.7m`; **$17.60/share**. With net borrowing zero: **$16.73**. Pre-fade ratios held: **$17.19**. Rate sensitivity: **$21.27 / $17.60 / $14.97**.

## O4 — Credit retrenchment

Losses exceed pricing, causing a multi-year contraction and later repricing. Owner-cash margin recovers from 3.0% to 10.9%.

| t | End date | Active customers, m | ARPAC/month | Growth | Revenue | Operating profit | Interest | PBT | Tax rate / tax | Common NI / margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 117.9 | 16.12 | 1.0% | 21,197.3 | 1,563.3 | 565.7 | 997.5 | 15.0% / 149.6 | 847.9 / 4.0% |
| 2 | 2028-11-15 | 115.5 | 16.44 | 0.0% | 21,197.3 | 1,278.5 | 530.4 | 748.1 | 15.0% / 112.2 | 635.9 / 3.0% |
| 3 | 2029-11-15 | 115.5 | 16.77 | 2.0% | 21,621.2 | 1,836.6 | 485.3 | 1,351.3 | 20.0% / 270.3 | 1,081.1 / 5.0% |
| 4 | 2030-11-15 | 117.8 | 17.27 | 5.0% | 22,702.3 | 2,799.1 | 440.4 | 2,358.7 | 23.0% / 542.5 | 1,816.2 / 8.0% |
| 5 | 2031-11-15 | 122.5 | 17.93 | 8.0% | 24,518.5 | 3,692.0 | 422.9 | 3,269.1 | 25.0% / 817.3 | 2,451.8 / 10.0% |
| 6 | 2032-11-15 | 127.4 | 18.79 | 9.0% | 26,725.1 | 4,407.2 | 434.5 | 3,972.7 | 26.0% / 1,032.9 | 2,939.8 / 11.0% |
| 7 | 2033-11-15 | 131.3 | 19.71 | 8.0% | 28,863.1 | 5,193.6 | 449.0 | 4,744.6 | 27.0% / 1,281.0 | 3,463.6 / 12.0% |
| 8 | 2034-11-15 | 133.9 | 20.67 | 7.0% | 30,883.6 | 5,754.1 | 465.8 | 5,288.3 | 27.0% / 1,427.8 | 3,860.4 / 12.5% |
| 9 | 2035-11-15 | 135.9 | 21.49 | 5.5% | 32,582.2 | 6,286.2 | 483.9 | 5,802.3 | 27.0% / 1,566.6 | 4,235.7 / 13.0% |
| 10 | 2036-11-15 | 137.2 | 22.29 | 4.8% | 34,146.1 | 6,583.9 | 503.0 | 6,080.8 | 27.0% / 1,641.8 | 4,439.0 / 13.0% |

| t | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending invested capital | Ending debt | DF | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 148.4 | 318.0 | — | 106.0 | 275.6 | 71.0 | 643.3 | 19,598.3 | 5,051.1 | 0.9127 | 587.2 |
| 2 | 148.4 | 318.0 | — | 53.0 | 222.6 | 57.4 | 470.7 | 19,820.9 | 5,108.5 | 0.8331 | 392.1 |
| 3 | 151.3 | 324.3 | — | 108.1 | 281.1 | 72.4 | 872.4 | 20,102.0 | 5,181.0 | 0.7604 | 663.4 |
| 4 | 158.9 | 340.5 | — | 227.0 | 408.6 | 105.3 | 1,512.9 | 20,510.6 | 5,286.3 | 0.6941 | 1,050.0 |
| 5 | 171.6 | 367.8 | — | 367.8 | 563.9 | 145.3 | 2,033.3 | 21,074.5 | 5,431.6 | 0.6335 | 1,288.1 |
| 6 | 181.7 | 400.9 | — | 481.1 | 700.2 | 180.5 | 2,420.0 | 21,774.7 | 5,612.1 | 0.5782 | 1,399.3 |
| 7 | 193.4 | 432.9 | — | 577.3 | 816.8 | 210.5 | 2,857.3 | 22,591.5 | 5,822.6 | 0.5278 | 1,508.0 |
| 8 | 203.8 | 463.3 | — | 617.7 | 877.1 | 226.1 | 3,209.4 | 23,468.6 | 6,048.7 | 0.4817 | 1,546.0 |
| 9 | 211.8 | 488.7 | — | 651.6 | 928.6 | 239.3 | 3,546.4 | 24,397.2 | 6,288.0 | 0.4397 | 1,559.3 |
| 10 | 221.9 | 512.2 | — | 682.9 | 973.2 | 250.8 | 3,716.6 | 25,370.4 | 6,538.8 | 0.4013 | 1,491.5 |

Valuation: explicit-period PV `$11,484.9m`; terminal PV `$25,474.1m`; equity value `$36,958.9m`; **$7.57/share**. With net borrowing zero: **$7.04**. Pre-fade ratios held: **$6.04**. Rate sensitivity: **$9.34 / $7.57 / $6.30**.

## O5 — Competitive erosion

Credit remains viable, but lower primacy raises funding and acquisition costs and reduces margin. Owner-cash margin declines from 9.7% to 7.3%.

| t | End date | Active customers, m | ARPAC/month | Growth | Revenue | Operating profit | Interest | PBT | Tax rate / tax | Common NI / margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 119.0 | 16.59 | 5.0% | 22,036.8 | 4,091.6 | 565.7 | 3,525.9 | 25.0% / 881.5 | 2,644.4 / 12.0% |
| 2 | 2028-11-15 | 121.4 | 17.08 | 5.0% | 23,138.6 | 4,113.1 | 541.4 | 3,571.7 | 25.5% / 910.8 | 2,660.9 / 11.5% |
| 3 | 2029-11-15 | 123.9 | 17.49 | 4.5% | 24,179.9 | 4,101.7 | 507.4 | 3,594.3 | 26.0% / 934.5 | 2,659.8 / 11.0% |
| 4 | 2030-11-15 | 126.3 | 17.84 | 4.0% | 25,147.0 | 4,061.8 | 469.4 | 3,592.4 | 26.5% / 952.0 | 2,640.4 / 10.5% |
| 5 | 2031-11-15 | 128.2 | 18.19 | 3.5% | 26,027.2 | 4,020.6 | 455.2 | 3,565.4 | 27.0% / 962.6 | 2,602.7 / 10.0% |
| 6 | 2032-11-15 | 129.5 | 18.58 | 3.2% | 26,860.1 | 3,987.7 | 468.1 | 3,519.6 | 27.5% / 967.9 | 2,551.7 / 9.5% |
| 7 | 2033-11-15 | 130.8 | 18.99 | 3.2% | 27,719.6 | 4,021.8 | 479.8 | 3,541.9 | 28.0% / 991.7 | 2,550.2 / 9.2% |
| 8 | 2034-11-15 | 132.1 | 19.46 | 3.5% | 28,689.8 | 4,077.7 | 491.4 | 3,586.2 | 28.0% / 1,004.1 | 2,582.1 / 9.0% |
| 9 | 2035-11-15 | 133.4 | 20.04 | 4.0% | 29,837.4 | 4,233.2 | 503.5 | 3,729.7 | 28.0% / 1,044.3 | 2,685.4 / 9.0% |
| 10 | 2036-11-15 | 134.8 | 20.73 | 4.5% | 31,180.0 | 4,414.2 | 516.7 | 3,897.5 | 28.0% / 1,091.3 | 2,806.2 / 9.0% |

| t | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending invested capital | Ending debt | DF | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 154.3 | 396.7 | — | 440.7 | 683.1 | 176.1 | 2,137.3 | 20,005.9 | 5,156.2 | 0.9127 | 1,950.8 |
| 2 | 162.0 | 416.5 | — | 462.8 | 717.3 | 184.9 | 2,128.5 | 20,723.2 | 5,341.1 | 0.8331 | 1,773.3 |
| 3 | 169.3 | 435.2 | — | 435.2 | 701.2 | 180.7 | 2,139.3 | 21,424.4 | 5,521.8 | 0.7604 | 1,626.7 |
| 4 | 176.0 | 452.6 | — | 377.2 | 653.8 | 168.5 | 2,155.1 | 22,078.2 | 5,690.3 | 0.6941 | 1,495.8 |
| 5 | 182.2 | 468.5 | — | 338.4 | 624.7 | 161.0 | 2,139.1 | 22,702.9 | 5,851.3 | 0.6335 | 1,355.1 |
| 6 | 182.6 | 429.8 | — | 322.3 | 569.4 | 146.8 | 2,129.0 | 23,272.3 | 5,998.1 | 0.5782 | 1,231.0 |
| 7 | 185.7 | 415.8 | — | 332.6 | 562.7 | 145.0 | 2,132.5 | 23,835.0 | 6,143.1 | 0.5278 | 1,125.5 |
| 8 | 189.4 | 430.3 | — | 344.3 | 585.3 | 150.8 | 2,147.7 | 24,420.3 | 6,293.9 | 0.4817 | 1,034.5 |
| 9 | 193.9 | 447.6 | — | 387.9 | 641.5 | 165.3 | 2,209.2 | 25,061.8 | 6,459.3 | 0.4397 | 971.3 |
| 10 | 202.7 | 467.7 | — | 467.7 | 732.7 | 188.8 | 2,262.3 | 25,794.5 | 6,648.1 | 0.4013 | 907.9 |

Valuation: explicit-period PV `$13,471.9m`; terminal PV `$15,506.1m`; equity value `$28,978.0m`; **$5.93/share**. With net borrowing zero: **$5.45**. Pre-fade ratios held: **$6.45**. Rate sensitivity: **$7.05 / $5.93 / $5.13**.

## O6 — Capital failure

This is valued on the resolution mechanism rather than a going-concern terminal value.

| Event item | Amount |
|---|---:|
| Event timing | 0.5 years |
| Pre-event revenue | 10,493.7 |
| Common net loss | (6,000.0) |
| D&A | 73.5 |
| Capex | (157.4) |
| Other reinvestment/book contraction | +2,000.0 |
| Debt repayment from contraction | (493.8) |
| Owner cash/funding shortfall | (4,577.8) |
| Common recovery | 0 |
| Unfloored value/share | **($0.89)** |
| Unfloored value/share, net borrowing zero | **($0.80)** |
| Reported value after common-equity floor | **$0.00** |

The `$6.0bn` loss is not a forecasted credit charge. It is the central path within O6 that exhausts the disclosed `$3.6bn` regulated surplus plus `$2.1bn` holding-company liquidity. Limited liability binds, so common equity is reported at zero.

## Terminal economics

Terminal cash is period 11, one year after period 10, and terminal value is `OCF11 / (r−g)` at the end of period 10.

| Outcome | Terminal revenue | NI margin | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 78,377.9 | 22.5% | 509.5 | 1,410.8 | — | 2,743.2 | 3,644.6 | 939.3 | 14,929.8 | 56,322.4 |
| O2 | 62,513.1 | 21.6% | 406.3 | 1,062.7 | — | 1,562.8 | 2,219.2 | 572.0 | 11,855.6 | 43,609.2 |
| O3 | 46,411.1 | 19.0% | 301.7 | 696.2 | — | 928.2 | 1,322.7 | 340.9 | 7,836.3 | 33,117.7 |
| O4 | 35,341.2 | 13.0% | 229.7 | 530.1 | — | 706.8 | 1,007.2 | 259.6 | 3,846.7 | 26,377.6 |
| O5 | 32,271.3 | 9.0% | 209.8 | 484.1 | — | 484.1 | 758.4 | 195.5 | 2,341.5 | 26,552.9 |

| Outcome | Terminal reinvestment rate | `g / reinvestment rate` | Incremental NI / incremental invested capital | Named moat supporting return above `r` |
|---|---:|---:|---:|---|
| O1 | 20.7% | 16.9% | 16.4% | Direct-deposit funding advantage, branchless cost advantage, brand preference, and proprietary repayment data all persist beyond year 10 in O1 |
| O2 | 16.4% | 21.3% | 20.6% | The same outcome-dependent funding, cost, brand, and data barriers are successfully installed in Mexico and Colombia |
| O3 | 15.0% | 23.3% | 22.5% | Brazil’s installed deposit franchise, branchless operating system, customer preference, and longitudinal credit data persist; international capital use is curtailed |
| O4 | 21.9% | 16.0% | 15.4% | The credit shock damages near-term returns but does not destroy the funding/cost/data barriers; otherwise the path moves into O5 or O6 |
| O5 | 26.1% | 13.4% | 13.0% | Brand and funding advantages erode, but branchless cost architecture and existing regulatory standing survive |

These returns exceed `r=9.56%`, so they depend on the named outcome-dependent moats remaining effective. Erosion through deposit repricing, rival imitation, open-data commoditization, service failure, regulatory price control, or credit-model failure invalidates the corresponding terminal return.

## Valuation summary

| Outcome | PV, years 1–10 | PV, terminal | Equity value | Per share | Per share, no net borrowing | Pre-fade-ratio sensitivity | Rate −100 bp | Rate +100 bp |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 48,849.7 | 98,869.1 | 147,718.8 | 30.24 | 27.91 | 25.96 | 37.14 | 25.33 |
| O2 | 43,563.7 | 78,510.9 | 122,074.6 | 24.99 | 23.50 | 22.69 | 30.50 | 21.06 |
| O3 | 34,061.6 | 51,894.1 | 85,955.7 | 17.60 | 16.73 | 17.19 | 21.27 | 14.97 |
| O4 | 11,484.9 | 25,474.1 | 36,958.9 | 7.57 | 7.04 | 6.04 | 9.34 | 6.30 |
| O5 | 13,471.9 | 15,506.1 | 28,978.0 | 5.93 | 5.45 | 6.45 | 7.05 | 5.13 |
| O6 | — | — | Floor binds | 0.00 | 0.00 | N/A | N/A | N/A |
| **Probability-weighted** |  |  |  | **18.09** | **17.03** |  |  |  |

No model-stage finding contradicted an outcome or required changing its probability. The model does change the weigh-stage financing convention: the weigh stage used zero parent borrowing for preliminary economics, whereas the required model policy applies `L×net investment`. The zero-net-borrowing column preserves the direct comparison.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Global platform | 0.08 | $30.24 |
| O2 | LatAm replication | 0.27 | $24.99 |
| O3 | Brazil compounder | 0.42 | $17.60 |
| O4 | Credit retrenchment | 0.14 | $7.57 |
| O5 | Competitive erosion | 0.08 | $5.93 |
| O6 | Capital failure | 0.01 | $0.00 |
| **Weighted** | **Scenario value** | **1.00** | **$18.09** |