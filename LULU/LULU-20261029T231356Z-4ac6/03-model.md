# LULU model stage

**Valuation date:** 2026-10-29. **Security:** lululemon athletica inc. common stock, Nasdaq Global Select Market, ticker LULU. **Currency:** USD millions except per-share values. **Forecast periods:** P1-P10 are the twelve months ending 2027-10-29 through 2036-10-29; receipts occur at each period end. **Result:** probability-weighted scenario value **$122.1727 per share [D]**.

`[S]` is a sourced fact, `[D]` a reproduced decimal calculation, and `[J]` a judgment. Unless stated otherwise, every forecast and valuation cell is `[D]` from the `[J]` assumptions in the register. Probabilities remain the weigh-stage judgments; no market quote, consensus, analyst estimate, price target, desired result, or reverse DCF entered an assumption.

## Findings and consistency checks

- The five retained paths value at **$161.1277 Product Renewal, $129.1771 Global Rebalance, $119.6442 Managed Maturity, $54.2376 Brand Erosion, and $1.5809 Solvency Event per share [D]**. The last value includes pre-event owner cash and research’s excess cash but gives common stock zero recovery at the formal event [J].
- The probability-weighted calculation is `0.30 × 161.1277 + 0.25 × 129.1771 + 0.27 × 119.6442 + 0.17 × 54.2376 + 0.01 × 1.5809 = 122.1727 [D]`. Probabilities add to exactly 1.00 [D].
- The latest evidence does not contradict an outcome or probability. The 2026-10-07 product/operations reorganization makes O1’s mechanism concrete but is not evidence of customer acceptance; the same transition and still-open executive searches support execution risk in O3/O4. The fixed weigh-stage probabilities remain unchanged.
- No representative schedule passes another outcome’s ordered assignment test. O1 passes renewal but stays below 40% international mix; O2 fails renewal and passes international dominance; O3 fails all positive and erosion tests and is the residual; O4 passes persistent erosion but not earlier tests; O5 triggers formal distress first.
- PowerShell decimal arithmetic was used throughout. The control calculation returned `100 / 4 = 25`; ten repeated multiplications by `1.0925` returned a P10 discount factor of `2.4222248561899007532494149113`. The reproducible calculations are in [model_calc.ps1](./model_calc.ps1).

## Timing, baseline, and method

Research’s baseline is carried forward unchanged: TTM revenue $11,093.955, net income attributable to common $1,417.977, D&A $539.651, capex $627.697, working-capital investment negative $221.953, other identified reinvestment $77.647, unnormalized owner cash $1,474.237, excess cash $389.737, zero funded debt, diluted shares 110.801432, and hurdle `r = 9.25%` [S/D]. The segment baseline is Americas $7,652.251, China Mainland $1,879.290, and Rest of World $1,562.414 [D].

P1 is not FY2026. The valuation date is three days before the 2026-11-01 fiscal Q3 close. Only 2026-10-30 through 2026-11-01 of Q3 is future; P1 then includes Q4 FY2026, Q1-Q2 FY2027 and nearly all Q3 FY2027. Full Q3 guidance is used only as a comparator, not as a future receipt. The Q2 filing says holiday seasonality historically makes Q4 a significant profit quarter [S; Q2 10-Q, Note 1, p. 9].

The latest operating balance sheet is 2026-08-02: operating NWC $647.987 and fixed operating assets $2,381.537, giving starting invested capital $3,029.524 [D]. No intervening balance sheet exists. As a labeled timing judgment, those balances proxy the valuation-date operating balances; cash generated or spent from 2026-08-03 through 2026-10-29 is treated as already absorbed by the $1,000 operating-cash reserve and is not a future receipt. Research’s $389.737 excess cash is still added once at time zero. The actual valuation-date NWC and excess cash could differ.

```text
Segment revenue(t) = segment revenue(t-1) × [1 + comp(t)] × [1 + store/distribution contribution(t)]
Gross profit(t)    = revenue(t) × gross-margin assumption(t)
Operating income   = gross profit - SG&A; other income and funded-debt interest = 0
Net income common  = operating income - cash tax; no minority claim is forecast
Owner cash         = net income common + D&A - capex - working-capital investment - other reinvestment
NWC(t)             = revenue(t) × NWC/revenue(t); WC investment = NWC(t) - NWC(t-1)
Fixed assets(t)    = fixed assets(t-1) + capex + other reinvestment - D&A
Invested capital   = NWC + fixed assets; the separate $1,000 operating-cash reserve is not included
PV                 = Σ[owner cash(t)/(1+r)^t] + terminal value/(1+r)^10 + excess cash
Terminal value     = owner cash(11)/(r-g)
Per-share value    = equity value / 110.801432
```

SBC is included in SG&A and net income and is shown only as a disclosure; it is never added back. There are no acquisitions, dividends, buybacks, debt issuances or debt repayments. Shares stay constant. O1-O4 need no outside funding because each annual owner-cash flow is positive. O5’s P4 shortfall is a negative owner flow: owners fund it at `r` with no extra shares.

## Evidence used for model assumptions

All sources were retrieved on **2026-10-29 by 18:34 CT**.

