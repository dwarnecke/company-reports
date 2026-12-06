Constants — `r = 0.0488 + 0.0441 = 0.0929` (Treasury nominal 10-year par yield, November 9, 2026; Damodaran trailing-12-month adjusted-payout implied U.S. ERP, November 1, 2026); valuation date November 9, 2026; diluted shares 961.776919 million; excess assets $458 million; `L = $698m / $832m = 83.89423077%`; schedules are USD millions except per-share amounts, transaction counts, and stated per-transaction figures.

# Opendoor Technologies Inc. — Model

## Conclusion and model-specific finding

The probability-weighted scenario value is **$0.744 per OPEN share**. This is a scenario value, not a statistical expectation or market-price comparison.

| Outcome | Main value/share | Value with net borrowing zero | Unfloored value/share |
|---|---:|---:|---:|
| O1 Transaction Platform | **$1.572** | $1.640 | $1.572 |
| O2 Scaled Hybrid | **$2.241** | $2.097 | $2.241 |
| O3 Disciplined Niche | **$0.000** | $0.073 | $(0.041) |
| O4 Dilutive Churn | **$0.000** | $0.000 | $(6.497) |
| O5 Formal Restructuring | **$0.000** | $0.000 | $(0.293) |
| **Probability-weighted** | **$0.744** | **$0.745** | — |

**Prominent consistency finding—outcomes and probabilities retained:** the Weigh-stage O1 and O2 late-period owner-cash-margin ranges cannot be carried unchanged into perpetuity without returns on new capital far above `r`, while Research found no structural moat supporting such returns. The main schedules therefore retain positive cash flow and pass the partition tests, but fade:

- O1 policy owner-cash margins from 8.21% in P8 to 4.89% in P9 and 2.04% in P10, then to competitive terminal economics.
- O2 margins from 3.72% to 2.30% and 1.35%, then to competitive terminal economics.
- Holding P7 ratios instead of fading produces $4.623 for O1 and $6.351 for O2. These are sensitivities, not the main values.

No outcome or probability changes because this is a model implication, not new evidence about which outcome occurs.

## Evidence and conventions

Online sources were retrieved November 9, 2026, approximately 16:18–16:25 CST.

- **Sourced fact**: reported by a primary source.
- **Derived**: reproduced by decimal arithmetic in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261109T213930Z-590a/workings/03-model-dcf.ps1).
- **Judgment**: an explicit forecast assumption.
- SBC remains an expense and is never added back.
- Owner cash is `net income attributable to common + D&A − capex − working-capital investment − other identified reinvestment + net borrowing`.
- Cash flows occur at each period end. Terminal value is `P11 owner cash / (r − g)` at P10.
- Excess assets enter once at valuation. Interest income on them is excluded.
- Parent debt is not separately subtracted because net income is after interest and the owner-cash bridge includes the forecast borrowing or repayment.
- The common-equity floor is zero.

### Hurdle rate

The Treasury table reports a **4.88%** nominal 10-year par yield for November 9, 2026. Damodaran reports a **4.41%** November 1, 2026 implied ERP using trailing-12-month adjusted payout; the previously reported 4.20% is explicitly the prior month. Thus:

`r = 0.0488 + 0.0441 = 0.0929`.

Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/09/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Aswath Damodaran, Equity Risk Premiums, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

## Opening invested capital and financing

