Constants — `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield, observed November 13, 2026 ([Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), row “11/13/2026,” 10-year column) `+ 4.41%` Damodaran implied U.S. ERP, trailing-12-month adjusted payout, November 1, 2026 ([Damodaran Online, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), ERP update); valuation date November 15, 2026; diluted Class A shares `545.378090m`; excess assets `$350.921m`; `L = $2,193.480m carrying debt / $1,964.221m operating invested capital = 111.6718%`; schedules are USD millions except per-share amounts, percentages, and consumer volume in USD billions.

# DraftKings Inc. (NASDAQ: DKNG) — Model stage

## Material model-stage finding

The explicit terminal calculation changes O5 Regulatory Collision’s owner-cash margin from the weigh-stage sizing of 2.2% to **0.67%**. The difference comes from replacing the temporary NOL tax shield with a 27% steady-state tax rate and requiring enough terminal reinvestment to grow the rolled operating balance sheet. O5’s unfloored equity value is consequently negative and its reported common-equity value is `$0`.

O1–O4 also move modestly from the weigh-stage terminal margins because this model applies the required mechanical net-borrowing share and balance-sheet-funded terminal reinvestment. Outcomes and probabilities are otherwise unchanged.

## Rate, opening balance sheet, and baseline

The hurdle was calculated without intermediate rounding:

\[
0.0515+0.0441=\mathbf{0.0956}
\]

No market quote, consensus estimate, analyst target, or reverse DCF enters the calculation.

### Operating invested capital and financing share

| Calculation | USDm |
|---|---:|
| Total assets | 4,611.396 |
| Less excess cash | (350.921) |
| Less restricted cash | (11.402) |
| Less equity-method investments | (46.572) |
| Operating assets | **4,202.501** |
| Total liabilities | 4,431.760 |
| Less debt carrying value | (2,193.480) |
| Non-debt operating liabilities | **2,238.280** |
| Operating invested capital | **1,964.221** |
| Debt / invested capital, `L` | **111.6718%** |

These are derived from DraftKings’ September 30, 2026 balance sheet. Customer cash of `$557.020m` funds 54.09% of `$1,029.824m` liabilities to users; the net `$472.804m` customer liability remains operating financing, not debt. [DraftKings Q3 2026 Form 10-Q, condensed balance sheet and “Current and Long-term Liabilities”](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

`L` exceeds 100% because negative operating working capital and accumulated losses make net operating invested capital smaller than debt. The policy’s formula is applied without a cap. Period borrowing therefore equals `111.6718% × net investment`, including debt repayment when net investment is negative. This keeps debt/invested capital mechanically constant; it should not be interpreted as evidence that lenders would advance more than each dollar of gross assets indefinitely.

### Research baseline carried into the model

| TTM through September 30, 2026 | USDm |
|---|---:|
| Revenue | 6,407.567 |
| Net income attributable to common | (378.834) |
| D&A | 303.385 |
| PPE capex | 59.387 |
| Capitalized software and licenses | 156.863 |
| Core working-capital investment | (169.226) |
| Other identified acquisition reinvestment | 16.381 |
| Net borrowing | 381.419 |
| Owner cash before borrowing | **(138.854)** |
| Owner cash after borrowing | **242.565** |

SBC remains an operating expense and is never added back.

### Common discount schedule

| Period | End date | Cumulative factor | Discount factor |
|---:|---|---:|---:|
| 1 | 2027-11-15 | 1.095600000 | 0.912741877 |
| 2 | 2028-11-15 | 1.200339360 | 0.833097733 |
| 3 | 2029-11-15 | 1.315091803 | 0.760403188 |
| 4 | 2030-11-15 | 1.440814579 | 0.694051833 |
| 5 | 2031-11-15 | 1.578556453 | 0.633490173 |
| 6 | 2032-11-15 | 1.729466450 | 0.578213009 |
| 7 | 2033-11-15 | 1.894803442 | 0.527759227 |
| 8 | 2034-11-15 | 2.075946652 | 0.481707947 |
| 9 | 2035-11-15 | 2.274407151 | 0.439675016 |
| 10 | 2036-11-15 | 2.491840475 | 0.401309799 |

## Period-one construction and comparisons

Period 1 covers only November 15, 2026 through November 15, 2027. The guidance reference comprises 46/92 of implied Q4 2026 plus 319/365 of management’s 2027 guidance:

- Revenue: `$7,389.5m–$7,839.1m`; midpoint `$7,614.3m`.
- Adjusted EBITDA: `$803.9m–$1,028.7m`; midpoint `$916.3m`, or 12.03% of midpoint revenue.
- Prediction revenue target overlapping period 1: `$568.1m–$655.5m`; midpoint `$611.8m`.

Management’s source ranges are 2026 revenue `$6.35bn–$6.55bn`, adjusted EBITDA `$175m–$275m`, and 2027 revenue `$7.35bn–$7.75bn`, adjusted EBITDA `$800m–$1.0bn`, core adjusted EBITDA `$1.15bn–$1.25bn`, and prediction revenue `$650m–$750m`. [DraftKings, “DraftKings Reports Third Quarter Revenue Growth of 16%,” November 5, 2026, guidance](https://ir.aboutdraftkings.com/news/news-details/2026/DraftKings-Reports-Third-Quarter-Revenue-Growth-of-16/).

The annualized Q3 reference is revenue `$5,316.3m`, adjusted EBITDA `$(1,267.6)m` or `(23.84%)`, normalized PPE capex `$73.0m`, D&A `$309.5m`, and tax expense `$29.1m`. Normalized capex removes the `$25.5m` related-party aircraft purchase. [Q3 Form 10-Q, cash flows, adjusted-EBITDA reconciliation, and Note “Related-Party Transactions—Aircraft”](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm); [Q2 Form 10-Q, cash flows and D&A reconciliation](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000029/dkng-20260630.htm).

### O1 Hybrid Coexistence — period 1

| Metric | Model | Guidance | Q3 annualized, normalized | Period-one management target |
|---|---:|---:|---:|---:|
| Revenue | 7,614.7 | 7,389.5–7,839.1 | 5,316.3 | Prediction revenue 568.1–655.5 |
| Pre-SBC EBITDA margin | 12.00% | 12.03% midpoint | (23.84%) | EBITDA midpoint 916.3 |
| PPE capex | 60.9 | Not given | 73.0 | Not given |
| D&A | 342.7 | Not given | 309.5 | Not given |
| Tax expense | 7.3 | Not given | 29.1 on a loss | 27% non-GAAP normalized rate |

### O2 Core Retrenchment — period 1

| Metric | Model | Guidance | Q3 annualized, normalized | Period-one management target |
|---|---:|---:|---:|---:|
| Revenue | 7,614.7 | 7,389.5–7,839.1 | 5,316.3 | Prediction revenue 568.1–655.5 |
| Pre-SBC EBITDA margin | 12.00% | 12.03% midpoint | (23.84%) | EBITDA midpoint 916.3 |
| PPE capex | 60.9 | Not given | 73.0 | Not given |
| D&A | 342.7 | Not given | 309.5 | Not given |
| Tax expense | 7.3 | Not given | 29.1 on a loss | 27% normalized rate |

### O3 Exchange Breakout — period 1

| Metric | Model | Guidance | Q3 annualized, normalized | Period-one management target |
|---|---:|---:|---:|---:|
| Revenue | 7,839.1 | 7,389.5–7,839.1 | 5,316.3 | Prediction revenue 568.1–655.5 |
| Pre-SBC EBITDA margin | 13.50% | 12.03% midpoint | (23.84%) | EBITDA midpoint 916.3 |
| PPE capex | 70.6 | Not given | 73.0 | Not given |
| D&A | 352.8 | Not given | 309.5 | Not given |
| Tax expense | 13.9 | Not given | 29.1 on a loss | 27% normalized rate |

### O4 Competitive Squeeze — period 1

| Metric | Model | Guidance | Q3 annualized, normalized | Period-one management target |
|---|---:|---:|---:|---:|
| Revenue | 7,389.5 | 7,389.5–7,839.1 | 5,316.3 | Prediction revenue 568.1–655.5 |
| Pre-SBC EBITDA margin | 8.00% | 12.03% midpoint | (23.84%) | EBITDA midpoint 916.3 |
| PPE capex | 59.1 | Not given | 73.0 | Not given |
| D&A | 354.7 | Not given | 309.5 | Not given |
| Tax expense | — | Not given | 29.1 on a loss | 27% normalized rate |

### O5 Regulatory Collision — period 1

| Metric | Model | Guidance | Q3 annualized, normalized | Period-one management target |
|---|---:|---:|---:|---:|
| Revenue | 6,700.0 | 7,389.5–7,839.1 | 5,316.3 | Target superseded by assumed access impairment |
| Pre-SBC EBITDA margin | 3.00% | 12.03% midpoint | (23.84%) | Target superseded |
| PPE capex | 53.6 | Not given | 73.0 | Not given |
| D&A | 335.0 | Not given | 309.5 | Not given |
| Tax expense | — | Not given | 29.1 on a loss | NOL shields loss |

### O6 Capital Restructuring — period 1

| Metric | Model | Guidance | Q3 annualized, normalized | Period-one management target |
|---|---:|---:|---:|---:|
| Revenue | 6,500.0 | 7,389.5–7,839.1 | 5,316.3 | Target superseded by combined shock |
| Pre-SBC EBITDA margin | — | 12.03% midpoint | (23.84%) | Target superseded |
| PPE capex | 39.0 | Not given | 73.0 | Not given |
| D&A | 325.0 | Not given | 309.5 | Not given |
| Tax expense | — | Not given | 29.1 on a loss | NOL shields loss |

### Required variance explanations

- Every selected revenue figure is more than 10% above Q3’s annualized run rate because Q3 is seasonally weak and contains the concentrated prediction launch. Management’s 2027 guidance, rather than four times Q3, is the better period-one anchor.
- O3 revenue is 2.95% above the guidance midpoint because the outcome assumes prediction-market access and economics reach the high end immediately; it equals the constructed guidance ceiling rather than exceeding it.
- O5 and O6 revenue are more than 10% below management’s period-one midpoint because their defining mechanisms invalidate current guidance: access impairment in O5 and a combined operating/refinancing shock in O6.
- O3’s margin is 12% above the management midpoint because its mechanism assumes faster prediction revenue and captured exchange economics. O4–O6 are materially below the target because their mechanisms require continued promotion, remediation, or operating deleverage.
- PPE capex is below the normalized Q3 rate in most outcomes because Q3’s reported run rate contained the aircraft purchase and even the residual normalized quarter remained above DraftKings’ 2021–2025 PPE intensity of 0.2%–1.5%.
- O1–O4 D&A is more than 10% above the latest-quarter run rate because period-one revenue is substantially higher and the model continues amortization of acquired technology, customer relationships, and capitalized software.
- Q3 tax expense was recorded despite a pre-tax loss and therefore supplies no usable positive effective rate. Period-one tax uses the NOL limitation calculation; steady state uses 27%, the company’s Q3 non-GAAP normalized rate. DraftKings had `$4.3bn` federal and `$4.4bn` state NOL carryforwards at December 31, 2025. [2025 Form 10-K, Note “Income Taxes,” deferred-tax and NOL tables](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm).

### Cash between September 30 and November 15

All modeled receipts begin on November 15, 2026. Revenue and earnings implied for October 1–November 15 are excluded from period 1. Because no November 15 balance sheet exists, undisclosed cash generation or burn during that interval is not estimated into debt, invested capital, or the research-stage `$350.921m` excess-asset amount. This prevents past cash flow from entering the DCF as a future receipt, but leaves a limitation: actual interim net burn would reduce excess assets dollar-for-dollar, while net generation would increase them.

## Assumption register

| ID | Definition, units and period | Values and outcomes | Evidence and uncertainty |
|---|---|---|---|
| A1 | Product revenue, USDm, P1–P10 | Outcome tables below | P1 anchored to company guidance. Sports revenue equals consumer volume × NRM; predictions equal consumer volume × captured take; iGaming and Other use explicit annual growth. Sports, iGaming and Other are revenue products within DraftKings’ single reportable segment. |
| A2 | Pre-SBC EBITDA margin | O1 12.0%→26.0%; O2 12.0%→25.5%; O3 13.5%→31.5%; O4 8.0%→16.5%; O5 3.0%→10.5% | Company targets at least 30% long-term adjusted EBITDA, but that excludes SBC and other adjustments. Model margins remain below that target except O3’s 31.5% pre-SBC endpoint. [Investor Day, slides 63–64](https://s21.q4cdn.com/869500724/files/doc_presentations/2026/03/DraftKings-2026-Investor-Day-Final.pdf). |
| A3 | SBC expense as % revenue | P1 4.8%–5.5%; terminal 2.5%–3.5% | History fell from 52.72% in 2021 to 5.60% in 2025 and 5.26% TTM. SBC remains in earnings and owner cash. Further fade is a judgment. |
| A4 | D&A, PPE, software/licenses, WC and other reinvestment | Detailed schedules below | Anchored to 2021–2025 history and TTM: D&A 4.55%–9.35%, PPE 0.21%–1.45%, software/licenses about 2%–2.5%, and volatile WC. “Other” represents deposits, regulatory/market-making capital and other operating assets; the terminal amount balances invested-capital growth. |
| A5 | Tax | `$4.3bn` opening federal NOL; NOL offsets 80% of positive PBT; residual and steady-state tax 27% | Filing facts for NOLs and Q3 normalized rate; timing and state utilization remain uncertain. Remaining NOL after P10 is ignored in terminal value, conservatively. |
| A6 | Financing | `L=111.6718%` of net investment, O1–O5; O6 financing stops at restructuring | Existing term loans bore 5.54% and 5.67%; `$738.1m` revolver availability; zero-coupon notes mature March 15, 2028. Interest rises as the notes are refinanced. [Q3 10-Q, “Current and Long-term Liabilities”](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). |
| A7 | Interest on opening debt | O1–O4: 3.25%, 4.50%, 5.80%, then 5.60%; O5: 4.0%→8.5%→6.0% | First two years reflect the zero-coupon notes and subsequent refinancing; O5 adds distress pricing within the filed SOFR-plus facility structure. Refinancing terms are judgments. |
| A8 | Customer funds | Reserve asset 54.09% of user liability; net liability rolls with revenue | The matching asset is netted against the operating liability and not treated as debt or excess cash. |
| A9 | Terminal growth | O1 3.0%; O2 2.5%; O3 3.5%; O4 2.0%; O5 1.0% | All are below the approximately 4% nominal longer-run economy implied by the Federal Reserve’s 2.0% real GDP and 2.0% inflation medians. [September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). |
| A10 | Terminal investment | `g × P10 invested capital`; terminal “other” reinvestment is the balancing amount | Ensures operating assets, not merely earnings, fund terminal growth. |
| A11 | Excess assets and shares | `$350.921m`; `545.378090m` shares, held constant | Research-stage filing-derived amounts. No buybacks, option proceeds, or quote-based treasury-stock method. Excess cash earns no forecast income. |
| A12 | O6 event | Restructuring on March 15, 2028; old-common recovery zero | Labeled judgment tied to the notes’ maturity. P2 includes only four months of the annual impairment path. |

## O1 — Hybrid Coexistence

Patchwork legal access allows predictions to grow alongside sportsbook and iGaming. Period-10 revenue is `$14.5bn`; prediction revenue is `$2.25bn`, while core sportsbook volume reaches `$94.5bn`.

### Revenue drivers

| P | End | Sportsbook rev | Volume | NRM | Prediction rev | Volume | Take | iGaming | Other | Total |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 4,382.9 | 60.9 | 7.20% | 611.8 | 11.1 | 5.50% | 2,200.0 | 420.0 | 7,614.7 |
| 2 | 2028-11-15 | 4,655.2 | 64.2 | 7.25% | 900.0 | 15.8 | 5.70% | 2,508.0 | 436.8 | 8,500.0 |
| 3 | 2029-11-15 | 4,986.8 | 68.3 | 7.30% | 1,150.0 | 19.8 | 5.80% | 2,809.0 | 454.3 | 9,400.0 |
| 4 | 2030-11-15 | 5,237.7 | 71.3 | 7.35% | 1,350.0 | 22.9 | 5.90% | 3,089.9 | 472.4 | 10,150.0 |
| 5 | 2031-11-15 | 5,543.1 | 74.9 | 7.40% | 1,500.0 | 25.0 | 6.00% | 3,367.9 | 489.0 | 10,900.0 |
| 6 | 2032-11-15 | 5,856.5 | 78.6 | 7.45% | 1,650.0 | 27.0 | 6.10% | 3,637.4 | 506.1 | 11,650.0 |
| 7 | 2033-11-15 | 6,186.7 | 82.5 | 7.50% | 1,800.0 | 29.0 | 6.20% | 3,892.0 | 521.3 | 12,400.0 |
| 8 | 2034-11-15 | 6,537.6 | 86.6 | 7.55% | 1,950.0 | 31.0 | 6.30% | 4,125.5 | 536.9 | 13,150.0 |
| 9 | 2035-11-15 | 6,917.9 | 91.0 | 7.60% | 2,100.0 | 32.8 | 6.40% | 4,331.8 | 550.3 | 13,900.0 |
| 10 | 2036-11-15 | 7,180.8 | 94.5 | 7.60% | 2,250.0 | 34.6 | 6.50% | 4,505.1 | 564.1 | 14,500.0 |

### Income statement and owner cash

| P | Revenue | Pre-SBC EBITDA | SBC | EBITDA | D&A | EBIT | Interest | Tax | Common NI | PPE | WC | Software | Other | Borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,614.7 | 913.8 | 365.5 | 548.3 | 342.7 | 205.6 | 71.3 | 7.3 | 127.1 | 60.9 | 38.1 | 175.1 | 30.5 | (42.5) | 122.6 |
| 2 | 8,500.0 | 1,275.0 | 382.5 | 892.5 | 357.0 | 535.5 | 96.8 | 23.7 | 415.0 | 68.0 | 42.5 | 195.5 | 34.0 | (19.0) | 413.0 |
| 3 | 9,400.0 | 1,692.0 | 394.8 | 1,297.2 | 376.0 | 921.2 | 123.7 | 43.1 | 754.5 | 75.2 | 47.0 | 216.2 | 37.6 | — | 754.5 |
| 4 | 10,150.0 | 2,030.0 | 385.7 | 1,644.3 | 385.7 | 1,258.6 | 122.6 | 61.3 | 1,074.7 | 81.2 | 50.8 | 233.5 | 35.5 | 17.0 | 1,076.4 |
| 5 | 10,900.0 | 2,398.0 | 381.5 | 2,016.5 | 403.3 | 1,613.2 | 122.5 | 80.5 | 1,410.2 | 81.8 | 54.5 | 245.3 | 38.2 | 18.3 | 1,412.1 |
| 6 | 11,650.0 | 2,679.5 | 372.8 | 2,306.7 | 419.4 | 1,887.3 | 122.4 | 178.9 | 1,585.9 | 87.4 | 58.3 | 262.1 | 35.0 | 26.0 | 1,588.6 |
| 7 | 12,400.0 | 2,976.0 | 372.0 | 2,604.0 | 434.0 | 2,170.0 | 122.8 | 552.7 | 1,494.4 | 86.8 | 62.0 | 272.8 | 37.2 | 27.7 | 1,497.3 |
| 8 | 13,150.0 | 3,287.5 | 368.2 | 2,919.3 | 460.3 | 2,459.1 | 124.4 | 630.4 | 1,704.3 | 92.1 | 65.8 | 289.3 | 39.5 | 29.4 | 1,707.4 |
| 9 | 13,900.0 | 3,544.5 | 361.4 | 3,183.1 | 486.5 | 2,696.6 | 126.0 | 694.1 | 1,876.5 | 97.3 | 69.5 | 305.8 | 41.7 | 31.0 | 1,879.8 |
| 10 | 14,500.0 | 3,770.0 | 362.5 | 3,407.5 | 507.5 | 2,900.0 | 127.8 | 748.5 | 2,023.7 | 101.5 | 72.5 | 319.0 | 43.5 | 32.4 | 2,027.1 |

### Operating balance sheet

| P | Opening IC | Net investment | Ending IC | Operating cash | Core WC | User-net liability | Productive capital | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,964.2 | (38.1) | 1,926.1 | 750.0 | (509.8) | (561.9) | 2,247.9 | 2,151.0 |
| 2 | 1,926.1 | (17.0) | 1,909.1 | 750.0 | (402.0) | (627.2) | 2,188.4 | 2,132.0 |
| 3 | 1,909.1 | — | 1,909.1 | 750.0 | (288.6) | (693.6) | 2,141.4 | 2,132.0 |
| 4 | 1,909.1 | 15.2 | 1,924.4 | 750.0 | (182.5) | (749.0) | 2,105.8 | 2,149.0 |
| 5 | 1,924.4 | 16.4 | 1,940.7 | 750.0 | (72.7) | (804.3) | 2,067.7 | 2,167.2 |
| 6 | 1,940.7 | 23.3 | 1,964.0 | 750.0 | 40.9 | (859.6) | 2,032.7 | 2,193.3 |
| 7 | 1,964.0 | 24.8 | 1,988.8 | 750.0 | 158.3 | (915.0) | 1,995.5 | 2,221.0 |
| 8 | 1,988.8 | 26.3 | 2,015.1 | 750.0 | 279.4 | (970.3) | 1,956.1 | 2,250.3 |
| 9 | 2,015.1 | 27.8 | 2,042.9 | 750.0 | 404.2 | (1,025.7) | 1,914.4 | 2,281.4 |
| 10 | 2,042.9 | 29.0 | 2,071.9 | 750.0 | 521.0 | (1,069.9) | 1,870.9 | 2,313.8 |

Terminal owner cash is:

\[
2{,}085.9+522.7-104.5-74.7-328.6-77.1+69.4
=\mathbf{2{,}093.2}
\]

or 14.02% of terminal revenue.

| Terminal item | Value |
|---|---:|
| Revenue | 14,935.0 |
| Growth | 3.00% |
| Pre-SBC EBITDA margin | 26.00% |
| D&A / PPE / WC | 522.7 / 104.5 / 74.7 |
| Software / other reinvestment | 328.6 / 77.1 |
| Net investment | 62.2 |
| Reinvestment rate | 2.85% of NOPAT |
| `g / reinvestment rate` | 105.24% |
| NOPAT / opening terminal IC | 105.24% |

The return exceeds `r`. Its named beyond-period-10 supports are the research-stage **existing state licenses**, **national fixed-cost platform scale**, and **first-party wagering/fraud data** moats. The exceptionally high accounting return also reflects expensed customer acquisition and R&D plus negative customer working capital; it is not a cohort-level economic ROIC.

Valuation:

| Measure | Value |
|---|---:|
| PV periods 1–10 | 6,842.6 |
| Terminal value at P10 | 31,908.2 |
| PV terminal value | 12,805.1 |
| Excess assets | 350.9 |
| Equity value | 19,998.6 |
| Per share | **$36.67** |
| Per share, net borrowing set to zero | **$35.87** |
| `r − 100bp` / `r + 100bp` | $44.30 / $31.10 |
| P6 ratios held into terminal | $31.98 |

## O2 — Core Retrenchment

Sports prediction revenue contracts to zero, while licensed sportsbook and iGaming absorb retained customers and marketing is cut.

### Revenue drivers

| P | End | Sportsbook rev | Volume | NRM | Prediction rev | Volume | Take | iGaming | Other | Total |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 4,382.9 | 60.9 | 7.20% | 611.8 | 11.1 | 5.50% | 2,200.0 | 420.0 | 7,614.7 |
| 2 | 2028-11-15 | 4,753.4 | 65.6 | 7.25% | 300.0 | 5.5 | 5.50% | 2,464.0 | 432.6 | 7,950.0 |
| 3 | 2029-11-15 | 5,094.0 | 69.8 | 7.30% | 50.0 | 1.0 | 5.00% | 2,710.4 | 445.6 | 8,300.0 |
| 4 | 2030-11-15 | 5,256.7 | 71.5 | 7.35% | 30.0 | 0.6 | 5.00% | 2,954.3 | 458.9 | 8,700.0 |
| 5 | 2031-11-15 | 5,466.6 | 73.9 | 7.40% | 20.0 | 0.4 | 5.00% | 3,190.7 | 472.7 | 9,150.0 |
| 6 | 2032-11-15 | 5,734.1 | 77.0 | 7.45% | 15.0 | 0.3 | 5.00% | 3,414.0 | 486.9 | 9,650.0 |
| 7 | 2033-11-15 | 6,022.1 | 80.3 | 7.50% | 10.0 | 0.2 | 5.00% | 3,618.9 | 499.1 | 10,150.0 |
| 8 | 2034-11-15 | 6,333.6 | 84.4 | 7.50% | 5.0 | 0.1 | 5.00% | 3,799.8 | 511.5 | 10,650.0 |
| 9 | 2035-11-15 | 6,676.4 | 89.0 | 7.50% | — | — | 5.00% | 3,951.8 | 521.8 | 11,150.0 |
| 10 | 2036-11-15 | 6,897.4 | 92.0 | 7.50% | — | — | 5.00% | 4,070.4 | 532.2 | 11,500.0 |

### Income statement and owner cash

| P | Revenue | Pre-SBC EBITDA | SBC | EBITDA | D&A | EBIT | Interest | Tax | Common NI | PPE | WC | Software | Other | Borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,614.7 | 913.8 | 365.5 | 548.3 | 342.7 | 205.6 | 71.3 | 7.3 | 127.1 | 60.9 | 30.5 | 175.1 | 30.5 | (51.0) | 121.7 |
| 2 | 7,950.0 | 1,113.0 | 357.8 | 755.3 | 349.8 | 405.5 | 96.4 | 16.7 | 292.4 | 59.6 | 31.8 | 174.9 | 23.9 | (66.6) | 285.4 |
| 3 | 8,300.0 | 1,494.0 | 348.6 | 1,145.4 | 348.6 | 796.8 | 120.4 | 36.5 | 639.9 | 58.1 | 33.2 | 174.3 | 20.8 | (69.5) | 632.6 |
| 4 | 8,700.0 | 1,783.5 | 330.6 | 1,452.9 | 348.0 | 1,104.9 | 115.4 | 53.4 | 936.1 | 60.9 | 34.8 | 182.7 | 21.8 | (53.4) | 930.5 |
| 5 | 9,150.0 | 2,013.0 | 320.3 | 1,692.8 | 356.9 | 1,335.9 | 111.3 | 66.1 | 1,158.5 | 59.5 | 36.6 | 187.6 | 18.3 | (61.3) | 1,152.0 |
| 6 | 9,650.0 | 2,219.5 | 308.8 | 1,910.7 | 366.7 | 1,544.0 | 106.9 | 77.6 | 1,359.5 | 62.7 | 38.6 | 197.8 | 19.3 | (53.9) | 1,353.9 |
| 7 | 10,150.0 | 2,436.0 | 304.5 | 2,131.5 | 375.6 | 1,756.0 | 102.9 | 315.9 | 1,337.2 | 60.9 | 40.6 | 203.0 | 20.3 | (56.7) | 1,331.3 |
| 8 | 10,650.0 | 2,630.6 | 298.2 | 2,332.4 | 394.1 | 1,938.3 | 99.7 | 496.4 | 1,342.1 | 63.9 | 42.6 | 213.0 | 21.3 | (59.5) | 1,335.9 |
| 9 | 11,150.0 | 2,809.8 | 289.9 | 2,519.9 | 412.6 | 2,107.4 | 96.4 | 543.0 | 1,468.0 | 66.9 | 44.6 | 223.0 | 22.3 | (62.3) | 1,461.5 |
| 10 | 11,500.0 | 2,932.5 | 287.5 | 2,645.0 | 425.5 | 2,219.5 | 92.9 | 574.2 | 1,552.4 | 69.0 | 46.0 | 230.0 | 23.0 | (64.2) | 1,545.7 |

### Operating balance sheet

| P | Opening IC | Net investment | Ending IC | Operating cash | Core WC | User-net liability | Productive capital | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,964.2 | (45.7) | 1,918.5 | 750.0 | (517.5) | (561.9) | 2,247.9 | 2,142.5 |
| 2 | 1,918.5 | (59.6) | 1,858.9 | 750.0 | (460.9) | (586.6) | 2,156.4 | 2,075.9 |
| 3 | 1,858.9 | (62.3) | 1,796.7 | 750.0 | (401.9) | (612.4) | 2,061.0 | 2,006.4 |
| 4 | 1,796.7 | (47.9) | 1,748.8 | 750.0 | (337.6) | (642.0) | 1,978.3 | 1,952.9 |
| 5 | 1,748.8 | (54.9) | 1,693.9 | 750.0 | (267.8) | (675.2) | 1,886.8 | 1,891.6 |
| 6 | 1,693.9 | (48.3) | 1,645.7 | 750.0 | (192.3) | (712.1) | 1,800.0 | 1,837.7 |
| 7 | 1,645.7 | (50.8) | 1,594.9 | 750.0 | (114.8) | (749.0) | 1,708.6 | 1,781.1 |
| 8 | 1,594.9 | (53.3) | 1,541.7 | 750.0 | (35.3) | (785.8) | 1,612.8 | 1,721.6 |
| 9 | 1,541.7 | (55.8) | 1,485.9 | 750.0 | 46.2 | (822.7) | 1,512.4 | 1,659.3 |
| 10 | 1,485.9 | (57.5) | 1,428.4 | 750.0 | 118.0 | (848.6) | 1,408.9 | 1,595.1 |

Terminal bridge:

\[
1{,}595.5+436.1-70.7-47.2-235.8-118.2+39.9
=\mathbf{1{,}599.7}
\]

or 13.57% of terminal revenue.

| Terminal item | Value |
|---|---:|
| Revenue / growth | 11,787.5 / 2.50% |
| Pre-SBC EBITDA margin | 25.50% |
| Net investment | 35.7 |
| Reinvestment rate | 2.15% |
| Implied and balance-sheet RONIC | 116.27% |
| Per share | **$27.58** |
| No-borrow per share | **$27.49** |
| `r − 100bp` / `r + 100bp` | $32.80 / $23.68 |
| P6-ratios sensitivity | $24.51 |

PV periods 1–10 is `$5,597.4m`; terminal value is `$22,658.6m`, with PV `$9,093.1m`; equity is `$15,041.4m`.

The licenses, platform-scale and proprietary-data moats remain beyond period 10 in this outcome. As in O1, balance-sheet RONIC is inflated by expensed acquisition/R&D and negative working capital.

## O3 — Exchange Breakout

Broad federal access allows prediction revenue to reach `$7.5bn`. The model nevertheless allows core sportsbook revenue and volume to soften as exchange products absorb activity.

### Revenue drivers

| P | End | Sportsbook rev | Volume | NRM | Prediction rev | Volume | Take | iGaming | Other | Total |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 4,459.1 | 61.5 | 7.25% | 700.0 | 12.7 | 5.50% | 2,250.0 | 430.0 | 7,839.1 |
| 2 | 2028-11-15 | 4,638.5 | 63.5 | 7.30% | 1,300.0 | 22.4 | 5.80% | 2,610.0 | 451.5 | 9,000.0 |
| 3 | 2029-11-15 | 4,824.4 | 65.6 | 7.35% | 2,200.0 | 36.7 | 6.00% | 3,001.5 | 474.1 | 10,500.0 |
| 4 | 2030-11-15 | 4,860.5 | 65.7 | 7.40% | 3,000.0 | 48.4 | 6.20% | 3,391.7 | 497.8 | 11,750.0 |
| 5 | 2031-11-15 | 4,817.5 | 64.7 | 7.45% | 3,800.0 | 60.3 | 6.30% | 3,764.8 | 517.7 | 12,900.0 |
| 6 | 2032-11-15 | 4,720.3 | 62.9 | 7.50% | 4,600.0 | 71.9 | 6.40% | 4,141.3 | 538.4 | 14,000.0 |
| 7 | 2033-11-15 | 4,626.1 | 61.3 | 7.55% | 5,400.0 | 83.1 | 6.50% | 4,514.0 | 559.9 | 15,100.0 |
| 8 | 2034-11-15 | 4,548.2 | 59.8 | 7.60% | 6,200.0 | 93.9 | 6.60% | 4,875.1 | 576.7 | 16,200.0 |
| 9 | 2035-11-15 | 4,689.6 | 61.3 | 7.65% | 6,900.0 | 103.0 | 6.70% | 5,216.3 | 594.0 | 17,400.0 |
| 10 | 2036-11-15 | 4,358.8 | 56.6 | 7.70% | 7,500.0 | 110.3 | 6.80% | 5,529.3 | 611.9 | 18,000.0 |

### Income statement and owner cash

| P | Revenue | Pre-SBC EBITDA | SBC | EBITDA | D&A | EBIT | Interest | Tax | Common NI | PPE | WC | Software | Other | Borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,839.1 | 1,058.3 | 376.3 | 682.0 | 352.8 | 329.2 | 71.3 | 13.9 | 244.0 | 70.6 | 47.0 | 196.0 | 47.0 | 8.8 | 244.9 |
| 2 | 9,000.0 | 1,530.0 | 405.0 | 1,125.0 | 378.0 | 747.0 | 99.1 | 35.0 | 612.9 | 81.0 | 54.0 | 225.0 | 54.0 | 40.2 | 617.1 |
| 3 | 10,500.0 | 2,205.0 | 441.0 | 1,764.0 | 399.0 | 1,365.0 | 130.1 | 66.7 | 1,168.3 | 94.5 | 63.0 | 262.5 | 63.0 | 93.8 | 1,178.1 |
| 4 | 11,750.0 | 2,820.0 | 446.5 | 2,373.5 | 423.0 | 1,950.5 | 134.3 | 98.1 | 1,718.1 | 105.8 | 70.5 | 293.8 | 64.6 | 124.7 | 1,731.1 |
| 5 | 12,900.0 | 3,418.5 | 451.5 | 2,967.0 | 438.6 | 2,528.4 | 140.3 | 338.5 | 2,049.6 | 109.7 | 77.4 | 316.1 | 71.0 | 151.3 | 2,065.4 |
| 6 | 14,000.0 | 3,920.0 | 448.0 | 3,472.0 | 462.0 | 3,010.0 | 147.6 | 772.9 | 2,089.6 | 119.0 | 84.0 | 343.0 | 70.0 | 172.0 | 2,107.5 |
| 7 | 15,100.0 | 4,454.5 | 453.0 | 4,001.5 | 483.2 | 3,518.3 | 155.9 | 907.8 | 2,454.5 | 120.8 | 90.6 | 362.4 | 75.5 | 185.5 | 2,473.9 |
| 8 | 16,200.0 | 4,941.0 | 453.6 | 4,487.4 | 518.4 | 3,969.0 | 166.3 | 1,026.7 | 2,776.0 | 129.6 | 97.2 | 388.8 | 81.0 | 199.0 | 2,796.8 |
| 9 | 17,400.0 | 5,428.8 | 452.4 | 4,976.4 | 556.8 | 4,419.6 | 177.4 | 1,145.4 | 3,096.8 | 139.2 | 104.4 | 417.6 | 87.0 | 213.7 | 3,119.1 |
| 10 | 18,000.0 | 5,670.0 | 450.0 | 5,220.0 | 576.0 | 4,644.0 | 189.4 | 1,202.7 | 3,251.8 | 144.0 | 108.0 | 432.0 | 90.0 | 221.1 | 3,275.0 |

### Operating balance sheet

| P | Opening IC | Net investment | Ending IC | Operating cash | Core WC | User-net liability | Productive capital | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,964.2 | 7.8 | 1,972.1 | 750.0 | (484.3) | (578.4) | 2,284.8 | 2,202.2 |
| 2 | 1,972.1 | 36.0 | 2,008.1 | 750.0 | (344.7) | (664.1) | 2,266.8 | 2,242.4 |
| 3 | 2,008.1 | 84.0 | 2,092.1 | 750.0 | (171.0) | (774.8) | 2,287.8 | 2,336.2 |
| 4 | 2,092.1 | 111.6 | 2,203.7 | 750.0 | (8.2) | (867.0) | 2,328.9 | 2,460.9 |
| 5 | 2,203.7 | 135.5 | 2,339.1 | 750.0 | 154.0 | (951.9) | 2,387.0 | 2,612.2 |
| 6 | 2,339.1 | 154.0 | 2,493.1 | 750.0 | 319.2 | (1,033.0) | 2,457.0 | 2,784.1 |
| 7 | 2,493.1 | 166.1 | 2,659.2 | 750.0 | 491.0 | (1,114.2) | 2,532.5 | 2,969.6 |
| 8 | 2,659.2 | 178.2 | 2,837.4 | 750.0 | 669.3 | (1,195.4) | 2,613.5 | 3,168.6 |
| 9 | 2,837.4 | 191.4 | 3,028.8 | 750.0 | 862.3 | (1,283.9) | 2,700.5 | 3,382.4 |
| 10 | 3,028.8 | 198.0 | 3,226.8 | 750.0 | 1,014.5 | (1,328.2) | 2,790.5 | 3,603.5 |

Terminal bridge:

\[
3{,}361.5+596.2-149.0-111.8-447.1-1.2+126.1
=\mathbf{3{,}374.6}
\]

or 18.11% of terminal revenue.

| Terminal/valuation item | Value |
|---|---:|
| Revenue / growth | 18,630.0 / 3.50% |
| Pre-SBC EBITDA margin | 31.50% |
| Net investment | 112.9 |
| Reinvestment rate | 3.22% |
| Implied and balance-sheet RONIC | 108.74% |
| PV periods 1–10 | 10,700.5 |
| Terminal value / PV | 55,687.2 / 22,347.8 |
| Equity value | 33,399.3 |
| Per share | **$61.24** |
| No-borrow per share | **$59.16** |
| `r − 100bp` / `r + 100bp` | $75.23 / $51.29 |
| P6-ratios sensitivity | $54.27 |

The return above `r` is assigned to the same structural licenses, scale, and data moats. DKeX status itself is not treated as a moat; O3’s prediction access remains an outcome condition.

## O4 — Competitive Squeeze

Licenses remain intact, but promotion, taxes, media cost and rival products prevent strong differentiation. Predictions contract to `$100m`.

### Revenue drivers

| P | End | Sportsbook rev | Volume | NRM | Prediction rev | Volume | Take | iGaming | Other | Total |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 4,379.5 | 63.5 | 6.90% | 450.0 | 9.0 | 5.00% | 2,150.0 | 410.0 | 7,389.5 |
| 2 | 2028-11-15 | 3,963.9 | 57.9 | 6.85% | 500.0 | 10.0 | 5.00% | 2,322.0 | 414.1 | 7,200.0 |
| 3 | 2029-11-15 | 3,947.2 | 58.0 | 6.80% | 450.0 | 9.2 | 4.90% | 2,484.5 | 418.2 | 7,300.0 |
| 4 | 2030-11-15 | 4,044.0 | 59.9 | 6.75% | 400.0 | 8.3 | 4.80% | 2,633.6 | 422.4 | 7,500.0 |
| 5 | 2031-11-15 | 4,208.1 | 62.8 | 6.70% | 350.0 | 7.4 | 4.70% | 2,765.3 | 426.6 | 7,750.0 |
| 6 | 2032-11-15 | 4,393.2 | 66.1 | 6.65% | 300.0 | 6.5 | 4.60% | 2,875.9 | 430.9 | 8,000.0 |
| 7 | 2033-11-15 | 4,602.6 | 69.7 | 6.60% | 250.0 | 5.6 | 4.50% | 2,962.2 | 435.2 | 8,250.0 |
| 8 | 2034-11-15 | 4,809.4 | 73.4 | 6.55% | 200.0 | 4.4 | 4.50% | 3,051.0 | 439.6 | 8,500.0 |
| 9 | 2035-11-15 | 5,044.0 | 77.6 | 6.50% | 150.0 | 3.3 | 4.50% | 3,112.1 | 444.0 | 8,750.0 |
| 10 | 2036-11-15 | 5,277.3 | 81.2 | 6.50% | 100.0 | 2.2 | 4.50% | 3,174.3 | 448.4 | 9,000.0 |

### Income statement and owner cash

| P | Revenue | Pre-SBC EBITDA | SBC | EBITDA | D&A | EBIT | Interest | Tax | Common NI | PPE | WC | Software | Other | Borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,389.5 | 591.2 | 369.5 | 221.7 | 354.7 | (133.0) | 71.3 | — | (204.3) | 59.1 | (14.8) | 184.7 | 22.2 | (115.5) | (216.4) |
| 2 | 7,200.0 | 648.0 | 345.6 | 302.4 | 324.0 | (21.6) | 93.5 | — | (115.1) | 57.6 | — | 180.0 | 21.6 | (72.4) | (122.7) |
| 3 | 7,300.0 | 766.5 | 328.5 | 438.0 | 313.9 | 124.1 | 116.3 | 0.4 | 7.4 | 54.8 | 7.3 | 182.5 | 18.3 | (57.1) | 1.4 |
| 4 | 7,500.0 | 900.0 | 315.0 | 585.0 | 315.0 | 270.0 | 112.0 | 8.5 | 149.4 | 56.3 | 15.0 | 187.5 | 18.8 | (41.9) | 145.1 |
| 5 | 7,750.0 | 1,046.3 | 302.3 | 744.0 | 317.8 | 426.3 | 108.7 | 17.1 | 300.4 | 54.3 | 15.5 | 193.8 | 15.5 | (43.3) | 295.9 |
| 6 | 8,000.0 | 1,160.0 | 288.0 | 872.0 | 320.0 | 552.0 | 105.3 | 24.1 | 422.6 | 56.0 | 16.0 | 200.0 | 16.0 | (35.7) | 418.9 |
| 7 | 8,250.0 | 1,254.0 | 280.5 | 973.5 | 330.0 | 643.5 | 102.3 | 29.2 | 511.9 | 57.8 | 16.5 | 206.3 | 16.5 | (36.9) | 508.1 |
| 8 | 8,500.0 | 1,343.0 | 272.0 | 1,071.0 | 340.0 | 731.0 | 100.3 | 34.1 | 596.7 | 59.5 | 17.0 | 212.5 | 17.0 | (38.0) | 592.7 |
| 9 | 8,750.0 | 1,417.5 | 271.3 | 1,146.3 | 350.0 | 796.3 | 98.2 | 37.7 | 660.4 | 61.3 | 17.5 | 218.8 | 17.5 | (39.1) | 656.3 |
| 10 | 9,000.0 | 1,485.0 | 270.0 | 1,215.0 | 360.0 | 855.0 | 96.0 | 41.0 | 718.0 | 63.0 | 18.0 | 225.0 | 18.0 | (40.2) | 713.8 |

### Operating balance sheet

| P | Opening IC | Net investment | Ending IC | Operating cash | Core WC | User-net liability | Productive capital | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,964.2 | (103.5) | 1,860.8 | 750.0 | (579.3) | (545.3) | 2,235.3 | 2,078.0 |
| 2 | 1,860.8 | (64.8) | 1,796.0 | 750.0 | (593.3) | (531.3) | 2,170.5 | 2,005.6 |
| 3 | 1,796.0 | (51.1) | 1,744.9 | 750.0 | (578.6) | (538.7) | 2,112.1 | 1,948.5 |
| 4 | 1,744.9 | (37.5) | 1,707.4 | 750.0 | (548.9) | (553.4) | 2,059.6 | 1,906.6 |
| 5 | 1,707.4 | (38.8) | 1,668.6 | 750.0 | (514.9) | (571.9) | 2,005.4 | 1,863.4 |
| 6 | 1,668.6 | (32.0) | 1,636.6 | 750.0 | (480.5) | (590.3) | 1,957.4 | 1,827.6 |
| 7 | 1,636.6 | (33.0) | 1,603.6 | 750.0 | (445.5) | (608.8) | 1,907.9 | 1,790.8 |
| 8 | 1,603.6 | (34.0) | 1,569.6 | 750.0 | (410.1) | (627.2) | 1,856.9 | 1,752.8 |
| 9 | 1,569.6 | (35.0) | 1,534.6 | 750.0 | (374.1) | (645.6) | 1,804.4 | 1,713.7 |
| 10 | 1,534.6 | (36.0) | 1,498.6 | 750.0 | (337.7) | (664.1) | 1,750.4 | 1,673.5 |

Terminal bridge:

\[
568.2+367.2-64.3-18.4-229.5-85.1+33.5
=\mathbf{571.7}
\]

or 6.23% of terminal revenue.

| Terminal/valuation item | Value |
|---|---:|
| Revenue / growth | 9,180.0 / 2.00% |
| Pre-SBC EBITDA margin | 16.50% |
| Net investment | 30.0 |
| Reinvestment rate | 4.71% |
| Implied and balance-sheet RONIC | 42.48% |
| PV periods 1–10 | 1,360.4 |
| Terminal value / PV | 7,562.4 / 3,034.9 |
| Equity value | 4,746.1 |
| Per share | **$8.70** |
| No-borrow per share | **$8.67** |
| `r − 100bp` / `r + 100bp` | $10.38 / $7.43 |
| P6-ratios sensitivity | $6.93 |

The remaining above-hurdle accounting return is assigned only to existing licenses, platform scale and first-party data. Rival entry and promotion erode, but do not eliminate, those barriers in O4.

## O5 — Regulatory Collision

Predictions disappear and core access/remediation damage produces eight years of negative owner cash. Owners fund the shortfall at `r`; the model does not issue additional shares.

### Revenue drivers

| P | End | Sportsbook rev | Volume | NRM | Prediction rev | iGaming | Other | Total |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 4,000.0 | 59.7 | 6.70% | 250.0 | 2,050.0 | 400.0 | 6,700.0 |
| 2 | 2028-11-15 | 3,719.5 | 57.2 | 6.50% | 100.0 | 1,988.5 | 392.0 | 6,200.0 |
| 3 | 2029-11-15 | 3,667.1 | 58.2 | 6.30% | — | 1,948.7 | 384.2 | 6,000.0 |
| 4 | 2030-11-15 | 3,717.1 | 60.0 | 6.20% | — | 1,948.7 | 384.2 | 6,050.0 |
| 5 | 2031-11-15 | 3,793.8 | 61.7 | 6.15% | — | 1,968.2 | 388.0 | 6,150.0 |
| 6 | 2032-11-15 | 3,920.2 | 64.3 | 6.10% | — | 1,987.9 | 391.9 | 6,300.0 |
| 7 | 2033-11-15 | 4,026.5 | 66.0 | 6.10% | — | 2,027.7 | 395.8 | 6,450.0 |
| 8 | 2034-11-15 | 4,182.0 | 68.0 | 6.15% | — | 2,068.2 | 399.8 | 6,650.0 |
| 9 | 2035-11-15 | 4,336.7 | 69.9 | 6.20% | — | 2,109.6 | 403.8 | 6,850.0 |
| 10 | 2036-11-15 | 4,440.4 | 71.6 | 6.20% | — | 2,151.8 | 407.8 | 7,000.0 |

### Income statement and owner cash

| P | Revenue | Pre-SBC EBITDA | SBC | EBITDA | D&A | EBIT | Interest | Tax | Common NI | PPE | WC | Software | Other | Borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,700.0 | 201.0 | 368.5 | (167.5) | 335.0 | (502.5) | 87.7 | — | (590.2) | 53.6 | (67.0) | 180.9 | 80.4 | (97.3) | (600.4) |
| 2 | 6,200.0 | — | 341.0 | (341.0) | 310.0 | (651.0) | 146.7 | — | (797.7) | 49.6 | (31.0) | 167.4 | 74.4 | (55.4) | (803.5) |
| 3 | 6,000.0 | 120.0 | 312.0 | (192.0) | 288.0 | (480.0) | 173.5 | — | (653.5) | 48.0 | — | 156.0 | 66.0 | (20.1) | (655.6) |
| 4 | 6,050.0 | 242.0 | 302.5 | (60.5) | 284.4 | (344.9) | 171.8 | — | (516.6) | 48.4 | — | 157.3 | 66.6 | (13.5) | (518.0) |
| 5 | 6,150.0 | 338.3 | 289.1 | 49.2 | 282.9 | (233.7) | 160.6 | — | (394.3) | 49.2 | — | 153.8 | 61.5 | (20.6) | (396.4) |
| 6 | 6,300.0 | 441.0 | 277.2 | 163.8 | 283.5 | (119.7) | 149.0 | — | (268.7) | 50.4 | — | 157.5 | 63.0 | (14.1) | (270.2) |
| 7 | 6,450.0 | 528.9 | 264.5 | 264.5 | 290.3 | (25.8) | 138.1 | — | (163.9) | 51.6 | — | 161.3 | 64.5 | (14.4) | (165.4) |
| 8 | 6,650.0 | 611.8 | 259.4 | 352.5 | 299.3 | 53.2 | 127.3 | — | (74.1) | 53.2 | — | 166.3 | 66.5 | (14.9) | (75.6) |
| 9 | 6,850.0 | 685.0 | 253.5 | 431.6 | 308.3 | 123.3 | 116.6 | 0.4 | 6.3 | 54.8 | — | 171.3 | 68.5 | (15.3) | 4.7 |
| 10 | 7,000.0 | 735.0 | 245.0 | 490.0 | 315.0 | 175.0 | 115.7 | 3.2 | 56.1 | 56.0 | — | 175.0 | 70.0 | (15.6) | 54.5 |

### Operating balance sheet

| P | Opening IC | Net investment | Ending IC | Operating cash | Core WC | User-net liability | Productive capital | Ending debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,964.2 | (87.1) | 1,877.1 | 750.0 | (682.4) | (494.4) | 2,303.9 | 2,096.2 |
| 2 | 1,877.1 | (49.6) | 1,827.5 | 750.0 | (750.3) | (457.5) | 2,285.3 | 2,040.8 |
| 3 | 1,827.5 | (18.0) | 1,809.5 | 750.0 | (765.1) | (442.7) | 2,267.3 | 2,020.7 |
| 4 | 1,809.5 | (12.1) | 1,797.4 | 750.0 | (761.4) | (446.4) | 2,255.2 | 2,007.2 |
| 5 | 1,797.4 | (18.5) | 1,779.0 | 750.0 | (754.0) | (453.8) | 2,236.8 | 1,986.6 |
| 6 | 1,779.0 | (12.6) | 1,766.4 | 750.0 | (742.9) | (464.9) | 2,224.2 | 1,972.5 |
| 7 | 1,766.4 | (12.9) | 1,753.5 | 750.0 | (731.9) | (475.9) | 2,211.3 | 1,958.1 |
| 8 | 1,753.5 | (13.3) | 1,740.2 | 750.0 | (717.1) | (490.7) | 2,198.0 | 1,943.3 |
| 9 | 1,740.2 | (13.7) | 1,726.5 | 750.0 | (702.3) | (505.5) | 2,184.3 | 1,928.0 |
| 10 | 1,726.5 | (14.0) | 1,712.5 | 750.0 | (691.3) | (516.5) | 2,170.3 | 1,912.3 |

Terminal bridge:

\[
45.3+318.2-56.6-0.0-176.8-102.0+19.1
=\mathbf{47.3}
\]

or 0.67% of terminal revenue.

| Terminal/valuation item | Value |
|---|---:|
| Revenue / growth | 7,070.0 / 1.00% |
| Pre-SBC EBITDA margin | 10.50% |
| Net investment | 17.1 |
| Reinvestment rate | 13.27% |
| Implied and balance-sheet RONIC | 7.53% |
| PV periods 1–10 | (2,582.6) |
| Terminal value / PV | 552.2 / 221.6 |
| Equity value, unfloored | **(2,010.1)** |
| Equity value, reported | **0.0** |
| Per share | **$0.00** |
| No-borrow per share | **$0.00** |
| Both rate sensitivities and P6-ratio sensitivity | **$0.00 after floor** |

O5’s terminal RONIC is below `r`; no moat-supported excess return is assumed. Its earlier weigh-stage assertion that revolver use or equity issuance would be required conflicts with the model policy’s financing formula: borrowing here follows net investment, which is negative, while operating losses are owner-funded at `r` without changing shares. That policy treatment is a stated limitation, not evidence that refinancing would actually remain available.

## O6 — Capital Restructuring

O6 is valued at its mechanism rather than through a ten-year continuing-business DCF. The first period includes a full year of impaired operations; the P2 stub includes four months through the assumed March 15, 2028 restructuring event. Old-common recovery is zero.

| Period | End | Revenue | Pre-SBC EBITDA | SBC | D&A | EBIT | Interest | Common NI | PPE | WC | Software | Other | Borrowing | Owner cash | Ending debt |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-15 | 6,500.0 | — | 390.0 | 325.0 | (715.0) | 71.3 | (786.3) | 39.0 | (65.0) | 162.5 | 130.0 | (65.3) | (793.1) | 2,128.2 |
| P2 stub | 2028-03-15 | 1,833.3 | (73.3) | 110.0 | 91.7 | (275.0) | 42.6 | (317.6) | 11.0 | (18.3) | 45.8 | 36.7 | (18.4) | (319.5) | 2,109.7 |

The P1 owner-cash bridge is:

\[
-786.3+325.0-39.0-(-65.0)-162.5-130.0-65.3
=\mathbf{-793.1}
\]

Excess assets plus discounted pre-event owner cash produce unfloored equity of `$(655.9)m`. The common-equity floor therefore binds:

| Measure | Value |
|---|---:|
| Old-common recovery | 0 |
| Equity, unfloored | (655.9) |
| Equity, reported | 0 |
| Per share | **$0.00** |
| No-borrow per share | **$0.00** |
| Rate sensitivities | **$0.00 after floor** |

## Terminal-return interpretation

| Outcome | Terminal growth | Reinvestment rate | `g / reinvestment` | Balance-sheet RONIC | Relation to `r` |
|---|---:|---:|---:|---:|---|
| O1 Hybrid Coexistence | 3.00% | 2.85% | 105.24% | 105.24% | Above |
| O2 Core Retrenchment | 2.50% | 2.15% | 116.27% | 116.27% | Above |
| O3 Exchange Breakout | 3.50% | 3.22% | 108.74% | 108.74% | Above |
| O4 Competitive Squeeze | 2.00% | 4.71% | 42.48% | 42.48% | Above |
| O5 Regulatory Collision | 1.00% | 13.27% | 7.53% | 7.53% | Below |

The very high O1–O4 accounting returns are not treated as evidence by themselves. They arise because the balance sheet excludes historically expensed customer acquisition, advocacy and substantial R&D, while customer liabilities supply negative working capital. Their use in terminal value is supported only where the research-stage structural licenses, fixed-cost scale, and accumulated first-party data moats remain operative. The sensitivity holding P6 ratios instead of the fully faded P10 ratios materially lowers O1–O4 values.

## Sources and reproducibility

Primary sources were retrieved November 15, 2026 at approximately 02:30 CST.

- [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 13, 2026 row.
- [Aswath Damodaran, Equity Risk Premium update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026.
- [DraftKings Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm), cover; financial statements; revenue, compensation, tax, debt, related-party and contingency notes.
- [DraftKings Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000029/dkng-20260630.htm), cash flows and adjusted-EBITDA reconciliation.
- [DraftKings 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm), Item 8 financial statements and tax, debt, compensation and intangible-asset notes.
- [DraftKings 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1883685/000188368524000010/dkng-20231231.htm), financial statements supplying the 2021–2023 cycle history.
- [DraftKings Q3 2026 results and guidance](https://ir.aboutdraftkings.com/news/news-details/2026/DraftKings-Reports-Third-Quarter-Revenue-Growth-of-16/), guidance and financial tables.
- [DraftKings Q3 2026 shareholder letter](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf), pp. 1–2, prediction volume, take, payback, sportsbook and iGaming discussion.
- [DraftKings 2026 Investor Day](https://s21.q4cdn.com/869500724/files/doc_presentations/2026/03/DraftKings-2026-Investor-Day-Final.pdf), slides 24 and 63–65.
- [Federal Reserve, September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1.

All schedule figures are reproduced by [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261115T074401Z-c93b/workings/03-model-dcf.ps1), SHA-256 `773C02F749C47CDA12CD2549705B1CC68FF2C113D19CD88AABB2ACF2F76B6CF7`. Filing inputs are sourced facts; formula outputs are derived; outcome paths, refinancing rates, terminal growth and the O6 event/recovery are judgments.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 33% → 33% | Terminal owner-cash margin 13.8% → 14.02%; first DCF value → $36.67/share |
| M2 | O2 | 27% → 27% | Terminal owner-cash margin 13.5% → 13.57%; first DCF value → $27.58/share |
| M3 | O3 | 22% → 22% | Terminal owner-cash margin 16.9% → 18.11%; first DCF value → $61.24/share |
| M4 | O4 | 9% → 9% | Terminal owner-cash margin 6.4% → 6.23%; first DCF value → $8.70/share |
| M5 | O5 | 8% → 8% | Terminal owner-cash margin 2.2% → 0.67%; unfloored value $(3.69)/share, reported $0.00 |
| M6 | O6 | 1% → 1% | Old-common recovery remains zero; first modeled value → $0.00/share |

The probability-weighted scenario value is:

\[
0.33(36.67)+0.27(27.58)+0.22(61.24)+0.09(8.70)+0.08(0)+0.01(0)
=\mathbf{\$33.80\ per\ share}
\]

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Hybrid Coexistence | 33% | **$36.67** |
| O2 | Core Retrenchment | 27% | **$27.58** |
| O3 | Exchange Breakout | 22% | **$61.24** |
| O4 | Competitive Squeeze | 9% | **$8.70** |
| O5 | Regulatory Collision | 8% | **$0.00** |
| O6 | Capital Restructuring | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$33.80** |