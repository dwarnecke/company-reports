Constants — `r = 0.0515 + 0.0441 = 0.0956` (9.56%): U.S. Treasury nominal 10-year par yield 5.15% on 2026-11-13 and Damodaran trailing-12-month adjusted-payout implied U.S. ERP 4.41% on 2026-11-01; valuation date 2026-11-15; diluted shares 92.770635 million; excess assets $103.664 million; `L = $133.086m / $1,558.750m = 0.0853799519`; schedules are USD millions except shares and per-share amounts.

# SFM forward DCF

Security: Sprouts Farmers Market, Inc. common stock, ticker SFM, Nasdaq Global Select Market.

The model produces a probability-weighted scenario value of **$54.68 per share**. The zero-net-borrowing sensitivity is **$52.90**. No equity floor binds.

No new primary evidence contradicted the four Weigh outcomes or their probabilities. The outcome definitions and 20%/40%/30%/10% distribution are retained.

## Rate, timing and opening balances

The 5.15% Treasury input is the newest published nominal 10-year par yield available on the valuation date: the 2026-11-13 row and 10-year column of Treasury’s [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The 4.41% ERP is the 2026-11-01 “trailing 12 month, with adjusted payout” estimate on [Damodaran’s ERP page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Both were retrieved 2026-11-15 CST. These are sourced facts; 9.56% is their unrounded decimal sum.

Period 1 ends 2027-11-15. Each subsequent period ends on November 15 through 2036. Cash is received at period end.

The latest balance sheet predates the valuation date by 49 days. Cash generated or spent from 2026-09-28 through 2026-11-15 is already historical at the valuation date but is not separately disclosed, so it is neither forecast as a future receipt nor added to excess cash. The operating balance sheet conservatively starts from the reported 2026-09-27 balances.

Period 1 contains only future activity:

- Seven weeks remaining in fiscal 2026, using half of the 14-week Q4 guidance-derived revenue and EBIT.
- The following 45 weeks, using each outcome’s fiscal-2027 operating drivers.
- Guided 53-week fiscal-2026 revenue is derived as `2025 revenue $8,806.159m × 1.043 + $190m extra week = $9,374.824m`. Less Q1–Q3 revenue of $6,959.703m gives Q4 revenue of $2,415.121m; the future seven-week half is $1,207.560m.
- Guided 53-week EBIT is `$605m + $20m = $625m`. Less Q1–Q3 EBIT of $542.266m gives Q4 EBIT of $82.734m; the future half is $41.367m.

These are derived from Sprouts’ [Q3 2026 earnings release, “Fourth Quarter and Full-Year 2026 Outlook”](https://investors.sprouts.com/news/news-details/2026/Sprouts-Farmers-Market-Inc--Reports-Third-Quarter-2026-Results/default.aspx) and [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm), Statements of Income and MD&A, retrieved 2026-11-15 CST.

### Opening invested capital

| Item | Amount | Classification |
|---|---:|---|
| Total assets, 2026-09-27 | $4,459.061 | Sourced fact |
| Less excess cash | (103.664) | Derived |
| Operating assets | 4,355.397 | Derived |
| AP + accrued liabilities + salaries | 563.086 | Sourced/derived |
| Operating-lease liabilities | 2,102.475 | Sourced/derived |
| Other long-term liabilities + deferred tax | 131.086 | Sourced/derived |
| Operating liabilities | 2,796.647 | Derived |
| Opening invested capital | **$1,558.750** | Derived |
| Current and long-term finance obligations | **$133.086** | Sourced/derived |
| `L` | **8.53799519%** | Derived |

The debt numerator is the reported $3.509 million current and $129.577 million long-term “finance lease and other finance obligations.” Sprouts had no revolver balance. See the Q3 10-Q balance sheet and Note 4, “Long-Term Debt and Other Finance Obligations.”

Opening operating working capital excluding cash is negative $55.884 million. PP&E is $1,246.011 million, leaving $368.623 million of other operating capital. The operating balance sheet rolls as follows:

- `PP&E(t) = PP&E(t-1) + capex − D&A`
- `OWC(t) = OWC(t-1) + working-capital investment`
- Other operating capital remains $368.623 million.
- `Invested capital = PP&E + OWC + other operating capital`
- `Debt(t) = debt(t-1) + net borrowing`

## Period-1 comparison

The latest-quarter annualized run rates are derived from Q3 revenue of $2,304.720 million, EBIT of $152.785 million, Q3 D&A of `$137.671m − $89.951m = $47.720m`, and Q3 cash capex of `$284.210m − $189.907m = $94.303m`. The resulting annualized revenue is $9,218.880 million, EBIT margin 6.63%, D&A 2.07% of revenue, and cash capex 4.09%. The Q3 tax rate was 25.1%. Sources are the Q2 and Q3 2026 Forms 10-Q, Statements of Income, Cash Flows and Note 5, “Income Taxes.”

Sprouts has not issued full fiscal-2027 guidance or signed company-level revenue contracts. The target column therefore contains management’s nonbinding July 2026 operating targets: approximately 10% annual unit growth, low-single-digit comps, stable EBIT margins, $13 million first-year sales per new store and $3.8 million cash investment per new store. See the [July 2026 Investor Deck, Exhibit 99.3, slides 14–15](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm).

| Outcome | Line | Outcome period 1 | Guidance | Latest-quarter annualized run rate | Management target or contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | $10,022.40 | No full-P1 guide; includes $1,207.56 guided stub | $9,218.88 | ~10% units/low-single-digit comps; model 10%/2% |
| O1 | EBIT margin | 5.25% | Q4 implied 3.43% | 6.63% | Stable long-term margin; not P1 guidance |
| O1 | Cash capex | $354.12 / 3.53% | FY26 net capex $310 / 3.31% | $377.21 / 4.09% | $3.8m cash per new store |
| O1 | D&A | $201.99 / 2.02% | None | $190.88 / 2.07% | None |
| O1 | Tax | 25.0% | None | 25.1% | None |
| O2 | Revenue | $9,813.72 | No full-P1 guide; includes $1,207.56 guided stub | $9,218.88 | ~10% units/low-single-digit comps; model 9%/0% |
| O2 | EBIT margin | 5.07% | Q4 implied 3.43% | 6.63% | Stable long-term margin; not P1 guidance |
| O2 | Cash capex | $328.97 / 3.35% | FY26 net capex $310 / 3.31% | $377.21 / 4.09% | $3.8m cash per new store |
| O2 | D&A | $197.82 / 2.02% | None | $190.88 / 2.07% | None |
| O2 | Tax | 25.0% | None | 25.1% | None |
| O3 | Revenue | $9,621.21 | No full-P1 guide; includes $1,207.56 guided stub | $9,218.88 | Model 6% units/(1)% comps |
| O3 | EBIT margin | 4.63% | Q4 implied 3.43% | 6.63% | Affordability investment pressures margin |
| O3 | Cash capex | $288.39 / 3.00% | FY26 net capex $310 / 3.31% | $377.21 / 4.09% | Below ~10% unit-growth target |
| O3 | D&A | $193.97 / 2.02% | None | $190.88 / 2.07% | None |
| O3 | Tax | 25.0% | None | 25.1% | None |
| O4 | Revenue | $9,277.40 | No full-P1 guide; includes $1,207.56 guided stub | $9,218.88 | Model 1% units/(3)% comps |
| O4 | EBIT margin | (0.42)% | Q4 implied 3.43% | 6.63% | No retrenchment target |
| O4 | Cash capex | $204.76 / 2.21% | FY26 net capex $310 / 3.31% | $377.21 / 4.09% | Expansion target rejected in this outcome |
| O4 | D&A | $195.16 / 2.10% | None | $190.88 / 2.07% | None |
| O4 | Tax | 0% current expense; 25% assumption | None | 25.1% | No tax benefit recognized on P1 loss |

Period-1 revenue is within 10% of the Q3 annualized run rate in every outcome. The modeled margins are 21%–106% below that run rate because Sprouts expressly expects broader price, technology and supply-chain investment, combined with weaker comps, to pressure near-term margin. See Q3 10-Q MD&A, “Growth Strategy,” especially the affordability discussion.

Period-1 capex is 14%–46% below the Q3 cash-capex run rate. The Q3 pace is not maintained because only about $35 million of the company’s $310 million net fiscal-year capex guide remained after Q3. The seven-week cash-capex stub is estimated at $19.153 million by adding the YTD landlord-reimbursement run rate to the net guide; the following 45 weeks reflect each outcome’s store-opening path. O1’s 3.53% cash capex is above the 3.31% net guide because cash capex is gross of landlord reimbursements and O1 assumes 10% unit growth.

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Revenue driver | Average stores × revenue per average store | FY26 normalized AUV $18.443m; unit and comp paths below | All | Derived from the $9,184.824m 52-week guide and average of 477 opening/519 guided ending stores. New stores mature over several years; using one company AUV is a simplifying judgment. |
| Unit growth | End-store growth | O1 10%→2.5%; O2 9%→3%; O3 6%→2%; O4 1%, contraction, then 2% | By outcome | Management cites a runway of about 10% unit growth in Q3 10-Q MD&A. Lower paths are outcome judgments. |
| Comp/AUV growth | Annual revenue-per-store change | O1 2–3% fading to 0.5%; O2 0–1%; O3 (1)%→1.5%→0.3%; O4 (3)%→0.3% | By outcome | Q3 comp was (0.9)%: transactions (3.3)%, ticket +2.5%, including a 0.6-point cyclospora effect. Outcome judgments reflect different traffic responses. |
| EBIT margin | EBIT/revenue, SBC included | O1 5.25%→7.4%→6.0%; O2 5.07%→6.3%→5.3%; O3 4.63%→5.5%→4.5%; O4 (0.42)%→4.2% | By outcome | Fiscal 2019–2025 reported range was 3.86%–7.79%; TTM 7.31%. Near-term price investment is company-disclosed. Later margins are judgments and fade without a durable moat. |
| D&A | Cash-flow-statement D&A/revenue | Roughly 2.0%, fading to 1.75%–1.90% | All | Fiscal 2019–2025 range 1.79%–2.18%; TTM 1.97%. Derived from annual and interim filings. |
| Capex | Cash purchases of PP&E/revenue | O1 3.53%→3.00%; O2 3.35%→2.90%; O3 3.00%→2.70%; O4 2.21%, trough 1.5%, then 2.7% | By outcome | Fiscal 2019–2025 range 1.68%–3.30%; TTM cash capex 3.91%; FY26 net guide $310m. Paths follow unit growth and fade toward terminal reinvestment needs. |
| Working capital | Percentage of annual revenue change | 10% O1/O2; 8% O3; 5% O4 | By outcome | Fiscal 2019–2025 working-capital investment ranged from a 1.45% revenue release to a 0.45% use; TTM was a 0.53% use. Factors are conservative judgments given grocery’s structurally negative working capital and timing volatility. |
| Other reinvestment | Cash investment not in capex/WC | Zero | All | No recurring separate item was identified. Acquisitions and dividends are not forecast separately. |
| Tax | Tax expense/pre-tax income | 25%; no tax benefit recognized on O4 P1 loss | All | Q3 effective rate 25.1%, YTD 24.9%. |
| SBC | Expense embedded in EBIT; memo only | 0.30% revenue | All | Fiscal 2019–2025 range 0.16%–0.37%; TTM 0.31%. It is never added back. Shares are held constant. |
| Debt share | Net borrowing/total net investment | `L=8.53799519%` | All | Required policy calculation from reported finance obligations and modeled invested capital. Debt/IC remains constant. |
| Interest | Interest on opening debt | 7.60% declining to 4.85% | All | 7.60% is the 2025 finance-lease discount rate. Sustainable new/refinanced borrowing uses 2026-11-12 SOFR 3.90% plus the disclosed 0.95% revolver spread. The rate on the headquarters finance obligation is not separately disclosed, making the blend a judgment. |
| Terminal growth | Nominal perpetual growth | 2.50% | All | Judgment anchored to the Federal Reserve’s reaffirmed 2% long-run inflation objective plus modest real/category growth. Census projects slower long-run U.S. population growth. |
| Terminal return | `g / owner reinvestment rate` | 9.56% | All | No structural moat was established beyond year 10. Terminal owner reinvestment is therefore set so incremental equity return equals `r`. |
| Excess assets | Cash above operating minimum | $103.664m | All | $228.664m reported cash less $125m minimum operating cash judgment. Restricted cash is excluded. Income on excess cash is removed from forecasts. |
| Shares | Cover shares plus current dilution | 92.232635m + 0.538m = 92.770635m | All | Q3 10-Q cover shares as of 2026-10-26 plus Q3 options, RSUs and PSAs in Note 8. Held constant; no buyback accretion. |

Historical ranges come from the financial statements and cash-flow tables in the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm), the [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1575515/000157551525000011/sfm-20241229.htm), the [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1575515/000095017023005723/sfm-20230101.htm), and the [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1575515/000095017022001976/sfm-20220102.htm), retrieved 2026-11-15 CST.

The facility evidence is in Q3 10-Q Note 4: $600 million capacity, $22 million of letters of credit, no revolver borrowings, maturity 2020-07-25, SOFR +0.95% at the reported leverage, maximum net leverage 3.75× and minimum interest coverage 3.00×. The forecast’s maximum debt is O1’s $503.480 million terminal balance, while operating earnings remain far above modeled interest. Sustainable refinancing after 2030 is a judgment rather than a signed commitment.

SOFR of 3.90% is the 2026-11-12 observation in the [Federal Reserve Bank of St. Louis SOFR table](https://fred.stlouisfed.org/data/SOFR), whose stated source is the Federal Reserve Bank of New York; retrieved 2026-11-15 CST. The 2% inflation basis is the Federal Reserve’s [July 2026 Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm). Population evidence is the Census Bureau’s [2023 National Population Projections](https://www.census.gov/newsroom/press-releases/2023/population-projections.html).

# O1 — Engagement Flywheel

The representative path assumes loyalty and personalization improve frequency, recent store vintages remain productive, and unit growth starts near management’s target. The model does not extend the current high margin indefinitely: EBIT peaks at 7.4% in period 5 and fades to 6.0%.

### Income schedule

| P | End date | End stores | Unit | Comp | Revenue | Growth | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 563.91 | 10.0% | 2.0% | 10,022.40 | 10.0% | 5.25% | 526.18 | 10.11 | 129.02 | 387.05 |
| 2 | 2028-11-15 | 620.30 | 10.0% | 3.0% | 11,473.10 | 14.5% | 6.2% | 711.33 | 11.16 | 175.04 | 525.13 |
| 3 | 2029-11-15 | 682.34 | 10.0% | 3.0% | 12,999.02 | 13.3% | 6.8% | 883.93 | 12.69 | 217.81 | 653.43 |
| 4 | 2030-11-15 | 743.75 | 9.0% | 3.0% | 14,657.75 | 12.8% | 7.2% | 1,055.36 | 14.06 | 260.32 | 780.97 |
| 5 | 2031-11-15 | 810.68 | 9.0% | 2.5% | 16,376.38 | 11.7% | 7.4% | 1,211.85 | 15.36 | 299.12 | 897.37 |
| 6 | 2032-11-15 | 875.54 | 8.0% | 2.0% | 18,120.14 | 10.6% | 7.2% | 1,304.65 | 16.79 | 321.96 | 965.89 |
| 7 | 2033-11-15 | 936.82 | 7.0% | 1.8% | 19,826.23 | 9.4% | 6.9% | 1,368.01 | 18.09 | 337.48 | 1,012.44 |
| 8 | 2034-11-15 | 993.03 | 6.0% | 1.5% | 21,428.25 | 8.1% | 6.6% | 1,414.26 | 19.18 | 348.77 | 1,046.31 |
| 9 | 2035-11-15 | 1,032.76 | 4.0% | 0.8% | 22,673.37 | 5.8% | 6.3% | 1,428.42 | 20.42 | 352.00 | 1,056.00 |
| 10 | 2036-11-15 | 1,058.57 | 2.5% | 0.5% | 23,523.96 | 3.8% | 6.0% | 1,411.44 | 21.58 | 347.46 | 1,042.39 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC investment | Net investment | Net borrowing | Owner cash | OCF margin | PP&E | OWC | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 201.99 | 354.12 | 91.40 | 243.53 | 20.79 | 164.32 | 1.6% | 1,398.14 | 35.52 | 1,802.28 | 153.88 |
| 2 | 229.46 | 435.98 | 145.07 | 351.59 | 30.02 | 203.57 | 1.8% | 1,604.65 | 180.59 | 2,153.86 | 183.90 |
| 3 | 253.48 | 480.96 | 152.59 | 380.08 | 32.45 | 305.81 | 2.4% | 1,832.13 | 333.18 | 2,533.94 | 216.35 |
| 4 | 278.50 | 527.68 | 165.87 | 415.06 | 35.44 | 401.35 | 2.7% | 2,081.32 | 499.05 | 2,948.99 | 251.78 |
| 5 | 302.96 | 573.17 | 171.86 | 442.07 | 37.74 | 493.04 | 3.0% | 2,351.53 | 670.91 | 3,391.06 | 289.53 |
| 6 | 329.79 | 616.08 | 174.38 | 460.67 | 39.33 | 544.55 | 3.0% | 2,637.82 | 845.29 | 3,851.74 | 328.86 |
| 7 | 356.87 | 654.27 | 170.61 | 468.00 | 39.96 | 584.40 | 2.9% | 2,935.22 | 1,015.90 | 4,319.74 | 368.82 |
| 8 | 381.42 | 685.70 | 160.20 | 464.48 | 39.66 | 621.49 | 2.9% | 3,239.50 | 1,176.10 | 4,784.22 | 408.48 |
| 9 | 399.05 | 702.87 | 124.51 | 428.34 | 36.57 | 664.24 | 2.9% | 3,543.32 | 1,300.61 | 5,212.56 | 445.05 |
| 10 | 411.67 | 705.72 | 85.06 | 379.11 | 32.37 | 695.65 | 3.0% | 3,837.37 | 1,385.67 | 5,591.67 | 477.42 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 387.05 | 201.99 | (354.12) | (91.40) | — | 20.79 | **164.32** |
| P10 | 1,042.39 | 411.67 | (705.72) | (85.06) | — | 32.37 | **695.65** |
| Terminal | 1,067.68 | 421.96 | (668.42) | (58.81) | — | 26.06 | **788.47** |

Terminal revenue is $24,112.06 million; growth 2.5%; EBIT margin 6.0%; terminal capex 2.77% of revenue. Owner reinvestment is $279.20 million, or 26.1506% of net income. `2.5% / 26.1506% = 9.56%`. The independently rolled balance-sheet return is 9.06%, below `r`.

Valuation:

| Component | Amount |
|---|---:|
| PV of periods 1–10 | $2,636.89m |
| Terminal owner cash | $788.47m |
| Terminal value at P10 | $11,168.16m |
| PV of terminal value | $4,481.89m |
| Excess assets | $103.66m |
| Equity value | **$7,222.44m** |
| Per share | **$77.85** |
| Per share, net borrowing set to zero | **$75.10** |
| Pre-fade ratios held after P5 | $98.44 |
| `r = 8.56%` | $92.84 |
| `r = 10.56%` | $66.69 |

# O2 — Store Resilience

New-store productivity persists, but legacy-store comps remain around flat. Unit growth does most of the work. EBIT peaks at 6.3% and fades to 5.3%.

### Income schedule

| P | End date | End stores | Unit | Comp | Revenue | Growth | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 559.42 | 9.0% | 0.0% | 9,813.72 | 7.7% | 5.07% | 497.49 | 10.11 | 121.84 | 365.53 |
| 2 | 2028-11-15 | 609.77 | 9.0% | 0.5% | 10,835.86 | 10.4% | 5.6% | 606.81 | 10.90 | 148.98 | 446.93 |
| 3 | 2029-11-15 | 664.65 | 9.0% | 1.0% | 11,929.20 | 10.1% | 6.0% | 715.75 | 11.99 | 175.94 | 527.82 |
| 4 | 2030-11-15 | 717.82 | 8.0% | 1.0% | 13,070.02 | 9.6% | 6.2% | 810.34 | 12.93 | 199.35 | 598.06 |
| 5 | 2031-11-15 | 775.25 | 8.0% | 1.0% | 14,256.78 | 9.1% | 6.3% | 898.18 | 13.75 | 221.11 | 663.32 |
| 6 | 2032-11-15 | 829.51 | 7.0% | 0.8% | 15,445.88 | 8.3% | 6.1% | 942.20 | 14.69 | 231.88 | 695.63 |
| 7 | 2033-11-15 | 879.29 | 6.0% | 0.7% | 16,562.38 | 7.2% | 5.9% | 977.18 | 15.49 | 240.42 | 721.27 |
| 8 | 2034-11-15 | 923.25 | 5.0% | 0.5% | 17,558.26 | 6.0% | 5.7% | 1,000.82 | 16.09 | 246.18 | 738.55 |
| 9 | 2035-11-15 | 960.18 | 4.0% | 0.3% | 18,401.28 | 4.8% | 5.5% | 1,012.07 | 16.81 | 248.81 | 746.44 |
| 10 | 2036-11-15 | 988.98 | 3.0% | 0.2% | 19,081.60 | 3.7% | 5.3% | 1,011.32 | 17.57 | 248.44 | 745.32 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC investment | Net investment | Net borrowing | Owner cash | OCF margin | PP&E | OWC | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 197.82 | 328.97 | 70.53 | 201.69 | 17.22 | 181.07 | 1.8% | 1,377.17 | 14.65 | 1,760.44 | 150.31 |
| 2 | 216.72 | 390.09 | 102.21 | 275.59 | 23.53 | 194.88 | 1.8% | 1,550.54 | 116.86 | 2,036.03 | 173.84 |
| 3 | 232.62 | 417.52 | 109.33 | 294.24 | 25.12 | 258.70 | 2.2% | 1,735.44 | 226.20 | 2,330.26 | 198.96 |
| 4 | 248.33 | 444.38 | 114.08 | 310.13 | 26.48 | 314.40 | 2.4% | 1,931.49 | 340.28 | 2,640.40 | 225.44 |
| 5 | 263.75 | 470.47 | 118.68 | 325.40 | 27.78 | 365.70 | 2.6% | 2,138.22 | 458.95 | 2,965.79 | 253.22 |
| 6 | 281.12 | 494.27 | 118.91 | 332.06 | 28.35 | 391.92 | 2.5% | 2,351.37 | 577.86 | 3,297.86 | 281.57 |
| 7 | 298.12 | 513.43 | 111.65 | 326.96 | 27.92 | 422.23 | 2.5% | 2,566.68 | 689.51 | 3,624.82 | 309.49 |
| 8 | 312.54 | 526.75 | 99.59 | 313.80 | 26.79 | 451.54 | 2.6% | 2,780.89 | 789.10 | 3,938.62 | 336.28 |
| 9 | 323.86 | 542.84 | 84.30 | 303.28 | 25.89 | 469.06 | 2.5% | 2,999.87 | 873.40 | 4,241.89 | 362.17 |
| 10 | 333.93 | 553.37 | 68.03 | 287.47 | 24.54 | 482.39 | 2.5% | 3,219.31 | 941.44 | 4,529.37 | 386.72 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 365.53 | 197.82 | (328.97) | (70.53) | — | 17.22 | **181.07** |
| P10 | 745.32 | 333.93 | (553.37) | (68.03) | — | 24.54 | **482.39** |
| Terminal | 763.39 | 342.28 | (512.84) | (47.70) | — | 18.64 | **563.76** |

Terminal revenue is $19,558.64 million; EBIT margin 5.3%; owner reinvestment $199.63 million; reinvestment rate 26.1506%; implied return 9.56%; balance-sheet return 9.05%.

| Component | Amount |
|---|---:|
| PV of periods 1–10 | $2,041.00m |
| Terminal value | $7,985.24m |
| PV of terminal value | $3,204.56m |
| Excess assets | $103.66m |
| Equity value | **$5,349.22m** |
| Per share | **$57.66** |
| Per share, net borrowing set to zero | **$55.66** |
| Pre-fade ratios held after P5 | $66.91 |
| `r = 8.56%` | $68.41 |
| `r = 10.56%` | $49.65 |

# O3 — Margin Repair

Traffic recovers through affordability investment rather than engagement-led frequency. Unit growth slows, while the EBIT margin remains below the recent peak and fades from 5.5% to 4.5%.

### Income schedule

| P | End date | End stores | Unit | Comp | Revenue | Growth | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 545.95 | 6.0% | (1.0)% | 9,621.21 | 5.6% | 4.63% | 445.22 | 10.11 | 108.78 | 326.33 |
| 2 | 2028-11-15 | 578.70 | 6.0% | 0.0% | 10,267.51 | 6.7% | 5.0% | 513.38 | 10.49 | 125.72 | 377.17 |
| 3 | 2029-11-15 | 613.43 | 6.0% | 1.0% | 10,992.40 | 7.1% | 5.2% | 571.60 | 11.01 | 140.15 | 420.45 |
| 4 | 2030-11-15 | 644.10 | 5.0% | 1.5% | 11,769.31 | 7.1% | 5.4% | 635.54 | 11.38 | 156.04 | 468.12 |
| 5 | 2031-11-15 | 676.30 | 5.0% | 1.5% | 12,543.14 | 6.6% | 5.5% | 689.87 | 11.65 | 169.56 | 508.67 |
| 6 | 2032-11-15 | 703.36 | 4.0% | 1.2% | 13,263.33 | 5.7% | 5.3% | 702.96 | 11.99 | 172.74 | 518.23 |
| 7 | 2033-11-15 | 727.97 | 3.5% | 1.0% | 13,897.65 | 4.8% | 5.1% | 708.78 | 12.23 | 174.14 | 522.41 |
| 8 | 2034-11-15 | 749.81 | 3.0% | 0.8% | 14,463.52 | 4.1% | 4.9% | 708.71 | 12.36 | 174.09 | 522.27 |
| 9 | 2035-11-15 | 768.56 | 2.5% | 0.5% | 14,935.03 | 3.3% | 4.7% | 701.95 | 12.63 | 172.33 | 516.99 |
| 10 | 2036-11-15 | 783.93 | 2.0% | 0.3% | 15,316.42 | 2.6% | 4.5% | 689.24 | 12.95 | 169.07 | 507.22 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC investment | Net investment | Net borrowing | Owner cash | OCF margin | PP&E | OWC | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 193.97 | 288.39 | 41.03 | 135.45 | 11.56 | 202.45 | 2.1% | 1,340.43 | (14.86) | 1,694.20 | 144.65 |
| 2 | 205.35 | 328.56 | 51.70 | 174.91 | 14.93 | 217.19 | 2.1% | 1,463.64 | 36.85 | 1,869.11 | 159.58 |
| 3 | 217.65 | 340.76 | 57.99 | 181.11 | 15.46 | 254.80 | 2.3% | 1,586.76 | 94.84 | 2,050.22 | 175.05 |
| 4 | 229.50 | 353.08 | 62.15 | 185.73 | 15.86 | 298.25 | 2.5% | 1,710.34 | 156.99 | 2,235.95 | 190.91 |
| 5 | 240.83 | 363.75 | 61.91 | 184.83 | 15.78 | 339.62 | 2.7% | 1,833.26 | 218.90 | 2,420.78 | 206.69 |
| 6 | 252.00 | 378.00 | 57.61 | 183.62 | 15.68 | 350.29 | 2.6% | 1,959.26 | 276.51 | 2,604.39 | 222.36 |
| 7 | 261.28 | 389.13 | 50.75 | 178.60 | 15.25 | 359.06 | 2.6% | 2,087.12 | 327.26 | 2,783.00 | 237.61 |
| 8 | 267.58 | 397.75 | 45.27 | 175.44 | 14.98 | 361.81 | 2.5% | 2,217.29 | 372.53 | 2,958.44 | 252.59 |
| 9 | 271.82 | 403.25 | 37.72 | 169.15 | 14.44 | 362.28 | 2.4% | 2,348.72 | 410.25 | 3,127.59 | 267.03 |
| 10 | 275.70 | 413.54 | 30.51 | 168.36 | 14.37 | 353.23 | 2.3% | 2,486.57 | 440.76 | 3,295.95 | 281.41 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 326.33 | 193.97 | (288.39) | (41.03) | — | 11.56 | **202.45** |
| P10 | 507.22 | 275.70 | (413.54) | (30.51) | — | 14.37 | **353.23** |
| Terminal | 519.62 | 282.59 | (400.52) | (30.63) | — | 12.68 | **383.73** |

Terminal revenue is $15,699.33 million; EBIT margin 4.5%; owner reinvestment $135.88 million; reinvestment rate 26.1506%; implied return 9.56%; balance-sheet return 9.13%.

| Component | Amount |
|---|---:|
| PV of periods 1–10 | $1,848.98m |
| Terminal value | $5,435.32m |
| PV of terminal value | $2,181.25m |
| Excess assets | $103.66m |
| Equity value | **$4,133.89m** |
| Per share | **$44.56** |
| Per share, net borrowing set to zero | **$43.27** |
| Pre-fade ratios held after P5 | $54.77 |
| `r = 8.56%` | $52.07 |
| `r = 10.56%` | $38.92 |

# O4 — Format Retrenchment

The affordability reset fails to restore traffic, new-store openings stop and then reverse, and closure/impairment economics produce a period-1 operating loss. This is an operating impairment outcome, not a default or restructuring: liquidity remains adequate and common equity stays positive.

### Income schedule

| P | End date | End stores | Unit | Comp | Revenue | Growth | EBIT margin | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 523.49 | 1.0% | (3.0)% | 9,277.40 | 1.9% | (0.42)% | (39.33) | 10.11 | — | (49.45) |
| 2 | 2028-11-15 | 523.49 | 0.0% | (2.0)% | 9,178.02 | (1.1)% | 1.0% | 91.78 | 9.76 | 20.50 | 61.51 |
| 3 | 2029-11-15 | 518.26 | (1.0)% | (1.0)% | 9,040.80 | (1.5)% | 2.0% | 180.82 | 8.99 | 42.96 | 128.87 |
| 4 | 2030-11-15 | 513.07 | (1.0)% | 0.0% | 8,950.40 | (1.0)% | 2.8% | 250.61 | 8.03 | 60.65 | 181.94 |
| 5 | 2031-11-15 | 513.07 | 0.0% | 0.5% | 8,949.95 | 0.0% | 3.5% | 313.25 | 7.28 | 76.49 | 229.48 |
| 6 | 2032-11-15 | 518.20 | 1.0% | 1.0% | 9,084.64 | 1.5% | 3.8% | 345.22 | 6.88 | 84.59 | 253.76 |
| 7 | 2033-11-15 | 525.98 | 1.5% | 1.0% | 9,290.30 | 2.3% | 4.0% | 371.61 | 6.62 | 91.25 | 273.75 |
| 8 | 2034-11-15 | 536.50 | 2.0% | 0.8% | 9,528.68 | 2.6% | 4.1% | 390.68 | 6.47 | 96.05 | 288.16 |
| 9 | 2035-11-15 | 547.23 | 2.0% | 0.5% | 9,767.84 | 2.5% | 4.2% | 410.25 | 6.50 | 100.94 | 302.81 |
| 10 | 2036-11-15 | 558.17 | 2.0% | 0.3% | 9,993.09 | 2.3% | 4.2% | 419.71 | 6.65 | 103.27 | 309.80 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC investment | Net investment | Net borrowing | Owner cash | OCF margin | PP&E | OWC | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 195.16 | 204.76 | 8.45 | 18.05 | 1.54 | (65.95) | (0.7)% | 1,255.61 | (47.43) | 1,576.80 | 134.63 |
| 2 | 211.09 | 165.20 | (4.97) | (50.86) | (4.34) | 108.03 | 1.2% | 1,209.72 | (52.40) | 1,525.94 | 130.28 |
| 3 | 207.94 | 135.61 | (6.86) | (79.19) | (6.76) | 201.30 | 2.2% | 1,137.39 | (59.26) | 1,446.75 | 123.52 |
| 4 | 196.91 | 152.16 | (4.52) | (49.27) | (4.21) | 227.00 | 2.5% | 1,092.64 | (63.78) | 1,397.48 | 119.32 |
| 5 | 187.95 | 179.00 | (0.02) | (8.97) | (0.77) | 237.68 | 2.7% | 1,083.69 | (63.81) | 1,388.51 | 118.55 |
| 6 | 186.24 | 199.86 | 6.73 | 20.36 | 1.74 | 235.13 | 2.6% | 1,097.32 | (57.07) | 1,408.87 | 120.29 |
| 7 | 185.81 | 222.97 | 10.28 | 47.44 | 4.05 | 230.35 | 2.5% | 1,134.48 | (46.79) | 1,456.31 | 124.34 |
| 8 | 187.71 | 242.98 | 11.92 | 67.19 | 5.74 | 226.71 | 2.4% | 1,189.74 | (34.87) | 1,523.50 | 130.08 |
| 9 | 188.52 | 258.85 | 11.96 | 82.29 | 7.03 | 227.55 | 2.3% | 1,260.07 | (22.91) | 1,605.78 | 137.10 |
| 10 | 189.87 | 269.81 | 11.26 | 91.21 | 7.79 | 226.38 | 2.3% | 1,340.02 | (11.65) | 1,696.99 | 144.89 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | (49.45) | 195.16 | (204.76) | (8.45) | — | 1.54 | **(65.95)** |
| P10 | 309.80 | 189.87 | (269.81) | (11.26) | — | 7.79 | **226.38** |
| Terminal | 317.38 | 194.62 | (272.87) | (12.49) | — | 7.75 | **234.38** |

Terminal revenue is $10,242.92 million; EBIT margin 4.2%; owner reinvestment $83.00 million; reinvestment rate 26.1506%; implied return 9.56%; balance-sheet return 9.14%.

| Component | Amount |
|---|---:|
| PV of periods 1–10 | $1,048.62m |
| Terminal value | $3,319.89m |
| PV of terminal value | $1,332.30m |
| Excess assets | $103.66m |
| Equity value | **$2,484.59m** |
| Unfloored/floored per share | **$26.78 / $26.78** |
| Per share, net borrowing set to zero | **$26.30** |
| Pre-fade ratios held after P5 | $27.44 |
| `r = 8.56%` | $31.40 |
| `r = 10.56%` | $23.31 |

## Fade and sensitivities

| Outcome | P5 pre-fade ratios held in sensitivity | P10 growth | Terminal growth | Base terminal return | Balance-sheet return | Base value | Pre-fade value |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | Units 9%, comp 2.5%, EBIT 7.4%, capex 3.5% | 3.75% | 2.50% | 9.56% | 9.06% | $77.85 | $98.44 |
| O2 | Units 8%, comp 1%, EBIT 6.3%, capex 3.3% | 3.70% | 2.50% | 9.56% | 9.05% | $57.66 | $66.91 |
| O3 | Units 5%, comp 1.5%, EBIT 5.5%, capex 2.9% | 2.55% | 2.50% | 9.56% | 9.13% | $44.56 | $54.77 |
| O4 | Units 0%, comp 0.5%, EBIT 3.5%, capex 2.0% | 2.31% | 2.50% | 9.56% | 9.14% | $26.78 | $27.44 |

The pre-fade sensitivity holds period-5 unit, comp, EBIT, D&A, capex and working-capital ratios through periods 6–10, then uses 2.5% terminal growth while retaining the period-5 operating and reinvestment ratios. It is not the primary valuation.

The O4 pre-fade sensitivity implies an unsupported terminal return of approximately 321% because period-5 capex is below D&A while positive growth continues. That result is a diagnostic demonstration of why the no-moat reinvestment constraint is necessary, not a plausible forecast.

Weighted sensitivities:

| Sensitivity | Per-share value |
|---|---:|
| `r = 8.56%` | $64.69 |
| Base `r = 9.56%` | **$54.68** |
| `r = 10.56%` | $47.21 |
| Net borrowing set to zero | $52.90 |
| Period-5 ratios held | $65.63 |

## Calculation control and limitations

The reproducible model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SFM/SFM-20261115T074405Z-cc6d/workings/03-model-dcf.ps1). Its SHA-256 hash at completion was `67C1EA8FF87A659A08068022B43D3AD6D6C0A7CC73737A7996EB7CC3B18E20A7`.

The decimal test returned `2 + 3 × 4 = 14`. All four outcome schedules passed checks that:

- Owner cash equals net income + D&A − capex − working-capital investment − other reinvestment + net borrowing.
- Invested capital rolls by net investment.
- Debt rolls by net borrowing.
- Terminal `g / reinvestment rate` equals 9.56%.
- Probabilities sum to exactly 1.000000000.

Material limitations:

- Sprouts does not disclose fiscal-2027 guidance, actual store count on the valuation date, the precise rate on the headquarters finance obligation, or the post-quarter balance sheet. These are the main remaining modeling judgments.
- AUV modeling necessarily aggregates mature and new stores. The $13 million first-year store target and four-year maturation curve are evidence that new and mature stores differ materially.
- The 2.5% terminal growth rate is a judgment, not company guidance.
- The balance-sheet return differs slightly from 9.56% because interest is charged on opening debt and net income does not grow in exact proportion to revenue. All calculated balance-sheet returns remain below `r`.
- Terminal value represents 53%–62% of outcome equity value, so the fade and terminal reinvestment constraint remain consequential.
- No market quote, consensus estimate, analyst target or reverse DCF entered the assumptions.

Change log: none. This is the first stage assigning per-share values; no existing outcome, probability or prior value was revised.

The probability-weighted scenario value is `(20% × $77.85) + (40% × $57.66) + (30% × $44.56) + (10% × $26.78) = $54.68 per share`.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Engagement Flywheel | 20% | **$77.85** |
| O2 | Store Resilience | 40% | **$57.66** |
| O3 | Margin Repair | 30% | **$44.56** |
| O4 | Format Retrenchment | 10% | **$26.78** |