The latest balance sheet is September 30, 2026. It reports $910 million unrestricted cash, $98 million restricted cash, $2.568 billion inventory, $2.364 billion asset-backed debt, $698 million carrying value of convertible notes, and $592 million book equity. The asset-backed facilities revolve with specific inventory and are generally nonrecourse outside their borrowers. They are therefore treated as operating funding rather than parent debt. [SEC, Opendoor 3Q26 Form 10-Q, balance sheet p. 3, VIE Note 4 pp. 14–15, debt Note 5 pp. 16–21](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

| Opening operating capital | Amount | Status |
|---|---:|---|
| Minimum operating cash | 500 | Research judgment |
| Inventory | 2,568 | Sourced |
| Restricted cash | 98 | Sourced |
| Less: asset-backed operating funding | (2,364) | Sourced |
| Net inventory/collateral capital | **302** | Derived |
| Non-inventory operating working capital | (42) | Derived from escrow/current assets less operating liabilities |
| Fixed and other operating assets | 72 | Derived; excludes $48 million Mainstay interest |
| **Invested capital** | **832** | Derived |
| Parent convertible debt | 698 | Sourced carrying amount |
| Operating equity | **134** | Derived |
| **L** | **83.89423077%** | `698 / 832` |

Asset-backed funding equals 92.0561% of gross inventory. Restricted cash equals 3.8162%; the resulting owner-funded collateral share is 11.7601%. The weighted disclosed rate on the September facilities is 6.7173%, derived from the individual principal balances and rates.

The notes comprise $62 million principal of 2030-A notes at 7% cash/9.48% effective interest and $650 million of 2030-B notes at 0% cash/0.45% effective interest. Both mature in 2030. [SEC, 3Q26 10-Q, Note 5 pp. 19–20](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

The model charges 1.25% on opening parent debt in P1–P3, reflecting the current weighted effective cost, then assumes:

- 7% sustainable refinancing from P4 for O1–O3.
- 12.5% from P4 for O4, using the company’s actual mezzanine-facility rate as evidence of the price available in a persistent-loss path.
- No sustainable refinancing after the O5 event.

The September filing disclosed $7.5 billion aggregate asset-backed capacity and $1.6 billion committed capacity. Two subsequent facilities increased aggregate capacity to $8.5 billion and fully committed senior capacity to $2.1 billion, with 2030 maturities. [SEC, 3Q26 10-Q, Note 5 pp. 17–18 and Subsequent Events p. 31](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm). O2 and O4 require renewals or discretionary capacity above today’s committed amount; failure to obtain it would push the future toward O3 or O5.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Discount rate | 9.29% throughout | All | Latest Treasury and Damodaran observations; sourced and derived |
| Diluted shares | 961.776919m, constant | All | Research count; no buyback accretion |
| Excess assets | $410m excess cash plus $48m Mainstay interest | All | Research judgment; Mainstay realizability is uncertain |
| Owned-home price | $380k P1, rising to $471k P10 | O1–O4 | Q3 revenue per home was $374.6k; subsequent path is judgment |
| Asset-light fee | $8.0k P1 to $11.6k P10 | O1–O4 | Judgment; company does not disclose external-product unit economics |
| Gross and cash margins | Outcome schedules below | O1–O4 | Anchored to 2021–2025 gross/contribution history and Q3 results; high uncertainty |
| Property financing | 6.7173% weighted current rate, included in cash operating margin | O1–O4 | Derived from Note 5 balances and rates |
| Warehouse funding | 92.0561% of inventory; restricted cash 3.8162% | O1–O4 | Derived from September balance sheet |
| Parent leverage | `L=83.8942%` of net investment | O1–O4 | Required common share based on opening invested capital |
| Parent interest | 1.25% P1–P3; 7% thereafter O1–O3; 12.5% O4 | O1–O4 | Current effective note costs and disclosed mezzanine rate; refinancing remains uncertain |
| SBC | $330m/$250m/$150m in P1–P3 for O1–O3; $330m/$280m/$220m O4; then 1.2%–2.0% of revenue | O1–O4 | $466m unrecognized market-RSU cost over 2.2 years plus $106m service-RSU cost over 2.4 years; new awards are a judgment. [SEC, 3Q26 10-Q, Note 10 pp. 24–25](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) |
| D&A and capex | Approximately 0.4%–0.7% of revenue, fading to 0.5%–0.7% | O1–O4 | Five-year D&A 0.5%–1.0%; capex 0.2%–0.5%; later replacement requirement is judgment |
| Tax | 24% combined rate; NOL deduction capped at 80% of positive pretax income | O1–O4 | $3.0bn federal NOL at FY25; current-year additions omitted conservatively. [SEC, FY2025 10-K, Income Taxes Note, p. 109](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) |
| Terminal growth | O1/O2 2.5%; O3 2.0%; O4 1.5% | O1–O4 | Judgment; each is within two percentage points of P10 revenue growth |
| Terminal return | O1/O2 9.0%; O3 6.5%; O4 negative | O1–O4 | Held at or below `r`; no structural moat supports a premium |
| O5 event | P3 representative event; zero common recovery | O5 | Judgment within O5’s P1–P10 event window; saleable collateral supports lenders, not necessarily common |

The model includes no separate acquisition or dividend forecast. Owners fund residual shortfalls without a change in the stipulated share count.

## Period 1

### Timing and components

P1 covers November 10, 2026 through November 9, 2027. Only 52 of 92 days in Q4 remain after valuation. The Q4 revenue floor is derived as `2025 Q4 revenue $736m × 1.40 = $1,030.4m`; the remaining guided component is `1,030.4 × 52/92 = $582.4m`. The rest is 313/365 of the outcome’s implied calendar-2027 revenue.

| Outcome | Remaining Q4 component | 313-day 2027 component | Implied full-year 2027 | P1 revenue |
|---|---:|---:|---:|---:|
| O1 | 582.4 | 4,397.6 | 5,128.2 | **4,980.0** |
| O2 | 582.4 | 4,951.6 | 5,774.2 | **5,534.0** |
| O3 | 582.4 | 3,545.6 | 4,134.6 | **4,128.0** |
| O4 | 582.4 | 4,693.6 | 5,473.4 | **5,276.0** |
| O5 | 582.4 | 3,917.6 | 4,568.4 | **4,500.0** |

Q3 reported $1.022 billion revenue, 2,728 homes sold, 4,865 purchased, 7,596 ending inventory, and 1,780 homes under purchase contract. Q4 guidance was at least 40% revenue growth, sequentially lower contribution-profit dollars, adjusted EBITDA loss of $70–$85 million, and approximately $90 million SBC. [SEC, Opendoor 3Q26 earnings release, Selected Highlights and Guide Posts](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).

### Guidance and run-rate comparison

“Margin” below is the model’s cash operating margin after warehouse financing but before SBC, D&A, and parent interest. The closest disclosed comparator is adjusted EBITDA margin; the definitions are not identical.

| Outcome | Metric | P1 forecast | Guidance | Latest-quarter annualized | Management target/contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 4,980.0 | Q4 floor annualized: 4,121.6 | 4,088.0 | No signed P1 revenue target |
| O1 | Margin | (0.50)% | Q4 approximately (8.25)% to (6.79)% | Q3 adj. EBITDA (3.0)% | ANI-positive twelve-month forward target; company says behind |
| O1 | Capex | 19.9 | None | 16.0 | None |
| O1 | D&A | 34.9 | None | 32.0 | None |
| O1 | Tax | 0.0 | None | 4.0 | None |
| O2 | Revenue | 5,534.0 | 4,121.6 | 4,088.0 | No signed P1 revenue target |
| O2 | Margin | 0.00% | (8.25)% to (6.79)% | (3.0)% | ANI target, now behind |
| O2 | Capex | 22.1 | None | 16.0 | None |
| O2 | D&A | 38.7 | None | 32.0 | None |
| O2 | Tax | 0.0 | None | 4.0 | None |
| O3 | Revenue | 4,128.0 | 4,121.6 | 4,088.0 | No signed P1 revenue target |
| O3 | Margin | (1.00)% | (8.25)% to (6.79)% | (3.0)% | ANI target, now behind |
| O3 | Capex | 16.5 | None | 16.0 | None |
| O3 | D&A | 28.9 | None | 32.0 | None |
| O3 | Tax | 0.0 | None | 4.0 | None |
| O4 | Revenue | 5,276.0 | 4,121.6 | 4,088.0 | No signed P1 revenue target |
| O4 | Margin | (3.00)% | (8.25)% to (6.79)% | (3.0)% | ANI target, now behind |
| O4 | Capex | 26.4 | None | 16.0 | None |
| O4 | D&A | 36.9 | None | 32.0 | None |
| O4 | Tax | 0.0 | None | 4.0 | None |
| O5 | Revenue | 4,500.0 | 4,121.6 | 4,088.0 | No signed P1 revenue target |
| O5 | Margin | (5.00)% | (8.25)% to (6.79)% | (3.0)% | Target not achieved before event |
| O5 | Capex | 22.5 | None | 16.0 | None |
| O5 | D&A | 31.5 | None | 32.0 | None |
| O5 | Tax | 0.0 | None | 4.0 | None |

Q3 capex was derived as `9M26 $13m − 1H26 $9m = $4m`, or $16 million annualized. Cash-flow D&A was `9M26 $24m − 1H26 $16m = $8m`, or $32 million annualized. Sources: [SEC, 3Q26 10-Q, cash-flow statement p. 8 and PP&E Note 7 p. 23](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm); [SEC, 2Q26 10-Q, cash-flow statement and PP&E Note 7](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000021/open-20260630.htm).

O1, O2, and O4 revenue exceed the annualized Q4 floor and Q3 run rate by more than 10% because Q3 purchases exceeded sales by 2,137 homes, 7,596 homes were already in inventory, 1,780 more were under contract, and management guided to at least 40% Q4 growth. These remain outcome judgments rather than company forecasts.

The margin improvements reflect that only 52 guided Q4 days enter P1 and the remainder assumes current repriced cohorts clear. The Q3 release explicitly says the company is behind its ANI objective, so the former target does not override the forecast. Capex differences primarily follow revenue and product scale. Taxes are zero because every path starts with losses and a $3.0 billion sourced federal NOL.

The unreported October 1–November 9 balance-sheet movement is not treated as a future receipt. With no sourced valuation-date balance sheet, the September 30 balances are held as the November 9 opening proxy. Any difference is an unresolved limitation; no additional cash or inventory is invented, and the Research-stage $458 million excess-asset amount is retained.

## Common period dates

| Period | End date |
|---|---|
| P1 | 2027-11-09 |
| P2 | 2028-11-09 |
| P3 | 2029-11-09 |
| P4 | 2030-11-09 |
| P5 | 2031-11-09 |
| P6 | 2032-11-09 |
| P7 | 2033-11-09 |
| P8 | 2034-11-09 |
| P9 | 2035-11-09 |
| P10 | 2036-11-09 |

# O1 — Transaction Platform

Asset-light completed transactions rise from 5,000 to 125,000 while owned-home sales fall from 13,000 to 8,500. The path passes O1’s majority, contribution, scale, and owner-cash tests. Main value is **$1.572 per share**; with net borrowing set to zero it is **$1.640** because the main path repays parent debt as inventory capital declines.

### Segment drivers

| P | Owned homes | Price, $k | Owned revenue | Asset-light transactions | Fee, $k | Fee revenue | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,000 | 380.0 | 4,940.0 | 5,000 | 8.0 | 40.0 | 4,980.0 |
| 2 | 12,500 | 388.0 | 4,850.0 | 10,000 | 8.4 | 84.0 | 4,934.0 |
| 3 | 12,000 | 397.0 | 4,764.0 | 20,000 | 8.8 | 176.0 | 4,940.0 |
| 4 | 11,500 | 406.0 | 4,669.0 | 35,000 | 9.2 | 322.0 | 4,991.0 |
| 5 | 11,000 | 416.0 | 4,576.0 | 50,000 | 9.6 | 480.0 | 5,056.0 |
| 6 | 10,500 | 426.0 | 4,473.0 | 65,000 | 10.0 | 650.0 | 5,123.0 |
| 7 | 10,000 | 437.0 | 4,370.0 | 80,000 | 10.4 | 832.0 | 5,202.0 |
| 8 | 9,500 | 448.0 | 4,256.0 | 95,000 | 10.8 | 1,026.0 | 5,282.0 |
| 9 | 9,000 | 459.0 | 4,131.0 | 110,000 | 11.2 | 1,232.0 | 5,363.0 |
| 10 | 8,500 | 471.0 | 4,003.5 | 125,000 | 11.6 | 1,450.0 | 5,453.5 |

### Income schedule

Cash operating income is after modeled warehouse financing but before SBC, D&A, and parent interest.

| P | Revenue | Gross profit | Cash operating income | SBC | D&A | EBIT | Parent interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,980.0 | 348.6 | (24.9) | 330.0 | 34.9 | (389.8) | 8.7 | 0.0 | (398.5) |
| 2 | 4,934.0 | 444.1 | 98.7 | 250.0 | 34.5 | (185.9) | 8.1 | 0.0 | (194.0) |
| 3 | 4,940.0 | 592.8 | 247.0 | 150.0 | 32.1 | 64.9 | 7.7 | 2.7 | 54.5 |
| 4 | 4,991.0 | 748.7 | 399.3 | 59.9 | 29.9 | 309.4 | 40.2 | 12.9 | 256.3 |
| 5 | 5,056.0 | 910.1 | 530.9 | 60.7 | 27.8 | 442.4 | 38.4 | 19.4 | 384.6 |
| 6 | 5,123.0 | 1,024.6 | 614.8 | 61.5 | 25.6 | 527.7 | 37.1 | 23.5 | 467.0 |
| 7 | 5,202.0 | 1,092.4 | 676.3 | 62.4 | 26.0 | 587.8 | 36.5 | 26.5 | 524.8 |
| 8 | 5,282.0 | 1,056.4 | 581.0 | 63.4 | 26.4 | 491.2 | 36.4 | 21.8 | 433.0 |
| 9 | 5,363.0 | 965.3 | 402.2 | 64.4 | 26.8 | 311.1 | 36.2 | 13.2 | 261.6 |
| 10 | 5,453.5 | 818.0 | 245.4 | 65.4 | 27.3 | 152.7 | 36.1 | 5.6 | 111.0 |

### Owner-cash bridge

Negative working-capital or other-reinvestment figures are releases.

| P | Net income | +D&A | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing cash | Policy owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (398.5) | 34.9 | 19.9 | (17.8) | (23.1) | (46.8) | (342.6) | (389.5) | (7.82)% |
| 2 | (194.0) | 34.5 | 22.2 | 5.5 | (39.3) | (38.7) | (147.8) | (186.6) | (3.78)% |
| 3 | 54.5 | 32.1 | 24.7 | 4.9 | (43.5) | (38.6) | 100.5 | 61.9 | 1.25% |
| 4 | 256.3 | 29.9 | 27.5 | 4.5 | (31.4) | (24.6) | 285.7 | 261.1 | 5.23% |
| 5 | 384.6 | 27.8 | 30.3 | 4.5 | (30.2) | (19.5) | 407.8 | 388.3 | 7.68% |
| 6 | 467.0 | 25.6 | 30.7 | 4.6 | (18.8) | (7.6) | 476.1 | 468.5 | 9.15% |
| 7 | 524.8 | 26.0 | 31.2 | 4.6 | (12.9) | (2.6) | 527.9 | 525.3 | 10.10% |
| 8 | 433.0 | 26.4 | 31.7 | 4.8 | (12.7) | (2.2) | 435.6 | 433.4 | 8.21% |
| 9 | 261.6 | 26.8 | 32.2 | (0.4) | (7.5) | (2.1) | 264.2 | 262.1 | 4.89% |
| 10 | 111.0 | 27.3 | 32.7 | (0.5) | (7.3) | (1.9) | 113.3 | 111.4 | 2.04% |

### Operating balance sheet

Operating cash is held at $500 million.

| P | Gross inventory | Warehouse funding | Net collateral capital | Other NWC | Fixed assets | Invested capital | Parent debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,371.2 | 2,182.8 | 278.9 | (59.8) | 57.1 | 776.2 | 651.2 | 125.0 |
| 2 | 2,037.0 | 1,875.2 | 239.6 | (54.3) | 44.8 | 730.0 | 612.4 | 117.6 |
| 3 | 1,667.4 | 1,534.9 | 196.1 | (49.4) | 37.4 | 684.0 | 573.8 | 110.2 |
| 4 | 1,400.7 | 1,289.4 | 164.7 | (44.9) | 35.0 | 654.6 | 549.2 | 105.4 |
| 5 | 1,144.0 | 1,053.1 | 134.5 | (40.4) | 37.5 | 631.4 | 529.7 | 101.7 |
| 6 | 984.1 | 905.9 | 115.7 | (35.9) | 42.6 | 622.3 | 522.1 | 100.2 |
| 7 | 874.0 | 804.6 | 102.8 | (31.2) | 47.8 | 619.2 | 519.5 | 99.7 |
| 8 | 766.1 | 705.2 | 90.1 | (26.4) | 53.1 | 616.6 | 517.3 | 99.3 |
| 9 | 702.3 | 646.5 | 82.6 | (26.8) | 58.4 | 614.1 | 515.2 | 98.9 |
| 10 | 640.6 | 589.7 | 75.3 | (27.3) | 63.9 | 611.8 | 513.3 | 98.5 |

### Partition tests

Formal-event flag is zero in every period.

| P | Asset-light share | Total transactions | Asset-light contribution | Pre-financing cash | Policy cash | Final O1 pass |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 27.78% | 18,000 | (4.0) | (342.6) | (389.5) | — |
| 2 | 44.44% | 22,500 | 0.0 | (147.8) | (186.6) | — |
| 3 | 62.50% | 32,000 | 17.6 | 100.5 | 61.9 | — |
| 4 | 75.27% | 46,500 | 64.4 | 285.7 | 261.1 | — |
| 5 | 81.97% | 61,000 | 144.0 | 407.8 | 388.3 | — |
| 6 | 86.09% | 75,500 | 227.5 | 476.1 | 468.5 | — |
| 7 | 88.89% | 90,000 | 332.8 | 527.9 | 525.3 | — |
| 8 | 90.91% | 104,500 | 410.4 | 435.6 | 433.4 | — |
| 9 | 92.44% | 119,000 | 431.2 | 264.2 | 262.1 | — |
| 10 | 93.63% | 133,500 | 435.0 | 113.3 | 111.4 | **1** |

P9 and P10 asset-light shares exceed 50%; P10 transactions exceed P1; asset-light contribution is positive; P8–P10 aggregate pre-financing cash is $813.1 million; and P10 policy cash is positive.

# O2 — Scaled Hybrid

Owned-risk transactions remain the majority and P10 transactions are 2.6 times P1. Main value is **$2.241 per share**; net-borrowing-zero value is **$2.097**.

### Segment drivers

| P | Owned homes | Price, $k | Owned revenue | Asset-light transactions | Fee, $k | Fee revenue | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,500 | 380 | 5,510.0 | 3,000 | 8.0 | 24.0 | 5,534.0 |
| 2 | 18,000 | 388 | 6,984.0 | 5,000 | 8.4 | 42.0 | 7,026.0 |
| 3 | 22,000 | 397 | 8,734.0 | 7,000 | 8.8 | 61.6 | 8,795.6 |
| 4 | 25,000 | 406 | 10,150.0 | 9,000 | 9.2 | 82.8 | 10,232.8 |
| 5 | 27,000 | 416 | 11,232.0 | 11,000 | 9.6 | 105.6 | 11,337.6 |
| 6 | 28,500 | 426 | 12,141.0 | 12,500 | 10.0 | 125.0 | 12,266.0 |
| 7 | 29,500 | 437 | 12,891.5 | 13,500 | 10.4 | 140.4 | 13,031.9 |
| 8 | 30,000 | 448 | 13,440.0 | 14,000 | 10.8 | 151.2 | 13,591.2 |
| 9 | 30,300 | 459 | 13,907.7 | 14,500 | 11.2 | 162.4 | 14,070.1 |
| 10 | 30,500 | 471 | 14,365.5 | 15,000 | 11.6 | 174.0 | 14,539.5 |

### Income schedule

| P | Revenue | Gross profit | Cash operating income | SBC | D&A | EBIT | Parent interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,534.0 | 387.4 | 0.0 | 330.0 | 38.7 | (368.7) | 8.7 | 0.0 | (377.5) |
| 2 | 7,026.0 | 597.2 | 175.7 | 250.0 | 49.2 | (123.5) | 8.4 | 0.0 | (131.9) |
| 3 | 8,795.6 | 835.6 | 395.8 | 150.0 | 57.2 | 188.6 | 8.5 | 8.6 | 171.5 |
| 4 | 10,232.8 | 1,074.4 | 614.0 | 122.8 | 61.4 | 429.8 | 48.6 | 18.3 | 362.9 |
| 5 | 11,337.6 | 1,247.1 | 793.6 | 136.1 | 62.4 | 595.2 | 48.3 | 26.3 | 520.6 |
| 6 | 12,266.0 | 1,349.3 | 920.0 | 147.2 | 61.3 | 711.4 | 48.2 | 31.8 | 631.4 |
| 7 | 13,031.9 | 1,433.5 | 977.4 | 156.4 | 65.2 | 755.9 | 48.7 | 33.9 | 673.2 |
| 8 | 13,591.2 | 1,427.1 | 815.5 | 163.1 | 68.0 | 584.4 | 49.6 | 25.7 | 509.1 |
| 9 | 14,070.1 | 1,266.3 | 633.2 | 168.8 | 70.4 | 394.0 | 50.7 | 16.5 | 326.8 |
| 10 | 14,539.5 | 1,090.5 | 508.9 | 174.5 | 72.7 | 261.7 | 51.6 | 10.1 | 200.0 |

### Owner-cash bridge

| P | Net income | +D&A | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing cash | Policy owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (377.5) | 38.7 | 22.1 | (24.4) | 9.0 | (26.8) | (345.5) | (372.3) | (6.73)% |
| 2 | (131.9) | 49.2 | 31.6 | (10.9) | 42.1 | 11.5 | (145.6) | (134.1) | (1.91)% |
| 3 | 171.5 | 57.2 | 44.0 | (10.7) | 37.1 | 11.1 | 158.2 | 169.3 | 1.92% |
| 4 | 362.9 | 61.4 | 56.3 | (14.4) | 15.5 | (3.3) | 366.9 | 363.6 | 3.55% |
| 5 | 520.6 | 62.4 | 68.0 | (11.0) | 3.6 | (1.5) | 522.4 | 520.9 | 4.59% |
| 6 | 631.4 | 61.3 | 73.6 | (9.3) | 4.6 | 6.3 | 623.8 | 630.1 | 5.14% |
| 7 | 673.2 | 65.2 | 78.2 | (7.7) | 10.4 | 13.3 | 657.4 | 670.7 | 5.15% |
| 8 | 509.1 | 68.0 | 81.5 | (5.6) | 10.2 | 15.2 | 491.0 | 506.2 | 3.72% |
| 9 | 326.8 | 70.4 | 84.4 | (4.8) | 6.9 | 13.6 | 310.6 | 324.2 | 2.30% |
| 10 | 200.0 | 72.7 | 87.2 | (4.7) | 14.5 | 20.5 | 175.6 | 196.1 | 1.35% |

### Operating balance sheet

| P | Gross inventory | Warehouse funding | Net collateral capital | Other NWC | Fixed assets | Invested capital | Parent debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,644.8 | 2,434.7 | 311.0 | (66.4) | 55.4 | 800.0 | 671.2 | 128.8 |
| 2 | 3,003.1 | 2,764.6 | 353.1 | (77.3) | 37.8 | 813.7 | 682.7 | 131.1 |
| 3 | 3,318.9 | 3,055.3 | 390.2 | (88.0) | 24.6 | 827.0 | 693.8 | 133.2 |
| 4 | 3,451.0 | 3,176.9 | 405.7 | (102.3) | 19.5 | 823.0 | 690.5 | 132.6 |
| 5 | 3,481.9 | 3,205.3 | 409.3 | (113.4) | 25.1 | 821.3 | 689.0 | 132.3 |
| 6 | 3,520.9 | 3,241.2 | 413.9 | (122.7) | 37.4 | 828.9 | 695.4 | 133.5 |
| 7 | 3,609.6 | 3,322.9 | 424.3 | (130.3) | 50.4 | 844.7 | 708.6 | 136.0 |
| 8 | 3,696.0 | 3,402.4 | 434.5 | (135.9) | 63.9 | 862.8 | 723.9 | 139.0 |
| 9 | 3,755.1 | 3,456.8 | 441.4 | (140.7) | 77.9 | 879.1 | 737.5 | 141.6 |
| 10 | 3,878.7 | 3,570.6 | 455.9 | (145.4) | 92.4 | 903.4 | 757.9 | 145.5 |

### Partition tests

Formal-event flag is zero in all periods.

| P | Owned-risk share | Transactions | Pre-financing cash | Policy cash | Final O2 pass |
|---|---:|---:|---:|---:|---:|
| 1 | 82.86% | 17,500 | (345.5) | (372.3) | — |
| 2 | 78.26% | 23,000 | (145.6) | (134.1) | — |
| 3 | 75.86% | 29,000 | 158.2 | 169.3 | — |
| 4 | 73.53% | 34,000 | 366.9 | 363.6 | — |
| 5 | 71.05% | 38,000 | 522.4 | 520.9 | — |
| 6 | 69.51% | 41,000 | 623.8 | 630.1 | — |
| 7 | 68.60% | 43,000 | 657.4 | 670.7 | — |
| 8 | 68.18% | 44,000 | 491.0 | 506.2 | — |
| 9 | 67.63% | 44,800 | 310.6 | 324.2 | — |
| 10 | 67.03% | 45,500 | 175.6 | 196.1 | **1** |

P10 owned-risk share exceeds 50%; P10 transactions exceed twice P1’s 17,500; aggregate P8–P10 pre-financing cash is $977.2 million; and P10 policy cash is positive.

# O3 — Disciplined Niche

Owned-home volume contracts and inventory is released. The company becomes marginally self-funded but never satisfies O1 or O2. The main value is **$0 after the common-equity floor**, versus an unfloored $(0.041) per share. Setting net borrowing to zero produces $0.073 because the base path repays parent debt during contraction.

### Segment and income schedule

| P | Owned homes | Asset-light tx | Revenue | Gross profit | Cash operating income | SBC | D&A | EBIT | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,800 | 3,000 | 4,128.0 | 268.3 | (41.3) | 330.0 | 28.9 | (400.2) | 8.7 | 0.0 | (408.9) |
| 2 | 9,500 | 3,500 | 3,715.4 | 278.7 | 37.2 | 250.0 | 26.0 | (238.9) | 7.5 | 0.0 | (246.3) |
| 3 | 8,500 | 4,000 | 3,409.7 | 272.8 | 85.2 | 150.0 | 22.2 | (86.9) | 7.0 | 0.0 | (93.9) |
| 4 | 7,800 | 4,500 | 3,208.2 | 272.7 | 112.3 | 48.1 | 19.2 | 44.9 | 37.0 | 0.4 | 7.5 |
| 5 | 7,400 | 5,000 | 3,126.4 | 265.7 | 125.1 | 46.9 | 18.8 | 59.4 | 35.8 | 1.1 | 22.4 |
| 6 | 7,200 | 5,200 | 3,119.2 | 265.1 | 124.8 | 46.8 | 18.7 | 59.3 | 35.2 | 1.2 | 22.9 |
| 7 | 7,100 | 5,400 | 3,158.9 | 268.5 | 126.4 | 47.4 | 19.0 | 60.0 | 34.9 | 1.2 | 23.9 |
| 8 | 7,050 | 5,500 | 3,217.8 | 257.4 | 120.7 | 48.3 | 19.3 | 53.1 | 34.9 | 0.9 | 17.3 |
| 9 | 7,000 | 5,600 | 3,275.7 | 245.7 | 117.9 | 49.1 | 19.7 | 49.1 | 34.9 | 0.7 | 13.5 |
| 10 | 7,000 | 5,700 | 3,363.1 | 235.4 | 117.7 | 50.4 | 20.2 | 47.1 | 35.0 | 0.6 | 11.5 |

### Owner-cash bridge and balance sheet

| P | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing cash | Owner cash | Margin | Inventory | Warehouse | IC | Parent debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16.5 | (7.5) | (99.3) | (100.0) | (289.7) | (389.7) | (9.44)% | 1,723.7 | 1,586.8 | 712.8 | 598.0 |
| 2 | 14.9 | 8.7 | (46.7) | (41.2) | (197.2) | (238.4) | (6.42)% | 1,327.0 | 1,221.5 | 663.7 | 556.8 |
| 3 | 15.3 | 6.8 | (33.0) | (27.7) | (60.8) | (88.6) | (2.60)% | 1,046.1 | 963.0 | 630.6 | 529.0 |
| 4 | 16.0 | 5.2 | (22.5) | (17.2) | 28.0 | 10.8 | 0.34% | 855.0 | 787.1 | 610.1 | 511.9 |
| 5 | 17.2 | 3.9 | (13.7) | (9.5) | 33.8 | 24.3 | 0.78% | 738.8 | 680.1 | 598.8 | 502.3 |
| 6 | 18.7 | 3.2 | (7.5) | (3.7) | 27.3 | 23.6 | 0.76% | 674.8 | 621.2 | 594.4 | 498.7 |
| 7 | 19.0 | 2.9 | (2.7) | 0.1 | 23.8 | 23.9 | 0.76% | 651.6 | 599.8 | 594.6 | 498.8 |
| 8 | 19.3 | 2.9 | (2.3) | 0.4 | 16.8 | 17.2 | 0.54% | 631.7 | 581.5 | 595.1 | 499.2 |
| 9 | 19.7 | (0.3) | 1.3 | 0.8 | 12.5 | 13.3 | 0.41% | 642.6 | 591.6 | 596.1 | 500.1 |
| 10 | 20.2 | (0.4) | 2.0 | 1.3 | 10.0 | 11.3 | 0.33% | 659.4 | 607.0 | 597.6 | 501.4 |

Formal-event flag is zero. Asset-light share reaches only 44.88%; transactions fall from 13,800 to 12,700, so O1 and O2 fail. P8–P10 aggregate pre-financing cash is positive $39.3 million and P10 policy cash is positive, so the O3 pass flag is **1**.

# O4 — Dilutive Churn

Revenue grows, but contribution fails to cover operating expense, SBC, and financing. The business remains legally operating and uses continued parent financing, making it the partition residual. Both reported and net-borrowing-zero values are **$0** after the equity floor.

### Segment and income schedule

| P | Owned homes | Asset-light tx | Revenue | Gross profit | Cash operating income | SBC | D&A | EBIT | Interest | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,800 | 4,000 | 5,276.0 | 263.8 | (158.3) | 330.0 | 36.9 | (525.2) | 8.7 | (533.9) |
| 2 | 15,000 | 5,000 | 5,862.0 | 322.4 | (146.6) | 280.0 | 41.0 | (467.6) | 8.6 | (476.2) |
| 3 | 16,000 | 6,500 | 6,409.2 | 384.6 | (128.2) | 220.0 | 41.7 | (389.8) | 8.8 | (398.7) |
| 4 | 17,000 | 8,000 | 6,975.6 | 418.5 | (104.6) | 139.5 | 41.9 | (286.0) | 89.4 | (375.4) |
| 5 | 18,000 | 9,500 | 7,579.2 | 454.8 | (113.7) | 151.6 | 45.5 | (310.7) | 92.2 | (403.0) |
| 6 | 18,500 | 11,000 | 7,991.0 | 479.5 | (119.9) | 159.8 | 47.9 | (327.6) | 95.2 | (422.8) |
| 7 | 19,000 | 12,500 | 8,433.0 | 463.8 | (168.7) | 168.7 | 50.6 | (387.9) | 97.6 | (485.5) |
| 8 | 19,200 | 14,000 | 8,752.8 | 437.6 | (218.8) | 175.1 | 52.5 | (446.4) | 100.2 | (546.6) |
| 9 | 19,400 | 15,000 | 9,072.6 | 408.3 | (272.2) | 181.5 | 54.4 | (508.1) | 102.6 | (610.7) |
| 10 | 19,500 | 16,000 | 9,370.1 | 374.8 | (328.0) | 187.4 | 56.2 | (571.6) | 105.1 | (676.7) |

Taxes are zero throughout because pretax income remains negative.

### Owner-cash bridge and balance sheet

| P | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing cash | Owner cash | Margin | Inventory | Warehouse | IC | Parent debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 26.4 | (21.3) | 18.7 | (11.1) | (520.8) | (531.8) | (10.08)% | 2,726.9 | 2,510.3 | 818.8 | 686.9 |
| 2 | 29.3 | (1.2) | 35.2 | 18.7 | (498.5) | (479.8) | (8.18)% | 3,026.4 | 2,786.0 | 841.2 | 705.7 |
| 3 | 35.3 | 0.4 | 17.6 | 9.7 | (410.2) | (400.5) | (6.25)% | 3,176.0 | 2,923.7 | 852.7 | 715.4 |
| 4 | 41.9 | (5.7) | 32.3 | 22.4 | (402.1) | (379.7) | (5.44)% | 3,451.0 | 3,176.9 | 879.4 | 737.8 |
| 5 | 45.5 | (6.0) | 34.5 | 23.8 | (431.4) | (407.5) | (5.38)% | 3,744.0 | 3,446.6 | 907.8 | 761.6 |
| 6 | 51.9 | (4.1) | 23.1 | 19.3 | (445.8) | (426.5) | (5.34)% | 3,940.5 | 3,627.5 | 930.8 | 780.9 |
| 7 | 54.8 | (4.4) | 24.8 | 20.6 | (510.1) | (489.5) | (5.80)% | 4,151.5 | 3,821.7 | 955.4 | 801.5 |
| 8 | 61.3 | (3.2) | 17.6 | 19.4 | (569.7) | (550.3) | (6.29)% | 4,300.8 | 3,959.1 | 978.5 | 820.9 |
| 9 | 63.5 | (3.2) | 17.8 | 19.9 | (634.4) | (614.5) | (6.77)% | 4,452.3 | 4,098.6 | 1,002.2 | 840.8 |
| 10 | 65.6 | (3.0) | 16.5 | 19.2 | (699.5) | (680.4) | (7.26)% | 4,592.3 | 4,227.4 | 1,025.1 | 860.0 |

Formal-event flag is zero. P8–P10 aggregate pre-financing cash is negative $1.904 billion and P10 owner cash is negative. O1–O3 therefore fail and the O4 residual assignment flag is **1**.

# O5 — Formal Restructuring

The representative path assumes a qualifying event at P3, no distributions before the event, owner funding of $450 million, $300 million, and $100 million at the ends of P1–P3, and zero common recovery.

| P | Event flag | Owner receipt/(funding) | Common recovery | Assignment |
|---|---:|---:|---:|---|
| 1 | 0 | (450) | — | Not yet |
| 2 | 0 | (300) | — | Not yet |
| 3 | 1 | (100) | 0 | **O5; absorbing** |
| 4–10 | 1 | — | 0 | O5 remains assigned |

The present value of funding is $(739.5) million. Adding $458 million excess assets gives unfloored equity of $(281.5) million, or $(0.293) per share. The common-equity floor produces **$0**. Zero recovery is a judgment: the event definition already requires contractual impairment of common, while the saleable inventory and nonrecourse facilities primarily protect collateral lenders.

# Terminal schedules and valuation

## Terminal year

| Line | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| Revenue | 5,589.8 | 14,903.0 | 3,430.4 | 9,510.7 |
| Growth | 2.50% | 2.50% | 2.00% | 1.50% |
| Cash operating margin | 3.00% | 2.42% | 3.59% | (3.50)% |
| SBC | 67.1 | 178.8 | 51.5 | 190.2 |
| D&A | 27.9 | 74.5 | 20.6 | 57.1 |
| Capex | 33.5 | 89.4 | 20.6 | 66.6 |
| Working-capital investment | (0.7) | (3.6) | (0.3) | (1.4) |
| Net-inventory reinvestment | 1.9 | 11.4 | 1.6 | 8.1 |
| Competitive-capacity reinvestment | 8.5 | 0.0 | 10.7 | 0.0 |
| Total net investment | 15.3 | 22.7 | 12.0 | 16.2 |
| Net borrowing | 12.8 | 19.0 | 10.0 | 13.6 |
| Terminal owner cash | 25.3 | 37.3 | 10.2 | (690.3) |
| Reinvestment rate | 27.78% | 27.88% | 30.77% | Not meaningful |
| `g / reinvestment rate` | 9.00% | 8.97% | 6.50% | Negative |
| Balance-sheet return on capital | 9.00% | 9.00% | 6.50% | Negative |
| Comparison with `r=9.29%` | Below | Below | Below | Below |

“Competitive-capacity reinvestment” is the explicitly identified terminal amount needed for growth without assuming unsupported excess returns. It represents the economic capital needed to replace eroded data, channel, risk-management, and operating advantages beyond the balance-sheet capex and collateral investment. It is not an acquisition.

## DCF and sensitivities

| Outcome | PV P1–P10 cash | Terminal value at P10 | PV terminal | Excess assets | Unfloored equity | Main/share | `r−100bp` | `r+100bp` | P7 ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 900.5 | 372.5 | 153.2 | 458.0 | 1,511.7 | **1.572** | 1.699 | 1.463 | 4.623 |
| O2 | 1,470.7 | 549.9 | 226.2 | 458.0 | 2,154.9 | **2.241** | 2.420 | 2.088 | 6.351 |
| O3 | (555.1) | 140.6 | 57.8 | 458.0 | (39.3) | **0.000** | 0.000 | 0.000 | 0.048 |
| O4 | (3,062.3) | (8,860.8) | (3,644.8) | 458.0 | (6,249.0) | **0.000** | 0.000 | 0.000 | 0.000 |
| O5 | (739.5) | 0.0 | 0.0 | 458.0 | (281.5) | **0.000** | 0.000 | 0.000 | N/A |
| **Weighted** | — | — | — | — | — | **0.744** | **0.804** | **0.694** | **2.151** |

The P7-ratio sensitivity holds P7 gross margin, cash margin, D&A, capex, working-capital, inventory, and recurring-SBC ratios through P8–terminal. It demonstrates how much of O1 and O2 value would depend on assuming their outcome-dependent operating advantages persist indefinitely.

## Limitations and unresolved model questions

- The company does not disclose standalone listing, external title, mortgage, or Cash Now, More Later unit economics. Asset-light fee and contribution assumptions are therefore judgments.
- The September balance sheet is the latest sourced opening point; October 1–November 9 cash and inventory movements cannot be established.
- $2.1 billion of post-quarter senior capacity is fully committed, while O2 and O4 eventually require larger warehouse balances. Aggregate capacity is sufficient, but lender discretion and future covenants remain decisive.
- The $48 million Mainstay interest is nonmarketable. If it cannot be realized, each unfloored outcome value falls by approximately `$48m / 961.776919m = $0.050/share`, subject to the zero floor.
- Constant shares follow the prompt. Actual recurring funding in O4 would probably dilute common owners; holding shares constant while owners fund deficits is therefore favorable to O4, yet its value still floors at zero.
- O1 and O2 fee economics, O2 underwriting advantage, and terminal competitive reinvestment remain the largest valuation sensitivities.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — first DCF value established | O1 | 16% → 16% | Not modeled → $1.572 |
| M2 — first DCF value established | O2 | 22% → 22% | Not modeled → $2.241 |
| M3 — interim losses exceed terminal value; equity floor binds | O3 | 29% → 29% | Not modeled → $0.000 |
| M4 — chronic funding path has negative unfloored equity | O4 | 21% → 21% | Not modeled → $0.000 |
| M5 — zero-recovery representative restructuring | O5 | 12% → 12% | Not modeled → $0.000 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Transaction Platform | 16% | **$1.572** |
| O2 | Scaled Hybrid | 22% | **$2.241** |
| O3 | Disciplined Niche | 29% | **$0.000** |
| O4 | Dilutive Churn | 21% | **$0.000** |
| O5 | Formal Restructuring | 12% | **$0.000** |
| **Weighted** | **Scenario value** | **100%** | **$0.744** |