- **SEC, lululemon, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm), accession 0001397187-26-000020 [primary].** Locators: Item 1 seasonality/competition; Item 7 segment revenue and margin; Item 8 Statements of Operations p. 45 and Cash Flows p. 47; Notes 7, 8, 10 and 14.
- **SEC, lululemon, [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), accession 0001397187-26-000127 [primary].** Locators: balance sheet and statements pp. 3-7; Notes 1, 5, 6 and 11; MD&A pp. 19-34. It supplies starting balances, H1 cash flows, segment data, 825 stores, zero borrowings, and $49.7 H1 SBC.
- **SEC, lululemon, [Q1 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000078/lulu-20260503.htm), accession 0001397187-26-000078 [primary].** Locators: statements pp. 3-7 and cash-flow MD&A. Q1 D&A $135.335 and capex $127.380 are subtracted from H1 to derive Q2-only run rates.
- **lululemon, [Q2 FY2026 earnings release](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733), 2026-09-03 [primary].** Locators: Q2 highlights, tariff-refund footnote, balance-sheet highlights and 2026 outlook. It supplies $10,350-$10,500 FY revenue guidance, $2,290-$2,320 Q3 guidance, about 30% tax, the $134.5 tariff refund, $4.1 interest, and $0.86 net EPS benefit.
- **lululemon, [Q2 FY2026 earnings commentary](https://corporate.lululemon.com/~/media/Files/L/Lululemon/investors/results-center/q2-2026-financial-supplement.pdf) [primary].** Locators: p. 1 sales, stores and gross margin; p. 2 SG&A, operating income, tax, shares and capex; p. 4 constant-dollar tables.
- **lululemon, [Q2 FY2026 results webcast](https://corporate.lululemon.com/investors/financial-information/results-center), 2026-09-03 [primary audio].** Locator: CFO prepared remarks, FY2026 outlook section. Management said FY gross margin would fall about 80 bps, operating margin about 530 bps including the refund benefit, and capex would be $680-$700. These are comparison inputs, not outcome choices.
- **lululemon, [new leadership-team release](https://corporate.lululemon.com/newsroom/press-releases/2026/10-07-2026-210554290), 2026-10-07 [primary].** Locators: appointments and departures; product, operations and open-search descriptions. It conditions O1 execution and contrary execution risk in O3/O4; no sales economics are disclosed.

## Assumption register

The research-stage owner-cash history is the normalization anchor: FY2021 12.46%, FY2022 -1.79%, FY2023 16.74%, FY2024 12.67%, FY2025 11.70%, and TTM 13.29% before removing the tariff refund and unusual working-capital release [D from FY2021-FY2025 filings and the latest 10-Q]. The FY2022-FY2023 swing is why the model uses explicit NWC balances rather than a single CFO margin.

FY2025 gross margin was 56.6%, capex/revenue 6.13% and D&A/revenue 4.47%; FY2024 gross margin was 59.2%, capex/revenue 6.51% and D&A/revenue 4.22%; FY2023 capex/revenue was 6.78% and D&A/revenue 3.94% [S/D; FY2025 10-K, MD&A pp. 29-33 and Cash Flows p. 47].

| Assumption | Definition / units | Period and values | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Segment revenue driver | Prior segment revenue × comp × store/distribution factor | Exact annual pairs appear in each schedule | O1-O5 | Q2 actual Americas revenue -8%, China +4% nominal/-2% CC, ROW +5%/+6% CC, with comps -12%/-8%/-3% CC [S]. Forward paths are central judgments; store factor also includes e-commerce, franchises and closures [J]. |
| Gross margin | Gross profit/revenue | O1 55.5%-58.0%-57.0%; O2 55.3%-56.5%-56.0%; O3 55.0%-55.5%-55.0%; O4 53.5% to 50.0%; O5 51.0% to 30.0% | as shown | Q2 ex-refund was 54.9495% [D]; FY2025 was 56.6% [S]. Product, markdown, tariff and occupancy uncertainty is material [J]. |
| SG&A ratio | SG&A/revenue, including SBC | O1 41.0% to 38.5% to 39.0%; O2 42.0% to 39.5%; O3 42.0% to 40.5%; O4 44.0% to 43.0%; O5 48.0% to 55.0% | as shown | Q2 actual 41.7%; fixed-cost deleverage was 400 bps [S]. Scale recovery, cost action and restructuring are uncertain [J]. |
| Tax | Tax on positive pretax income | 30%; no tax benefit on O5 losses | all | Company guides about 30%; Q2 was 29.6% [S]. |
| Other income | Interest/other after removing excess-asset income | 0 | all | Excess cash is separately valued; no funded-debt interest. |
| D&A | D&A/revenue | O1 5.2% to 4.5%; O2 5.2% to 4.7%; O3 5.2% to 4.5%; O4 5.3% to 3.5%; O5 5.2% to 3.5% | as shown | TTM 4.86% and Q2 annualized 5.89% [D]. Asset maturity and closures determine the fade [J]. |
| Capex | Property/equipment purchases | Exact amounts in bridges; P1 $652/$654/$597/$469/$292 | as shown | FY2021-FY2025 history and TTM 5.66% are anchors [S/D]; FY2026 call guide is $680-$700 [S]. O4/O5 cuts reflect closures/distress [J]. |
| Operating NWC | AR + inventory + prepaids - operating liabilities, excluding cash, tax and leases | Revenue ratios: O1 6.5%; O2 7.0%; O3 6.5% to 6.0%; O4 8.0%-9.0%-5.5%; O5 10%-12%-8% | as shown | Starting $647.987, 5.84% of TTM revenue [D]. Erosion initially traps inventory [J]. |
| Other reinvestment | Capitalized/internal operating assets outside capex | 0.7%-0.5% O1/O2; 0.6%-0.4% O3; 0.4%-0.25% O4; 0.2%-0 O5 | as shown | TTM $77.647, 0.70% of revenue [D]. |
| SBC disclosure | Expense/revenue already inside SG&A and NI | O1/O2 1.0% to 0.8%-0.9%; O3 0.9% to 0.7%; O4 0.8% to 0.5%; O5 0.8% to 0.2% | as shown | H1 FY2026 SBC $49.7 [S], approximately 1.02% of revenue [D]. Never added back. |
| Operating/excess cash | Minimum operating balance/separately valued asset | $1,000/$389.737 | all | Research judgment from scale and seasonal needs; latest cash $1,389.737 [S/J]. |
| Shares | Diluted valuation denominator | 110.801432 constant | all | Latest cover shares plus exchangeables/dilutive securities [S/D]. |
| Discount rate | Treasury 10-year + implied ERP | 9.25%; sensitivities 8.25% and 10.25% | all | Research’s newest observations [S/D]. |
| Terminal growth | Nominal perpetual growth | O1/O2 2.5%; O3 2.0%; O4 1.0%; none for O5 | as shown | Mature-growth judgments; P10 growth is within two points of `g` in every going-concern path [J]. |
| Terminal RONIC | Incremental NI/incremental invested capital | O1/O2/O3 9.25%; O4 8.0% | as shown | No structural economic moat supports terminal RONIC above `r`; O1/O2 preference is outcome-dependent [J]. |
| Event recovery | Common recovery after P4 event | $0 | O5 | Zero judgment because operating, lease and rescue claims rank ahead [J]. |

## Period-1 comparison and deviation explanations

Company comparators are fiscal-year figures, not the P1 date window. FY2026 midpoint revenue is $10,425; call guidance implies 55.8% gross margin, 14.6% operating margin and $690 capex; tax is about 30%; D&A was not guided [S/D].

Q2 ex-one-off annualized values are:

```text
Revenue             = 2,415.631 × 4 = 9,662.524
Gross margin        = (1,461.878 - 134.500) / 2,415.631 = 54.9495%
Operating margin    = (453.653 - 134.500) / 2,415.631 = 13.2120%
D&A                 = 569.328
Capex               = 598.704
Tax rate            = 29.6%
```

O1/O2/O3 P1 revenue is 4.2%-4.5% over the FY2026 midpoint and 12.4%-12.7% above the seasonally low Q2 annualized rate. This is justified by the different window: it excludes almost all already-earned weak Q3, includes a full holiday quarter and most of FY2027, and includes international distribution contribution. No same-window management target or signed contract exists.

O4’s P1 operating margin and capex are more than 10% below the run rate/guide because its mechanism requires markdown and fixed-cost deleverage plus curtailed expansion. O5’s operating margin, D&A and capex are more than 10% below comparators because distress closes stores, liquidates inventory and stops projects.

## O1 - Product Renewal (probability 0.30)

The central path keeps Americas weak in P1-P2, then restores comp growth through product relevance and full-price selling. International remains useful but never reaches O2’s 40% mix threshold. Gross margin recovers with fewer markdowns and operating leverage, then fades so terminal RONIC equals `r`.

### O1 period-1 comparator

| Line | O1 P1 forecast | Company guidance comparator | Q2 annualized ex-one-off | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 10,867.237 | 10,425 midpoint | 9,662.524 | None |
| Gross/operating margin | 55.5%/14.5% | 55.8%/14.6% | 54.9495%/13.2120% | None |
| Capex | 652.034 | 690 midpoint | 598.704 | None |
| D&A | 565.096 | Not guided | 569.328 | None |
| Tax rate | 30.0% | About 30.0% | 29.6% | None |

### O1 segment schedule

| Period end | Americas comp/store | Americas rev. | China comp/store | China rev. | ROW comp/store | ROW rev. | Total rev. |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | -6.0%/1.1% | 7,272.240 | 0.0%/4.0% | 1,954.462 | 0.0%/5.0% | 1,640.535 | 10,867.237 |
| P2 2028-10-29 | -1.0%/1.5% | 7,307.511 | 4.0%/5.0% | 2,134.272 | 3.0%/4.0% | 1,757.341 | 11,199.123 |
| P3 2029-10-29 | 2.5%/1.5% | 7,602.551 | 5.0%/5.0% | 2,353.035 | 4.0%/4.0% | 1,900.740 | 11,856.326 |
| P4 2030-10-29 | 3.0%/1.5% | 7,948.087 | 5.0%/4.0% | 2,569.514 | 4.0%/3.5% | 2,045.956 | 12,563.558 |
| P5 2031-10-29 | 3.5%/1.5% | 8,349.664 | 4.5%/4.0% | 2,792.548 | 4.0%/3.0% | 2,191.628 | 13,333.841 |
| P6 2032-10-29 | 3.0%/1.5% | 8,729.157 | 4.0%/3.0% | 2,991.377 | 3.5%/3.0% | 2,336.385 | 14,056.919 |
| P7 2033-10-29 | 3.0%/1.0% | 9,080.942 | 3.5%/2.5% | 3,173.478 | 3.0%/2.5% | 2,466.639 | 14,721.058 |
| P8 2034-10-29 | 2.5%/0.8% | 9,382.429 | 3.0%/2.0% | 3,334.055 | 2.5%/2.0% | 2,578.871 | 15,295.355 |
| P9 2035-10-29 | 2.2%/0.5% | 9,636.787 | 2.5%/1.5% | 3,468.668 | 2.0%/1.5% | 2,669.905 | 15,775.360 |
| P10 2036-10-29 | 2.0%/0.5% | 9,878.670 | 2.0%/0.5% | 3,555.732 | 2.0%/0.5% | 2,736.920 | 16,171.321 |

### O1 income and owner-cash schedule

| Period | Gross profit | SG&A | Op. income | Tax | Net income | D&A | Capex | WC invest. | Other reinvest. | Owner cash | SBC in SG&A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 6,031.316 | 4,455.567 | 1,575.749 | 472.725 | 1,103.025 | 565.096 | 652.034 | 58.383 | 76.071 | 881.633 | 108.672 |
| P2 | 6,271.509 | 4,535.645 | 1,735.864 | 520.759 | 1,215.105 | 571.155 | 694.346 | 21.573 | 78.394 | 991.948 | 106.392 |
| P3 | 6,734.393 | 4,718.818 | 2,015.575 | 604.673 | 1,410.903 | 592.816 | 770.661 | 42.718 | 82.994 | 1,107.345 | 106.707 |
| P4 | 7,224.046 | 4,899.788 | 2,324.258 | 697.277 | 1,626.981 | 615.614 | 816.631 | 45.970 | 75.381 | 1,304.612 | 106.790 |
| P5 | 7,733.628 | 5,133.529 | 2,600.099 | 780.030 | 1,820.069 | 640.024 | 866.700 | 50.068 | 80.003 | 1,463.323 | 106.671 |
| P6 | 8,153.013 | 5,411.914 | 2,741.099 | 822.330 | 1,918.770 | 674.732 | 913.700 | 47.000 | 84.342 | 1,548.460 | 112.455 |
| P7 | 8,508.772 | 5,697.049 | 2,811.722 | 843.517 | 1,968.205 | 691.890 | 984.333 | 43.169 | 80.966 | 1,551.628 | 117.768 |
| P8 | 8,794.829 | 5,934.598 | 2,860.231 | 858.069 | 2,002.162 | 703.586 | 1,051.269 | 37.329 | 76.477 | 1,540.673 | 122.363 |
| P9 | 9,023.506 | 6,136.615 | 2,886.891 | 866.067 | 2,020.824 | 709.891 | 1,113.691 | 31.200 | 78.877 | 1,506.947 | 126.203 |
| P10 | 9,217.653 | 6,306.815 | 2,910.838 | 873.251 | 2,037.586 | 727.709 | 1,171.814 | 25.737 | 80.857 | 1,486.887 | 129.371 |

P1 bridge: `1,103.025 + 565.096 - 652.034 - 58.383 - 76.071 = 881.633 [D]`.

### O1 operating balance sheet and partition tests

| Period | Op. cash | NWC | Fixed op. assets | Invested capital | Cumulative owner cash | Americas comp | Americas seg. margin | Full-price proxy | Renewal triad | Two consecutive | Intl. share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,000 | 706.370 | 2,544.546 | 3,250.916 | 881.633 | -6.0% | 29.0% | 0 | 0 | 0 | 33.08% |
| P2 | 1,000 | 727.943 | 2,746.130 | 3,474.073 | 1,873.581 | -1.0% | 30.0% | 0 | 0 | 0 | 34.75% |
| P3 | 1,000 | 770.661 | 3,006.969 | 3,777.630 | 2,980.926 | 2.5% | 31.5% | 0 | 0 | 0 | 35.88% |
| P4 | 1,000 | 816.631 | 3,283.367 | 4,099.998 | 4,285.538 | 3.0% | 32.0% | 1 | 1 | 0 | 36.74% |
| P5 | 1,000 | 866.700 | 3,590.046 | 4,456.745 | 5,748.861 | 3.5% | 33.0% | 1 | 1 | 1 | 37.38% |
| P6 | 1,000 | 913.700 | 3,913.355 | 4,827.054 | 7,297.321 | 3.0% | 33.5% | 1 | 1 | 1 | 37.90% |
| P7 | 1,000 | 956.869 | 4,286.764 | 5,243.632 | 8,848.949 | 3.0% | 33.5% | 1 | 1 | 1 | 38.31% |
| P8 | 1,000 | 994.198 | 4,710.923 | 5,705.121 | 10,389.622 | 2.5% | 33.0% | 1 | 1 | 1 | 38.66% |
| P9 | 1,000 | 1,025.398 | 5,193.600 | 6,218.998 | 11,896.569 | 2.2% | 32.5% | 1 | 1 | 1 | 38.91% |
| P10 | 1,000 | 1,051.136 | 5,718.561 | 6,769.697 | 13,383.456 | 2.0% | 32.5% | 1 | 1 | 1 | 38.91% |

O5 never triggers. The O1 triad is first met at P4, becomes two consecutive by P5, and passes all four P7-P10 persistence observations including P10. O2 fails because international never reaches 40%. **O1 assignment pass = 1.**

### O1 terminal and valuation

| Item | Amount/rate |
|---|---:|
| Terminal P11 revenue/net income | 16,575.604/2,088.526 |
| Terminal D&A/capex/WC investment/other | 745.902/1,201.212/26.278/82.878 |
| Terminal reinvestment/rate | 564.467/27.0270% |
| Terminal RONIC `g/reinvestment rate`; balance-sheet RONIC | 9.25%; 9.25% |
| Terminal owner cash/TV | 1,524.060/22,578.661 |
| PV P1-P10/PV TV/excess cash | 8,141.991/9,321.455/389.737 |
| Equity value/diluted shares | 17,853.183/110.801432 |
| Per share at 9.25% | **$161.1277** |
| Per share at 8.25%/10.25% | $188.9537/$140.4592 |
| Hold P6 ratios through terminal | $179.3984 |

P10 total revenue growth is 2.51%, within 0.01 point of `g=2.5%`. The P6-ratio sensitivity is higher because it preserves the 19.5% P6 operating margin instead of fading to 18.0%.

## O2 - Global Rebalance (probability 0.25)

Americas does not renew; China and ROW scale through stores, franchises and digital distribution. International reaches 45.49% by P6 and 49.34% by P10 while Americas stays roughly flat after contraction.

### O2 period-1 comparator

| Line | O2 P1 forecast | Company guidance comparator | Q2 annualized ex-one-off | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 10,892.368 | 10,425 midpoint | 9,662.524 | None |
| Gross/operating margin | 55.3%/13.3% | 55.8%/14.6% | 54.9495%/13.2120% | None |
| Capex | 653.542 | 690 midpoint | 598.704 | None |
| D&A | 566.403 | Not guided | 569.328 | None |
| Tax rate | 30.0% | About 30.0% | 29.6% | None |

### O2 segment schedule

| Period end | Americas comp/store | Americas rev. | China comp/store | China rev. | ROW comp/store | ROW rev. | Total rev. |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | -7.0%/1.0% | 7,187.759 | 2.0%/6.0% | 2,031.888 | 1.0%/6.0% | 1,672.720 | 10,892.368 |
| P2 2028-10-29 | -4.0%/1.0% | 6,969.251 | 4.0%/6.0% | 2,239.954 | 3.0%/5.0% | 1,809.047 | 11,018.252 |
| P3 2029-10-29 | -2.0%/0.8% | 6,884.505 | 5.0%/6.0% | 2,493.068 | 4.0%/5.0% | 1,975.479 | 11,353.053 |
| P4 2030-10-29 | -1.0%/0.5% | 6,849.739 | 5.0%/5.0% | 2,748.608 | 4.0%/5.0% | 2,157.224 | 11,755.570 |
| P5 2031-10-29 | 0.0%/0.5% | 6,883.987 | 4.5%/5.0% | 3,015.910 | 4.0%/4.0% | 2,333.253 | 12,233.150 |
| P6 2032-10-29 | 0.0%/0.5% | 6,918.407 | 4.0%/4.0% | 3,262.008 | 3.5%/4.0% | 2,511.514 | 12,691.929 |
| P7 2033-10-29 | 0.0%/0.5% | 6,952.999 | 3.5%/4.0% | 3,511.226 | 3.0%/3.0% | 2,664.465 | 13,128.690 |
| P8 2034-10-29 | 0.5%/0.5% | 7,022.703 | 3.0%/3.0% | 3,725.059 | 2.5%/2.5% | 2,799.353 | 13,547.116 |
| P9 2035-10-29 | 1.0%/0.0% | 7,092.930 | 2.5%/2.0% | 3,894.550 | 2.0%/2.0% | 2,912.447 | 13,899.927 |
| P10 2036-10-29 | 1.0%/0.0% | 7,163.859 | 2.0%/0.5% | 3,992.303 | 2.0%/0.5% | 2,985.550 | 14,141.712 |

### O2 income and owner-cash schedule

| Period | Gross profit | SG&A | Op. income | Tax | Net income | D&A | Capex | WC invest. | Other reinvest. | Owner cash | SBC in SG&A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 6,023.480 | 4,574.795 | 1,448.685 | 434.605 | 1,014.079 | 566.403 | 653.542 | 114.479 | 76.247 | 736.215 | 108.924 |
| P2 | 6,115.130 | 4,572.575 | 1,542.555 | 462.767 | 1,079.789 | 572.949 | 716.186 | 8.812 | 77.128 | 850.612 | 110.183 |
| P3 | 6,335.004 | 4,654.752 | 1,680.252 | 504.076 | 1,176.176 | 579.006 | 772.008 | 23.436 | 79.471 | 880.267 | 107.854 |
| P4 | 6,606.630 | 4,761.006 | 1,845.625 | 553.687 | 1,291.937 | 587.779 | 799.379 | 28.176 | 76.411 | 975.750 | 105.800 |
| P5 | 6,911.730 | 4,893.260 | 2,018.470 | 605.541 | 1,412.929 | 599.424 | 795.155 | 33.431 | 73.399 | 1,110.369 | 110.098 |
| P6 | 7,170.940 | 5,051.388 | 2,119.552 | 635.866 | 1,483.687 | 621.905 | 799.592 | 32.115 | 76.152 | 1,197.733 | 114.227 |
| P7 | 7,404.581 | 5,212.090 | 2,192.491 | 657.747 | 1,534.744 | 630.177 | 856.711 | 30.573 | 72.208 | 1,205.429 | 118.158 |
| P8 | 7,627.026 | 5,364.658 | 2,262.368 | 678.711 | 1,583.658 | 650.262 | 914.562 | 29.290 | 67.736 | 1,222.332 | 121.924 |
| P9 | 7,797.859 | 5,490.471 | 2,307.388 | 692.216 | 1,615.172 | 653.297 | 969.722 | 24.697 | 69.500 | 1,204.549 | 125.099 |
| P10 | 7,919.359 | 5,585.976 | 2,333.382 | 700.015 | 1,633.368 | 664.660 | 1,018.478 | 16.925 | 70.709 | 1,191.917 | 127.275 |

P1 bridge: `1,014.079 + 566.403 - 653.542 - 114.479 - 76.247 = 736.215 [D]`.

### O2 operating balance sheet and partition tests

| Period | Op. cash | NWC | Fixed assets | Invested capital | Cumulative owner cash | Intl. share | Avg. intl. CC growth | 2-period owner-cash margin | Intl. ≥40% | O1 renewal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,000 | 762.466 | 2,544.923 | 3,307.388 | 736.215 | 34.01% | 7.64% | 6.76% | 0 | 0 |
| P2 | 1,000 | 771.278 | 2,765.288 | 3,536.565 | 1,586.827 | 36.75% | 8.47% | 7.24% | 0 | 0 |
| P3 | 1,000 | 794.714 | 3,037.761 | 3,832.475 | 2,467.094 | 39.36% | 9.10% | 7.74% | 0 | 0 |
| P4 | 1,000 | 822.890 | 3,325.772 | 4,148.662 | 3,442.843 | 41.73% | 9.27% | 8.03% | 1 | 0 |
| P5 | 1,000 | 856.321 | 3,594.902 | 4,451.222 | 4,553.212 | 43.73% | 9.22% | 8.70% | 1 | 0 |
| P6 | 1,000 | 888.435 | 3,848.740 | 4,737.175 | 5,750.946 | 45.49% | 9.01% | 9.26% | 1 | 0 |
| P7 | 1,000 | 919.008 | 4,147.482 | 5,066.490 | 6,956.375 | 47.04% | 8.72% | 9.31% | 1 | 0 |
| P8 | 1,000 | 948.298 | 4,479.517 | 5,427.816 | 8,178.707 | 48.16% | 8.33% | 9.10% | 1 | 0 |
| P9 | 1,000 | 972.995 | 4,865.443 | 5,838.438 | 9,383.257 | 48.97% | 7.89% | 8.84% | 1 | 0 |
| P10 | 1,000 | 989.920 | 5,289.968 | 6,279.888 | 10,575.174 | 49.34% | 7.35% | 8.55% | 1 | 0 |

The international-growth column is the arithmetic average of annual modeled CC growth from the TTM baseline; forecast FX is neutral. By P6 all entry conditions pass, and international is above 40% at every P7-P10 end. Americas never has O1’s required sequence. **O2 assignment pass = 1.**

### O2 terminal and valuation

| Item | Amount/rate |
|---|---:|
| Terminal P11 revenue/net income | 14,495.255/1,674.202 |
| Terminal D&A/capex/WC investment/other | 681.277/1,036.540/24.748/72.476 |
| Terminal reinvestment/rate | 452.487/27.0270% |
| Terminal RONIC; balance-sheet RONIC | 9.25%; 9.25% |
| Terminal owner cash/TV | 1,221.715/18,099.480 |
| PV P1-P10/PV TV/excess cash | 6,451.020/7,472.254/389.737 |
| Equity value/diluted shares | 14,313.011/110.801432 |
| Per share at 9.25% | **$129.1771** |
| Per share at 8.25%/10.25% | $151.4268/$112.6614 |
| Hold P6 ratios through terminal | $137.9057 |

P10 revenue growth is 1.74%, within 0.76 point of `g=2.5%`.

## O3 - Managed Maturity (probability 0.27)

This residual mechanism stabilizes the franchise through store selectivity and cost action without timely Americas renewal or international dominance. Revenue grows slowly, margins remain below historical peaks, and owner-cash margin ends at 7.96%.

### O3 period-1 comparator

| Line | O3 P1 forecast | Company guidance comparator | Q2 annualized ex-one-off | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 10,860.043 | 10,425 midpoint | 9,662.524 | None |
| Gross/operating margin | 55.0%/13.0% | 55.8%/14.6% | 54.9495%/13.2120% | None |
| Capex | 597.302 | 690 midpoint | 598.704 | None |
| D&A | 564.722 | Not guided | 569.328 | None |
| Tax rate | 30.0% | About 30.0% | 29.6% | None |

### O3 segment schedule

| Period end | Americas comp/store | Americas rev. | China comp/store | China rev. | ROW comp/store | ROW rev. | Total rev. |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | -6.0%/1.0% | 7,265.047 | 0.0%/4.0% | 1,954.462 | 0.0%/5.0% | 1,640.535 | 10,860.043 |
| P2 2028-10-29 | -2.0%/0.8% | 7,176.704 | 2.0%/4.0% | 2,073.293 | 2.0%/4.0% | 1,740.279 | 10,990.276 |
| P3 2029-10-29 | 0.0%/0.5% | 7,212.588 | 3.0%/3.0% | 2,199.556 | 3.0%/3.0% | 1,846.262 | 11,258.406 |
| P4 2030-10-29 | 1.0%/0.5% | 7,321.137 | 3.0%/3.0% | 2,333.509 | 3.0%/2.5% | 1,949.191 | 11,603.838 |
| P5 2031-10-29 | 1.0%/0.5% | 7,431.320 | 3.0%/2.5% | 2,463.603 | 2.5%/2.0% | 2,037.880 | 11,932.802 |
| P6 2032-10-29 | 1.2%/0.3% | 7,543.058 | 2.5%/2.0% | 2,575.696 | 2.5%/1.5% | 2,120.159 | 12,238.913 |
| P7 2033-10-29 | 1.5%/0.0% | 7,656.203 | 2.0%/1.5% | 2,666.619 | 2.0%/1.0% | 2,184.188 | 12,507.010 |
| P8 2034-10-29 | 1.5%/0.0% | 7,771.046 | 2.0%/1.0% | 2,747.150 | 1.5%/0.5% | 2,228.035 | 12,746.232 |
| P9 2035-10-29 | 1.5%/0.0% | 7,887.612 | 1.5%/0.5% | 2,802.299 | 1.5%/0.5% | 2,272.763 | 12,962.675 |
| P10 2036-10-29 | 1.5%/0.0% | 8,005.926 | 1.5%/0.5% | 2,858.556 | 1.5%/0.0% | 2,306.855 | 13,171.336 |

### O3 income and owner-cash schedule

| Period | Gross profit | SG&A | Op. income | Tax | Net income | D&A | Capex | WC invest. | Other reinvest. | Owner cash | SBC in SG&A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 5,973.024 | 4,561.218 | 1,411.806 | 423.542 | 988.264 | 564.722 | 597.302 | 57.916 | 65.160 | 832.608 | 97.740 |
| P2 | 6,044.652 | 4,560.965 | 1,483.687 | 445.106 | 1,038.581 | 549.514 | 549.514 | 8.465 | 65.942 | 964.174 | 98.912 |
| P3 | 6,214.640 | 4,615.947 | 1,598.694 | 479.608 | 1,119.086 | 540.404 | 540.404 | 6.170 | 61.921 | 1,050.994 | 95.696 |
| P4 | 6,440.130 | 4,734.366 | 1,705.764 | 511.729 | 1,194.035 | 545.380 | 533.777 | 10.504 | 58.019 | 1,137.116 | 92.831 |
| P5 | 6,622.705 | 4,832.785 | 1,789.920 | 536.976 | 1,252.944 | 548.909 | 536.976 | 8.792 | 59.664 | 1,196.421 | 89.496 |
| P6 | 6,780.358 | 4,956.760 | 1,823.598 | 547.079 | 1,276.519 | 550.751 | 550.751 | 6.740 | 55.075 | 1,214.704 | 91.792 |
| P7 | 6,916.376 | 5,065.339 | 1,851.037 | 555.311 | 1,295.726 | 562.815 | 615.956 | 3.847 | 56.282 | 1,182.457 | 87.549 |
| P8 | 7,035.920 | 5,162.224 | 1,873.696 | 562.109 | 1,311.587 | 573.580 | 681.894 | 14.353 | 50.985 | 1,137.935 | 89.224 |
| P9 | 7,142.434 | 5,249.883 | 1,892.551 | 567.765 | 1,324.785 | 583.320 | 748.550 | 12.987 | 51.851 | 1,094.719 | 90.739 |
| P10 | 7,244.235 | 5,334.391 | 1,909.844 | 572.953 | 1,336.891 | 592.710 | 816.563 | 12.520 | 52.685 | 1,047.833 | 92.199 |

P1 bridge: `988.264 + 564.722 - 597.302 - 57.916 - 65.160 = 832.608 [D]`.

### O3 operating balance sheet

| Period | Op. cash | NWC | Fixed op. assets | Invested capital | Cumulative owner cash |
|---|---:|---:|---:|---:|---:|
| P1 | 1,000 | 705.903 | 2,479.277 | 3,185.180 | 832.608 |
| P2 | 1,000 | 714.368 | 2,545.219 | 3,259.587 | 1,796.782 |
| P3 | 1,000 | 720.538 | 2,607.140 | 3,327.678 | 2,847.776 |
| P4 | 1,000 | 731.042 | 2,653.556 | 3,384.597 | 3,984.892 |
| P5 | 1,000 | 739.834 | 2,701.287 | 3,441.121 | 5,181.313 |
| P6 | 1,000 | 746.574 | 2,756.362 | 3,502.936 | 6,396.017 |
| P7 | 1,000 | 750.421 | 2,865.784 | 3,616.205 | 7,578.474 |
| P8 | 1,000 | 764.774 | 3,025.083 | 3,789.857 | 8,716.409 |
| P9 | 1,000 | 777.760 | 3,242.163 | 4,019.923 | 9,811.128 |
| P10 | 1,000 | 790.280 | 3,518.701 | 4,308.981 | 10,858.961 |

### O3 partition tests

| Period | Intl. share | Avg. intl. CC growth | Americas comp | Global comp | Op. margin | 2-period owner-cash margin | O1 | O2 | O4 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 33.10% | 4.45% | -6.0% | -4.14% | 13.0% | 7.67% | 0 | 0 | 0 |
| P2 | 34.70% | 5.27% | -2.0% | -0.68% | 13.5% | 8.22% | 0 | 0 | 0 |
| P3 | 35.94% | 5.54% | 0.0% | 1.04% | 14.2% | 9.06% | 0 | 0 | 0 |
| P4 | 36.91% | 5.62% | 1.0% | 1.72% | 14.7% | 9.57% | 0 | 0 | 0 |
| P5 | 37.72% | 5.52% | 1.0% | 1.65% | 15.0% | 9.91% | 0 | 0 | 0 |
| P6 | 38.37% | 5.32% | 1.2% | 1.69% | 14.9% | 9.97% | 0 | 0 | 0 |
| P7 | 38.78% | 5.03% | 1.5% | 1.69% | 14.8% | 9.69% | 0 | 0 | 0 |
| P8 | 39.03% | 4.72% | 1.5% | 1.61% | 14.7% | 9.19% | 0 | 0 | 0 |
| P9 | 39.15% | 4.42% | 1.5% | 1.50% | 14.6% | 8.68% | 0 | 0 | 0 |
| P10 | 39.22% | 4.16% | 1.5% | 1.50% | 14.5% | 8.20% | 0 | 0 | 0 |

O1 fails because Americas never reaches the required triad. O2 fails because international is below 40% at P6 and P10 and average growth is below 6%. O4 fails because only P1-P2 have nonpositive Americas and global comps; neither a three-period streak nor P9/P10 impairment occurs. **O3 residual assignment pass = 1.**

### O3 terminal and valuation

| Item | Amount/rate |
|---|---:|
| Terminal P11 revenue/net income | 13,434.763/1,363.628 |
| Terminal D&A/capex/WC investment/other | 604.564/829.858/15.806/53.739 |
| Terminal reinvestment/rate | 294.839/21.6216% |
| Terminal RONIC; balance-sheet RONIC | 9.25%; 9.25% |
| Terminal owner cash/TV | 1,068.790/14,741.929 |
| PV P1-P10/PV TV/excess cash | 6,780.897/6,086.111/389.737 |
| Equity value/diluted shares | 13,256.745/110.801432 |
| Per share at 9.25% | **$119.6442** |
| Per share at 8.25%/10.25% | $137.4627/$106.0808 |
| Hold P6 ratios through terminal | $132.7971 |

P10 revenue growth is 1.61%, within 0.39 point of `g=2.0%`.

## O4 - Brand Erosion (probability 0.17)

Product relevance and premium preference continue to weaken. Americas comps remain negative, store contribution turns negative during closures, gross margin falls to 50%, and operating margin settles at 7%. Inventory initially consumes working capital and later releases it; that release is not treated as recurring terminal cash.

### O4 period-1 comparator

| Line | O4 P1 forecast | Company guidance comparator | Q2 annualized ex-one-off | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 10,412.079 | 10,425 midpoint | 9,662.524 | None |
| Gross/operating margin | 53.5%/9.5% | 55.8%/14.6% | 54.9495%/13.2120% | None |
| Capex | 468.544 | 690 midpoint | 598.704 | None |
| D&A | 551.840 | Not guided | 569.328 | None |
| Tax rate | 30.0% | About 30.0% | 29.6% | None |

### O4 segment schedule

| Period end | Americas comp/store | Americas rev. | China comp/store | China rev. | ROW comp/store | ROW rev. | Total rev. |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | -10.0%/0.5% | 6,921.461 | -2.0%/3.0% | 1,896.955 | 0.0%/2.0% | 1,593.662 | 10,412.079 |
| P2 2028-10-29 | -7.0%/0.0% | 6,436.959 | -2.0%/2.0% | 1,896.197 | -1.0%/1.0% | 1,593.503 | 9,926.658 |
| P3 2029-10-29 | -5.0%/-0.5% | 6,084.535 | -1.0%/1.0% | 1,896.007 | -1.0%/0.0% | 1,577.568 | 9,558.110 |
| P4 2030-10-29 | -4.0%/-1.0% | 5,782.742 | 0.0%/0.0% | 1,896.007 | 0.0%/0.0% | 1,577.568 | 9,256.317 |
| P5 2031-10-29 | -3.0%/-1.0% | 5,553.167 | 1.0%/0.0% | 1,914.967 | 0.0%/0.0% | 1,577.568 | 9,045.702 |
| P6 2032-10-29 | -2.5%/-1.0% | 5,360.195 | 1.0%/0.0% | 1,934.117 | 0.0%/0.0% | 1,577.568 | 8,871.879 |
| P7 2033-10-29 | -2.0%/-1.0% | 5,200.461 | 1.0%/0.0% | 1,953.458 | 0.5%/0.0% | 1,585.456 | 8,739.375 |
| P8 2034-10-29 | -1.5%/-1.0% | 5,071.230 | 1.0%/0.0% | 1,972.992 | 0.5%/0.0% | 1,593.383 | 8,637.605 |
| P9 2035-10-29 | -1.0%/-0.5% | 4,995.415 | 1.0%/0.0% | 1,992.722 | 0.5%/0.0% | 1,601.350 | 8,589.487 |
| P10 2036-10-29 | -1.0%/0.0% | 4,945.461 | 1.0%/0.0% | 2,012.650 | 0.5%/0.0% | 1,609.357 | 8,567.467 |

### O4 income and owner-cash schedule

| Period | Gross profit | SG&A | Op. income | Tax | Net income | D&A | Capex | WC invest. | Other reinvest. | Owner cash | SBC in SG&A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 5,570.462 | 4,581.315 | 989.147 | 296.744 | 692.403 | 551.840 | 468.544 | 184.979 | 41.648 | 549.072 | 83.297 |
| P2 | 5,211.496 | 4,367.730 | 843.766 | 253.130 | 590.636 | 516.186 | 397.066 | 60.433 | 39.707 | 609.616 | 74.450 |
| P3 | 4,922.427 | 4,205.568 | 716.858 | 215.057 | 501.801 | 477.906 | 334.534 | -128.750 | 33.453 | 740.469 | 66.907 |
| P4 | 4,720.722 | 4,026.498 | 694.224 | 208.267 | 485.957 | 444.303 | 277.690 | -116.707 | 32.397 | 736.880 | 60.166 |
| P5 | 4,568.080 | 3,889.652 | 678.428 | 203.528 | 474.899 | 407.057 | 226.143 | -59.972 | 27.137 | 688.648 | 54.274 |
| P6 | 4,435.940 | 3,814.908 | 621.032 | 186.309 | 434.722 | 372.619 | 221.797 | -55.658 | 26.616 | 614.586 | 53.231 |
| P7 | 4,369.687 | 3,757.931 | 611.756 | 183.527 | 428.229 | 349.575 | 248.562 | -51.647 | 26.218 | 554.672 | 48.067 |
| P8 | 4,318.803 | 3,714.170 | 604.632 | 181.390 | 423.243 | 328.229 | 275.394 | -5.597 | 21.594 | 460.081 | 43.188 |
| P9 | 4,294.743 | 3,693.479 | 601.264 | 180.379 | 420.885 | 309.222 | 303.422 | -2.646 | 21.474 | 407.858 | 42.947 |
| P10 | 4,283.733 | 3,684.011 | 599.723 | 179.917 | 419.806 | 299.861 | 332.130 | -1.211 | 21.419 | 367.330 | 42.837 |

P1 bridge: `692.403 + 551.840 - 468.544 - 184.979 - 41.648 = 549.072 [D]`. Negative WC investment in P3-P10 is a cash release.

### O4 operating balance sheet

| Period | Op. cash | NWC | Fixed op. assets | Invested capital | Cumulative owner cash |
|---|---:|---:|---:|---:|---:|
| P1 | 1,000 | 832.966 | 2,339.889 | 3,172.855 | 549.072 |
| P2 | 1,000 | 893.399 | 2,260.475 | 3,153.875 | 1,158.689 |
| P3 | 1,000 | 764.649 | 2,150.557 | 2,915.206 | 1,899.158 |
| P4 | 1,000 | 647.942 | 2,016.341 | 2,664.283 | 2,636.038 |
| P5 | 1,000 | 587.971 | 1,862.564 | 2,450.534 | 3,324.686 |
| P6 | 1,000 | 532.313 | 1,738.357 | 2,270.670 | 3,939.272 |
| P7 | 1,000 | 480.666 | 1,663.562 | 2,144.228 | 4,493.944 |
| P8 | 1,000 | 475.068 | 1,632.321 | 2,107.390 | 4,954.025 |
| P9 | 1,000 | 472.422 | 1,647.995 | 2,120.417 | 5,361.882 |
| P10 | 1,000 | 471.211 | 1,701.682 | 2,172.893 | 5,729.212 |

### O4 partition tests

Modeled global comp is the prior-period segment-revenue-weighted average of the three segment comp assumptions; no FX change is forecast.

| Period | Americas comp | Global comp | Nonpositive streak | Op. margin | 2-period owner-cash margin | Intl. share | Avg. intl. CC growth | Impairment/write-down present | O4 condition |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | -10.0% | -7.24% | 1 | 9.5% | 5.27% | 33.52% | 1.42% | 0 | 0 |
| P2 | -7.0% | -5.17% | 2 | 8.5% | 5.70% | 35.15% | 0.70% | 0 | 0 |
| P3 | -5.0% | -3.59% | 3 | 7.5% | 6.93% | 36.34% | 0.31% | 0 | 1 |
| P4 | -4.0% | -2.55% | 4 | 7.5% | 7.85% | 37.53% | 0.23% | 0 | 1 |
| P5 | -3.0% | -1.67% | 5 | 7.5% | 7.79% | 38.61% | 0.30% | 0 | 1 |
| P6 | -2.5% | -1.32% | 6 | 7.0% | 7.27% | 39.58% | 0.34% | 0 | 1 |
| P7 | -2.0% | -0.90% | 7 | 7.0% | 6.64% | 40.49% | 0.40% | 0 | 1 |
| P8 | -1.5% | -0.58% | 8 | 7.0% | 5.84% | 41.29% | 0.45% | 0 | 1 |
| P9 | -1.0% | -0.27% | 9 | 7.0% | 5.04% | 41.84% | 0.48% | 1 | 1 |
| P10 | -1.0% | -0.26% | 10 | 7.0% | 4.52% | 42.28% | 0.51% | 1 | 1 |

The P9/P10 write-down flag is a forecast observable; its financial effect is embedded in the 50% gross-margin judgment through inventory/store-asset charges and is not separately quantified, a limitation. O2 fails because international is below 40% at P6 and modeled growth is far below 6%; later mix gains reflect Americas shrinkage. The erosion streak and weak margin pass by P3 and remain present at P9/P10. **O4 assignment pass = 1.**

### O4 terminal and valuation

| Item | Amount/rate |
|---|---:|
| Terminal P11 revenue/net income | 8,653.141/424.004 |
| Terminal D&A/capex/WC investment/other | 302.860/329.515/4.712/21.633 |
| Terminal reinvestment/rate | 53.000/12.5000% |
| Terminal RONIC; balance-sheet RONIC | 8.00%; 8.00% |
| Terminal owner cash/TV | 371.003/4,497.011 |
| PV P1-P10/PV TV/excess cash | 3,763.305/1,856.562/389.737 |
| Equity value/diluted shares | 6,009.604/110.801432 |
| Per share at 9.25% | **$54.2376** |
| Per share at 8.25%/10.25% | $59.8143/$49.7833 |
| Hold P6 ratios through terminal | $61.8704 |

P10 revenue growth is -0.26%, within 1.26 points of `g=1.0%`; P11 begins the terminal 1% rate. Terminal RONIC is below `r`.

## O5 - Solvency Event (probability 0.01)

A compound demand/liquidity shock causes formal creditor-led restructuring in P4. Revenue contracts across every geography, margin turns sharply negative, projects stop, and common recovery is zero [J]. P1-P3 available owner cash and P4’s required owner contribution are valued before the event.

### O5 period-1 comparator

| Line | O5 P1 forecast | Company guidance comparator | Q2 annualized ex-one-off | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 9,717.653 | 10,425 midpoint | 9,662.524 | None |
| Gross/operating margin | 51.0%/3.0% | 55.8%/14.6% | 54.9495%/13.2120% | None |
| Capex | 291.530 | 690 midpoint | 598.704 | None |
| D&A | 505.318 | Not guided | 569.328 | None |
| Tax rate | 30.0% on profit | About 30.0% | 29.6% | None |

### O5 segment and event schedule

| Period end | Americas comp/store | Americas rev. | China comp/store | China rev. | ROW comp/store | ROW rev. | Total rev. | Formal event |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | -15.0%/0.0% | 6,504.413 | -8.0%/0.0% | 1,728.947 | -5.0%/0.0% | 1,484.293 | 9,717.653 | 0 |
| P2 2028-10-29 | -20.0%/-5.0% | 4,943.354 | -15.0%/-5.0% | 1,396.125 | -10.0%/-5.0% | 1,269.071 | 7,608.549 | 0 |
| P3 2029-10-29 | -25.0%/-10.0% | 3,336.764 | -20.0%/-10.0% | 1,005.210 | -15.0%/-10.0% | 970.839 | 5,312.813 | 0 |
| P4 2030-10-29 | -30.0%/-20.0% | 1,868.588 | -25.0%/-20.0% | 603.126 | -20.0%/-20.0% | 621.337 | 3,093.051 | 1 |
| P5-P10 | Terminated | - | Terminated | - | Terminated | - | - | 1 |

### O5 income and owner-cash schedule

| Period | Gross profit | SG&A | Op. income | Tax | Net income | D&A | Capex | WC invest. | Other reinvest. | Owner cash | SBC in SG&A |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 4,956.003 | 4,664.474 | 291.530 | 87.459 | 204.071 | 505.318 | 291.530 | 323.778 | 19.435 | 74.645 | 77.741 |
| P2 | 3,499.933 | 3,804.275 | -304.342 | 0.000 | -304.342 | 380.427 | 114.128 | -58.739 | 7.609 | 13.088 | 45.651 |
| P3 | 2,125.125 | 2,762.663 | -637.538 | 0.000 | -637.538 | 239.077 | 26.564 | -488.001 | 0.000 | 62.976 | 21.251 |
| P4 | 927.915 | 1,701.178 | -773.263 | 0.000 | -773.263 | 108.257 | 0.000 | -177.581 | 0.000 | -487.425 | 6.186 |

P1 bridge: `204.071 + 505.318 - 291.530 - 323.778 - 19.435 = 74.645 [D]`. P4 requires a $487.425 owner contribution. Positive P1-P3 cash totals $150.709, so cumulative owner cash is negative $336.715 before discounting. No tax benefit is assumed on losses.

### O5 operating balance sheet and partition test

| Period | Op. cash requirement | NWC | Fixed op. assets | Invested capital | Cumulative owner cash | Formal distress test | Pass |
|---|---:|---:|---:|---:|---:|---|---:|
| P1 | 1,000 | 971.765 | 2,187.184 | 3,158.949 | 74.645 | No formal event | 0 |
| P2 | 1,000 | 913.026 | 1,928.493 | 2,841.519 | 87.734 | No formal event | 0 |
| P3 | 1,000 | 425.025 | 1,715.981 | 2,141.006 | 150.709 | No formal event | 0 |
| P4 | 1,000 | 247.444 | 1,607.724 | 1,855.168 | -336.715 | Creditor-led restructuring/liquidity failure [J] | 1 |
| P5-P10 | Terminated | - | - | - | - | Event already assigned first | 1 |

O5 is tested before every operating outcome, so the P4 formal event assigns the future to O5 even though earlier metrics resemble O4. **O5 assignment pass = 1.**

### O5 event valuation

| Item | Amount/rate |
|---|---:|
| PV of P1-P4 owner cash | -214.567 |
| Common recovery | 0.000 [J] |
| Excess cash added once | 389.737 |
| Unfloored common equity | 175.170 |
| Equity after zero floor | 175.170 |
| Diluted shares | 110.801432 |
| Per share at 9.25% | **$1.5809** |
| Per share at 8.25%/10.25% | $1.4850/$1.6723 |

The floor does not bind. The sensitivity slopes upward because the largest future flow is the negative P4 contribution; a higher rate reduces its present burden. There is no terminal value.

## Terminal, financing, and limitation audit

The P10-to-P11 fades satisfy the policy. O1/O2/O3 terminal RONIC is exactly the 9.25% hurdle, not above it, because research found no structural economic moat supporting perpetual excess returns. O4 is 8.0%, below the hurdle.

For example:

```text
O1 incremental NI             = 2,088.526 - 2,037.586 = 50.940
O1 incremental invested cap.  = 6,769.697 - 6,218.998 = 550.699
Balance-sheet RONIC           = 50.940 / 550.699 = 9.25%
```

The analogous reproduced figures are 9.25%, 9.25% and 8.00% for O2-O4. The baseline NI/start-invested-capital ratio is about 46.8%, but that historical accounting return is not carried into perpetuity because it is not protected by a structural moat.

Zero net borrowing and sustainable refinancing are satisfied: funded debt begins and remains at zero. The undrawn revolver is not value. O1-O4 never need owner funding. O5 contradicts ordinary self-funding only at P4; the negative flow is explicitly funded by owners at the hurdle with no share-count change.

Limitations are:

- No 2026-10-29 balance sheet exists, so 2026-08-02 operating balances proxy the valuation date.
- Management has no same-window P1 guidance; fiscal guidance is only a comparator.
- Segment comp/store decomposition and full-price proxies are judgments because the company does not guide them.
- O4’s write-down amount is embedded in gross margin rather than separately quantified.
- FX is neutral although the partition prefers constant currency.
- Terminal capex is the residual reconciling D&A, NWC, other reinvestment and selected RONIC.

## Partition rule carried forward

At every P1-P10 end, test O5 formal distress first. If absent, test O1’s two consecutive Americas +2% comp/32% segment-margin/full-price observations by P6 and persistence at three of P7-P10 including P10. If O1 fails, test O2’s 40% international mix by P6, at least 6% average international CC growth, at least 8% two-period owner-cash margin, and 40% mix at three of P7-P10 including P10. If those fail, test O4’s three consecutive nonpositive Americas and global comps plus owner-cash margin at or below 7% or operating margin at or below 12%, present at P9 or P10. O3 receives every residual future.

Cross-cutting shocks follow the operating result unless they trigger O5. The pairwise tests above show mutual exclusion; O3’s residual makes the set exhaustive.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| First explicit DCF for timely Americas product renewal | O1 | 0.30 → 0.30 | Not set → $161.1277 |
| First explicit DCF for international substitution | O2 | 0.25 → 0.25 | Not set → $129.1771 |
| First explicit DCF for internally managed maturity | O3 | 0.27 → 0.27 | Not set → $119.6442 |
| First explicit DCF for persistent brand erosion | O4 | 0.17 → 0.17 | Not set → $54.2376 |
| First formal-event valuation with zero common recovery | O5 | 0.01 → 0.01 | Not set → $1.5809 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Product Renewal | 0.30 | **$161.1277** |
| O2 | Global Rebalance | 0.25 | **$129.1771** |
| O3 | Managed Maturity | 0.27 | **$119.6442** |
| O4 | Brand Erosion | 0.17 | **$54.2376** |
| O5 | Solvency Event | 0.01 | **$1.5809** |
| Probability-weighted scenario value | — | 1.00 | **$122.1727** |