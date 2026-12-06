Constants — `r = 9.56% = 5.15% + 4.41%`: 5.15% is the U.S. Treasury nominal 10-year par yield observed 2026-11-13, the newest publication before the Sunday valuation date ([Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row, 10-Year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)); 4.41% is Damodaran’s implied U.S. ERP at 2026-11-01, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premium update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date `2026-11-15`; diluted shares `202.645313 million`; excess assets `$266 million`; `L = $3,614 million / $4,139 million = 87.31577676%`; schedules are USD millions except per-share amounts. Sources retrieved 2026-11-15 at approximately 02:20 CST.

# Result

The probability-weighted scenario value is **$32.17 per share**. Outcome values range from **$53.01** for Marketplace Renewal to **$0** for Debt Restructuring.

The model keeps every Weigh-stage outcome and probability unchanged. No new evidence contradicted those choices.

A financing-model inconsistency remains: the Weigh paths contemplated early debt reduction in O1 and O2, but the Model policy requires the latest-balance-sheet `L` unless evidence establishes a different amount lenders would provide. Applying `L = 87.32%` to positive net investment causes modeled debt to rise in O1 and O2. The zero-net-borrowing sensitivity partially isolates this effect, but does not model discretionary debt repayment.

# Primary evidence key

- **S1:** Bath & Body Works, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), Item 7, Item 8 statements and Notes 5, 7, 12 and 13. Historical margins, capex, D&A, debt, working capital, tax and segment evidence.
- **S2:** Bath & Body Works, [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), pp. 3–7, 11–14 and MD&A pp. 15–25. Latest statements, channels, debt, tax, cash flow and one-offs.
- **S3:** Bath & Body Works, [Q2 2026 earnings release](https://www.sec.gov/Archives/edgar/data/701985/000070198526000025/ex991bbwi-20262qearningsre.htm), “Second Quarter Results,” “2026 Guidance,” and forecast reconciliation. Fiscal 2026 guidance and Q2 adjustments.
- **S4:** Bath & Body Works, [Q2 2026 investor presentation](https://investors.bbwinc.com/static-files/0d4702bf-5ad1-4561-a797-7e8f4e4c774e), pp. 22–32. Channels, categories, guidance, cost actions and maturities.
- **S5:** Bath & Body Works, [Q1 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000014/bbwi-20260502.htm), pp. 6, 10 and MD&A pp. 16–18. Q1 capex, D&A, tax and average borrowing cost.
- **S6:** Bath & Body Works, [Q3 2025 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198525000035/bbwi-20251101.htm), pp. 3–7 and MD&A pp. 21–22. Seasonality and comparative working-capital cash flows.
- **S7:** Federal Reserve, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1. Longer-run median real GDP growth of 2.0% and PCE inflation of 2.0%.

All company sources were retrieved 2026-11-15 at approximately 02:20 CST.

# Period-one construction

Fiscal 2026 revenue guidance is `$7,291 × (1 − 3.25%) = $7,054.0 million`. First-half actual revenue was `$2,892 million`. The Q3 guidance midpoint is `$1,594 × (1 − 3.75%) = $1,534.2 million`, implying Q4 revenue of `$2,627.8 million`. [S2–S4]

Because the valuation date is fifteen days into Q4, the model treats 10% of Q4 revenue as already earned and 90%, or `$2,365.0 million`, as future. Period one also includes the first three quarters and fifteen days of Q4 of the next fiscal year, represented by a `$4,689.0 million` component before applying outcome-specific change. The 10% timing allocation is a judgment.

The clean Q2 annualized comparator is:

- Revenue: `$1,514 × 4 = $6,056 million`.
- Operating income: adjusted `$225 million − $80 million` tariff refund = `$145 million`; margin `9.58%`.
- Capex: `($98 million H1 − $49 million Q1) × 4 = $196 million`.
- D&A: `($120 million H1 − $61 million Q1) × 4 = $236 million`.
- Tax rate: `28.0%`.

These are derived from S2, S3 and S5. The annualized revenue and margin are seasonally depressed because Q4 generates a disproportionate share of annual sales and earnings.

Known post-August 1 cash uses—the `$253 million` debt redemption and `$40 million` dividend—are already reflected in the Research-stage excess-cash estimate. With no filed Q3 2026 cash flow at the valuation date, operating cash generated or spent from August 2 through November 15 is assumed to be net zero. This is a material judgment; historical Q3 free cash flow ranged from approximately negative `$164 million` in fiscal 2024 to negative `$1 million` in fiscal 2025. [S2, S6]

# Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---:|---|---|
| Revenue starting point | Forward twelve-month revenue, USD millions | P1: 7,160 / 7,054 / 6,913 / 6,631 / 6,349 | O1–O5 | Derived from fiscal 2026 guidance and period timing. Outcome changes are judgments tied to the Weigh mechanisms. |
| Channel drivers | Stores, direct, international/other shares of revenue | Outcome-specific schedules below | O1–O4 | Q2 shares were about 74.7%, 18.2% and 7.1%; direct grew 3%, international/other 24.9%, while stores fell 5.4%. [S2, Results of Operations] |
| Operating margin | Operating income/revenue, after SBC | 3%–17.5% depending on outcome | O1–O5 | Fiscal 2021–2025 reported margins were 25.49%, 18.20%, 17.30%, 17.33% and 15.44%; fiscal 2025 adjusted margin was 15.86%. P1 guidance-derived margin is about 13.7%. [S1; S4 pp. 26, 29] |
| One-offs | Excluded from normalized forward earnings | No settlement, refund, tax-resolution or sale gains | All | Q2/H1 included the `$88 million` interchange settlement, approximately `$85 million` tariff refunds and interest, and a `$62 million` tax benefit. [S2 pp. 3, 7; S3 adjusted-information notes] |
| SBC | Remains an expense in net income | No add-back | All | Policy requirement; fiscal 2021–2025 SBC ranged from `$31–43 million`. [S1, cash-flow statements] |
| Tax | Tax on positive pretax income | 26.8% P1, 26.7% P2, 26.5% thereafter | O1–O4 | Fiscal 2026 guidance is 26.8%; Q2 clean rate was 28.0%. No tax benefit is recognized on modeled O5 losses. [S2 Note 6; S4 p. 26] |
| Capex | Cash PP&E additions/revenue | P1 1.8%–3.6%; terminal 3.0%–5.0% | All | Fiscal 2021–2025 ratios were 2.60%, 4.34%, 4.01%, 3.09% and 3.25%; fiscal 2026 guidance is `$240 million`. [S1; S3 forecast reconciliation] |
| D&A | D&A/revenue | P1 3.4%–3.7%; terminal 3.0%–3.3% | All | Fiscal 2021–2025 ratios were 2.60%, 2.92%, 3.62%, 3.86% and 3.48%. Q2 annualized D&A was `$236 million`. [S1, S2, S5] |
| Working capital | AR + inventory − AP − accrued expenses | Opening balance negative `$195 million` | All | Latest filed amounts: AR 154 + inventory 883 − AP 676 − accrued 556. Supplier-finance growth makes reported history unusually favorable. [S2 balance sheet and cash-flow statement] |
| Other reinvestment | Finance-lease principal and cash implementation/exit expenditures not captured in capex or same-period NI | 0%–2.0% of revenue | All | Judgment based on finance-lease payments, transformation needs and outcome-specific exit costs. It is not an SBC add-back. |
| Gross operating invested capital | Noncash operating assets before noninterest operating liabilities | Opening `$4,139 million` | All | AR 154 + inventory 883 + other current 138 + PP&E 1,106 + lease asset 1,012 + goodwill 628 + trade name 165 + other operating assets 53. [S2 balance sheet and Notes 4–5] |
| `L` | Latest filed debt/gross operating invested capital | `3,614 / 4,139 = 87.3158%` | O1–O4 | Latest balance-sheet debt from S2. Applied mechanically to net investment as required. |
| Opening debt | Post-redemption principal at valuation date | `$3,382 million` | All | Filed maturities less the subsequent `$250 million` 2029-note redemption. Weighted coupon is 6.6703%. [S2 Note 7 and subsequent event] |
| Interest | Interest on opening annual debt | O1/O2 6.7%→7.2%; O3 6.7%→8.5%; O4 6.7%→10%; O5 7%→12% | All | Existing coupons and Q1 average rate of 7.0% are sourced facts; stressed refinancing paths are judgments tied to each mechanism. [S2 Note 7; S5 MD&A] |
| Shares | Constant diluted shares | `202.645313 million` | All | Research-stage best-supported count; no buyback accretion. Fiscal 2026 guidance assumes no repurchases. [S3, 2026 Guidance] |
| Excess assets | Added once to equity value | `$266 million` | All | `$151 million` excess cash plus `$115 million` Easton assets. Investment income is excluded from forecast earnings. |
| Terminal growth | Perpetual nominal growth | O1 2.5%; O2 1%; O3 1%; O4 0% | O1–O4 | Judgments below the Fed’s roughly 4% longer-run nominal GDP reference. [S7 Table 1] |
| O5 recovery | Recovery to common after restructuring | `$0` | O5 | Judgment: modeled owner deficits and `$3.382 billion` debt exhaust the common claim; the latest filing also reports a shareholders’ deficit. [S2 balance sheet] |

# O1 — Marketplace Renewal

P1 assumes the product, brand and marketplace work produces a 2.26% improvement in the next-fiscal-year component, resulting in total P1 revenue 1.5% above fiscal 2026 guidance midpoint. The 15% operating margin is supported by the `$200 million` fiscal 2026 savings target, remaining transformation work and recovery from the clean Q2 margin; it remains below fiscal 2025 adjusted margin. [S3; S4 pp. 22, 26]

| P1 line | Outcome | Guidance | Latest clean-quarter annualized | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 7,160.0 | 6,999.4–7,108.7 | 6,056.0 | No quantitative 2027 target; management seeks “sustainable, durable growth in 2027” |
| Operating margin | 15.00% | ~13.70% derived | 9.58% | `$250 million` two-year cost program; about `$200 million` in FY26 |
| Capex | 257.8 | 240.0 | 196.0 | No post-FY26 target |
| D&A | 243.4 | Not given | 236.0 | None |
| Tax | 26.80% | 26.80% | 28.00% | None |

| Line | P1 2027-11-15 | P2 2028-11-15 | P3 2029-11-15 | P4 2030-11-15 | P5 2031-11-15 | P6 2032-11-15 | P7 2033-11-15 | P8 2034-11-15 | P9 2035-11-15 | P10 2036-11-15 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Revenue | 7,160.0 | 7,410.6 | 7,707.0 | 7,976.8 | 8,216.1 | 8,462.6 | 8,699.5 | 8,934.4 | 9,166.7 | 9,395.9 |
| Store revenue | 5,334.2 | 5,500.3 | 5,698.9 | 5,876.2 | 6,029.7 | 6,187.1 | 6,336.1 | 6,482.4 | 6,625.5 | 6,765.0 |
| Direct revenue | 1,310.3 | 1,361.9 | 1,422.4 | 1,478.4 | 1,529.1 | 1,581.6 | 1,632.6 | 1,683.6 | 1,734.5 | 1,785.2 |
| International/other revenue | 515.5 | 548.4 | 585.7 | 622.2 | 657.3 | 693.9 | 730.8 | 768.4 | 806.7 | 845.6 |
| Revenue growth | 1.50% | 3.50% | 4.00% | 3.50% | 3.00% | 3.00% | 2.80% | 2.70% | 2.60% | 2.50% |
| Operating margin | 15.00% | 16.00% | 16.70% | 17.20% | 17.50% | 17.50% | 17.40% | 17.30% | 17.20% | 17.00% |
| Operating income | 1,074.0 | 1,185.7 | 1,287.1 | 1,372.0 | 1,437.8 | 1,480.9 | 1,513.7 | 1,545.7 | 1,576.7 | 1,597.3 |
| Interest on opening debt | 226.6 | 230.4 | 237.8 | 245.0 | 251.9 | 255.5 | 263.8 | 270.3 | 282.2 | 292.0 |
| Interest rate | 6.70% | 6.70% | 6.80% | 6.90% | 7.00% | 7.00% | 7.10% | 7.10% | 7.20% | 7.20% |
| Tax rate | 26.80% | 26.70% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% |
| Net income attributable to common | 620.3 | 700.3 | 771.2 | 828.4 | 871.6 | 900.7 | 918.7 | 937.4 | 951.4 | 959.4 |
| D&A | 243.4 | 252.0 | 262.0 | 271.2 | 279.3 | 287.7 | 295.8 | 299.3 | 302.5 | 310.1 |
| Capex | 257.8 | 266.8 | 277.5 | 279.2 | 287.6 | 321.6 | 356.7 | 384.2 | 421.7 | 469.8 |
| Working-capital investment | 28.6 | 29.6 | 23.1 | 23.9 | 24.6 | 16.9 | 17.4 | 17.9 | 9.2 | 9.4 |
| Other identified reinvestment | 21.5 | 22.2 | 23.1 | 23.9 | 24.6 | 25.4 | 26.1 | 26.8 | 27.5 | 28.2 |
| Net investment | 64.4 | 66.7 | 61.7 | 55.8 | 57.5 | 76.2 | 104.4 | 129.5 | 155.8 | 197.3 |
| Net borrowing | 56.3 | 58.2 | 53.8 | 48.8 | 50.2 | 66.5 | 91.2 | 113.1 | 136.1 | 172.3 |
| Owner cash flow | 612.1 | 691.8 | 763.4 | 821.3 | 864.3 | 891.1 | 905.4 | 921.0 | 931.6 | 934.3 |
| Ending debt | 3,438.3 | 3,496.5 | 3,550.3 | 3,599.1 | 3,649.3 | 3,715.8 | 3,807.0 | 3,920.1 | 4,056.1 | 4,228.4 |
| Ending net PP&E | 1,120.3 | 1,135.1 | 1,150.6 | 1,158.5 | 1,166.7 | 1,200.6 | 1,261.5 | 1,346.4 | 1,465.5 | 1,625.3 |
| Ending working capital | (166.4) | (136.7) | (113.6) | (89.7) | (65.0) | (48.1) | (30.7) | (12.8) | (3.7) | 5.7 |
| Ending operating invested capital | 4,203.4 | 4,270.1 | 4,331.8 | 4,387.6 | 4,445.1 | 4,521.3 | 4,625.7 | 4,755.2 | 4,911.1 | 5,108.4 |

P1 owner-cash bridge: `620.3 + 243.4 − 257.8 − 28.6 − 21.5 + 56.3 = $612.1 million`, or 8.55% of revenue.

Terminal year 11 has revenue `$9,630.8 million`, 17% margin, D&A `$317.8 million`, capex `$481.5 million`, working-capital investment `$9.6 million`, other reinvestment `$28.9 million`, net investment `$202.2 million` and owner cash `$953.9 million`. Reinvestment/NOPAT is 16.81%; `g/reinvestment = 14.88%`, and incremental balance-sheet ROIC is 14.51%, both above `r`.

That excess return is justified only in O1 by the Research-stage **Brand, trust and reputation** moat: accumulated fragrance preference and trust retain demand while renewed products and distribution expand reach. It is assumed to remain operative beyond P10 in this outcome; its end condition is renewed demand erosion, successful imitation or substitution. Total book ROIC is 23.43%, reflecting legacy assets and unrecognized internally built brand capital rather than solely new investment.

- Central value: **$53.01/share**
- Net borrowing set to zero: **$47.33**
- `r − 100 bp`: **$61.63**
- `r + 100 bp`: **$46.53**
- P6–P10 ratios held at P5 levels: **$55.78**; this sensitivity reduces the central terminal capex fade and therefore does not satisfy the central reinvestment discipline.

# O2 — Cost-Led Plateau

P1 is set at the fiscal 2026 revenue-guidance midpoint. Margin reaches 14% as savings offset weak traffic, tariffs, additional marketing and operating deleverage.

| P1 line | Outcome | Guidance | Latest clean-quarter annualized | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 7,054.0 | 6,999.4–7,108.7 | 6,056.0 | No numerical 2027 target |
| Operating margin | 14.00% | ~13.70% derived | 9.58% | Cost program as above |
| Capex | 232.8 | 240.0 | 196.0 | No post-FY26 target |
| D&A | 246.9 | Not given | 236.0 | None |
| Tax | 26.80% | 26.80% | 28.00% | None |

| Line | P1 2027-11-15 | P2 2028-11-15 | P3 2029-11-15 | P4 2030-11-15 | P5 2031-11-15 | P6 2032-11-15 | P7 2033-11-15 | P8 2034-11-15 | P9 2035-11-15 | P10 2036-11-15 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Revenue | 7,054.0 | 7,018.8 | 7,018.8 | 7,036.3 | 7,071.5 | 7,124.5 | 7,195.8 | 7,282.1 | 7,384.1 | 7,494.8 |
| Store revenue | 5,255.2 | 5,217.3 | 5,205.6 | 5,206.9 | 5,221.1 | 5,248.4 | 5,288.9 | 5,340.2 | 5,402.7 | 5,471.2 |
| Direct revenue | 1,290.9 | 1,286.0 | 1,287.6 | 1,292.3 | 1,300.4 | 1,311.7 | 1,326.4 | 1,344.0 | 1,364.4 | 1,386.5 |
| International/other revenue | 507.9 | 515.5 | 525.6 | 537.1 | 550.0 | 564.4 | 580.5 | 597.9 | 617.0 | 637.1 |
| Revenue growth | 0.00% | (0.50%) | 0.00% | 0.25% | 0.50% | 0.75% | 1.00% | 1.20% | 1.40% | 1.50% |
| Operating margin | 14.00% | 14.20% | 14.40% | 14.50% | 14.50% | 14.50% | 14.50% | 14.50% | 14.50% | 14.50% |
| Operating income | 987.6 | 996.7 | 1,010.7 | 1,020.3 | 1,025.4 | 1,033.1 | 1,043.4 | 1,055.9 | 1,070.7 | 1,086.7 |
| Interest on opening debt | 226.6 | 227.8 | 232.5 | 237.4 | 242.5 | 244.3 | 249.7 | 252.4 | 259.3 | 263.7 |
| Interest rate | 6.70% | 6.70% | 6.80% | 6.90% | 7.00% | 7.00% | 7.10% | 7.10% | 7.20% | 7.20% |
| Tax rate | 26.80% | 26.70% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% |
| Net income attributable to common | 557.0 | 563.6 | 572.0 | 575.4 | 575.4 | 579.8 | 583.3 | 590.6 | 596.4 | 604.9 |
| D&A | 246.9 | 245.7 | 242.1 | 239.2 | 240.4 | 242.2 | 241.1 | 244.0 | 243.7 | 247.3 |
| Capex | 232.8 | 231.6 | 231.6 | 232.2 | 233.4 | 249.4 | 266.2 | 284.0 | 306.4 | 327.5 |
| Working-capital investment | 14.1 | 14.0 | 14.0 | 14.1 | 14.1 | 10.7 | 7.2 | 5.8 | 3.7 | 3.7 |
| Other identified reinvestment | 21.2 | 21.1 | 21.1 | 21.1 | 21.2 | 14.2 | 10.8 | 7.3 | 3.7 | 0.0 |
| Net investment | 21.2 | 21.1 | 24.6 | 28.1 | 28.3 | 32.1 | 43.2 | 53.2 | 70.1 | 83.9 |
| Net borrowing | 18.5 | 18.4 | 21.4 | 24.6 | 24.7 | 28.0 | 37.7 | 46.4 | 61.3 | 73.3 |
| Owner cash flow | 554.3 | 560.9 | 568.9 | 571.8 | 571.8 | 575.7 | 577.8 | 583.8 | 587.5 | 594.3 |
| Ending debt | 3,400.5 | 3,418.9 | 3,440.3 | 3,464.9 | 3,489.6 | 3,517.6 | 3,555.3 | 3,601.7 | 3,662.9 | 3,736.2 |
| Ending net PP&E | 1,091.9 | 1,077.9 | 1,067.3 | 1,060.3 | 1,053.2 | 1,060.3 | 1,085.5 | 1,125.6 | 1,188.3 | 1,268.5 |
| Ending working capital | (180.9) | (166.9) | (152.8) | (138.7) | (124.6) | (113.9) | (106.7) | (100.9) | (97.2) | (93.5) |
| Ending operating invested capital | 4,160.2 | 4,181.2 | 4,205.8 | 4,233.9 | 4,262.2 | 4,294.3 | 4,337.5 | 4,390.6 | 4,460.8 | 4,544.7 |

P1 owner-cash bridge: `557.0 + 246.9 − 232.8 − 14.1 − 21.2 + 18.5 = $554.3 million`, or 7.86% of revenue.

Terminal year 11 has revenue `$7,569.8 million`, 14.5% margin, D&A `$249.8 million`, capex `$330.8 million`, working-capital investment `$3.8 million`, no other reinvestment, net investment `$84.8 million` and owner cash `$598.3 million`. Reinvestment/NOPAT is 10.51%; `g/reinvestment = 9.52%` and incremental balance-sheet ROIC is 9.42%, both approximately equal to or below `r`. No terminal moat return is assumed. Total book ROIC of 17.74% is a legacy accounting return, not the modeled return on new capital.

- Central value: **$32.82/share**
- Net borrowing set to zero: **$30.72**
- `r − 100 bp`: **$36.96**
- `r + 100 bp`: **$29.55**
- P6–P10 ratios held at P5 levels: **$32.44**

# O3 — Channel Dilution

This path models retained brand demand but a shift from stores toward direct, wholesale and international channels. Store revenue falls from 73% to 60% of the total while direct rises to 25% and international/other to 15%. The lower-margin channel mix and stranded store costs drive the operating-margin decline.

| P1 line | Outcome | Guidance | Latest clean-quarter annualized | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 6,912.9 | 6,999.4–7,108.7 | 6,056.0 | Marketplace expansion exists; no quantitative P1 contract |
| Operating margin | 12.00% | ~13.70% derived | 9.58% | No channel-margin target |
| Capex | 200.5 | 240.0 | 196.0 | None |
| D&A | 255.8 | Not given | 236.0 | None |
| Tax | 26.80% | 26.80% | 28.00% | None |

| Line | P1 2027-11-15 | P2 2028-11-15 | P3 2029-11-15 | P4 2030-11-15 | P5 2031-11-15 | P6 2032-11-15 | P7 2033-11-15 | P8 2034-11-15 | P9 2035-11-15 | P10 2036-11-15 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Revenue | 6,912.9 | 6,774.7 | 6,639.2 | 6,539.6 | 6,474.2 | 6,441.8 | 6,441.8 | 6,457.9 | 6,490.2 | 6,538.9 |
| Store revenue | 5,046.4 | 4,847.7 | 4,654.8 | 4,490.5 | 4,352.1 | 4,237.3 | 4,144.2 | 4,061.3 | 3,987.9 | 3,923.3 |
| Direct revenue | 1,313.5 | 1,332.4 | 1,350.0 | 1,373.3 | 1,402.7 | 1,438.7 | 1,481.6 | 1,528.4 | 1,579.3 | 1,634.7 |
| International/other revenue | 553.0 | 594.7 | 634.4 | 675.8 | 719.4 | 765.9 | 816.0 | 868.2 | 923.1 | 980.8 |
| Revenue growth | (2.00%) | (2.00%) | (2.00%) | (1.50%) | (1.00%) | (0.50%) | 0.00% | 0.25% | 0.50% | 0.75% |
| Operating margin | 12.00% | 11.50% | 11.00% | 10.80% | 10.80% | 10.90% | 11.00% | 11.20% | 11.40% | 11.50% |
| Operating income | 829.6 | 779.1 | 730.3 | 706.3 | 699.2 | 702.2 | 708.6 | 723.3 | 739.9 | 752.0 |
| Interest on opening debt | 226.6 | 235.5 | 254.8 | 267.7 | 276.5 | 285.9 | 287.3 | 290.7 | 295.0 | 300.3 |
| Interest rate | 6.70% | 7.00% | 7.60% | 8.00% | 8.25% | 8.50% | 8.50% | 8.50% | 8.50% | 8.50% |
| Tax rate | 26.80% | 26.70% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% |
| Net income attributable to common | 441.4 | 398.5 | 349.5 | 322.4 | 310.7 | 306.0 | 309.6 | 318.0 | 327.0 | 332.0 |
| D&A | 255.8 | 243.9 | 232.4 | 222.3 | 213.6 | 212.6 | 206.1 | 206.7 | 207.7 | 209.2 |
| Capex | 200.5 | 196.5 | 192.5 | 196.2 | 194.2 | 206.1 | 231.9 | 251.9 | 272.6 | 292.3 |
| Working-capital investment | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| Other identified reinvestment | 34.6 | 33.9 | 33.2 | 32.7 | 32.4 | 25.8 | 19.3 | 12.9 | 6.5 | 0.0 |
| Net investment | (20.7) | (13.5) | (6.6) | 6.5 | 12.9 | 19.3 | 45.1 | 58.1 | 71.4 | 83.0 |
| Net borrowing | (18.1) | (11.8) | (5.8) | 5.7 | 11.3 | 16.9 | 39.4 | 50.7 | 62.3 | 72.5 |
| Owner cash flow | 444.0 | 400.2 | 350.4 | 321.5 | 309.0 | 303.5 | 303.9 | 310.6 | 318.0 | 321.5 |
| Ending debt | 3,363.9 | 3,352.1 | 3,346.3 | 3,352.0 | 3,363.3 | 3,380.2 | 3,419.5 | 3,470.3 | 3,532.6 | 3,605.1 |
| Ending net PP&E | 1,050.7 | 1,003.3 | 963.4 | 937.3 | 917.9 | 911.4 | 937.2 | 982.4 | 1,047.3 | 1,130.3 |
| Ending working capital | (195.0) | (195.0) | (195.0) | (195.0) | (195.0) | (195.0) | (195.0) | (195.0) | (195.0) | (195.0) |
| Ending operating invested capital | 4,118.3 | 4,104.7 | 4,098.1 | 4,104.6 | 4,117.6 | 4,136.9 | 4,182.0 | 4,240.1 | 4,311.5 | 4,394.5 |

P1 owner-cash bridge: `441.4 + 255.8 − 200.5 − 0 − 34.6 − 18.1 = $444.0 million`, or 6.42% of revenue.

Terminal year 11 has revenue `$6,604.3 million`, 11.5% margin, D&A `$211.3 million`, capex `$295.2 million`, no working-capital or other reinvestment, net investment `$83.9 million` and owner cash `$322.4 million`. Reinvestment/NOPAT is 15.03%; `g/reinvestment = 6.66%`, incremental balance-sheet ROIC is 6.59%, and both are below `r`.

- Central value: **$19.52/share**
- Net borrowing set to zero: **$17.70**
- `r − 100 bp`: **$21.77**
- `r + 100 bp`: **$17.74**
- P6–P10 ratios held at P5 levels: **$18.22**

# O4 — Brand Rejection

P1 assumes broad category and brand rejection rather than merely channel migration. Revenue is 6% below guidance midpoint, and the 8% margin reflects fixed-cost deleverage and heavier promotions. Capex is cut well below guidance, while working-capital liquidation releases cash.

| P1 line | Outcome | Guidance | Latest clean-quarter annualized | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 6,630.8 | 6,999.4–7,108.7 | 6,056.0 | No downside target |
| Operating margin | 8.00% | ~13.70% derived | 9.58% | No downside target |
| Capex | 159.1 | 240.0 | 196.0 | Closure/maintenance judgment |
| D&A | 236.1 | Not given | 236.0 | None |
| Tax | 26.80% | 26.80% | 28.00% | None |

| Line | P1 2027-11-15 | P2 2028-11-15 | P3 2029-11-15 | P4 2030-11-15 | P5 2031-11-15 | P6 2032-11-15 | P7 2033-11-15 | P8 2034-11-15 | P9 2035-11-15 | P10 2036-11-15 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Revenue | 6,630.8 | 6,232.9 | 5,921.3 | 5,684.4 | 5,513.9 | 5,403.6 | 5,349.6 | 5,349.6 | 5,349.6 | 5,349.6 |
| Store revenue | 4,973.1 | 4,640.1 | 4,375.2 | 4,168.6 | 4,012.9 | 3,902.6 | 3,833.9 | 3,804.2 | 3,774.4 | 3,744.7 |
| Direct revenue | 1,193.5 | 1,142.7 | 1,105.3 | 1,080.0 | 1,066.0 | 1,062.7 | 1,069.9 | 1,087.8 | 1,105.6 | 1,123.4 |
| International/other revenue | 464.2 | 450.2 | 440.8 | 435.8 | 435.0 | 438.3 | 445.8 | 457.7 | 469.6 | 481.5 |
| Revenue growth | (6.00%) | (6.00%) | (5.00%) | (4.00%) | (3.00%) | (2.00%) | (1.00%) | 0.00% | 0.00% | 0.00% |
| Operating margin | 8.00% | 7.00% | 6.00% | 5.50% | 5.50% | 5.80% | 6.00% | 6.50% | 7.00% | 7.50% |
| Operating income | 530.5 | 436.3 | 355.3 | 312.6 | 303.3 | 313.4 | 321.0 | 347.7 | 374.5 | 401.2 |
| Interest on opening debt | 226.6 | 250.8 | 297.0 | 325.4 | 321.4 | 318.5 | 317.1 | 316.2 | 315.2 | 315.2 |
| Interest rate | 6.70% | 7.50% | 9.00% | 10.00% | 10.00% | 10.00% | 10.00% | 10.00% | 10.00% | 10.00% |
| Tax rate | 26.80% | 26.70% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% | 26.50% |
| Net income attributable to common | 222.4 | 136.0 | 42.8 | (12.7) | (18.1) | (5.1) | 2.9 | 23.2 | 43.5 | 63.2 |
| D&A | 236.1 | 218.2 | 201.3 | 187.6 | 176.4 | 167.5 | 160.5 | 160.5 | 160.5 | 160.5 |
| Capex | 159.1 | 137.1 | 118.4 | 113.7 | 121.3 | 129.7 | 139.1 | 149.8 | 160.5 | 160.5 |
| Working-capital investment | (33.2) | (31.2) | (29.6) | (17.1) | (11.0) | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| Other identified reinvestment | 66.3 | 62.3 | 59.2 | 45.5 | 33.1 | 21.6 | 10.7 | 0.0 | 0.0 | 0.0 |
| Net investment | (43.8) | (49.9) | (53.3) | (45.5) | (33.1) | (16.2) | (10.7) | (10.7) | 0.0 | 0.0 |
| Net borrowing | (38.2) | (43.5) | (46.5) | (39.7) | (28.9) | (14.2) | (9.3) | (9.3) | 0.0 | 0.0 |
| Owner cash flow | 228.0 | 142.3 | 49.6 | (7.0) | (13.9) | (3.0) | 4.2 | 24.6 | 43.5 | 63.2 |
| Ending debt | 3,343.8 | 3,300.2 | 3,253.7 | 3,214.0 | 3,185.1 | 3,171.0 | 3,161.6 | 3,152.3 | 3,152.3 | 3,152.3 |
| Ending net PP&E | 1,029.1 | 948.1 | 865.2 | 791.3 | 736.1 | 698.3 | 676.9 | 666.2 | 666.2 | 666.2 |
| Ending working capital | (228.2) | (259.3) | (288.9) | (306.0) | (317.0) | (317.0) | (317.0) | (317.0) | (317.0) | (317.0) |
| Ending operating invested capital | 4,095.2 | 4,045.4 | 3,992.1 | 3,946.6 | 3,913.5 | 3,897.3 | 3,886.6 | 3,875.9 | 3,875.9 | 3,875.9 |

P1 owner-cash bridge: `222.4 + 236.1 − 159.1 − (−33.2) − 66.3 − 38.2 = $228.0 million`, or 3.44% of revenue.

Terminal year 11 has revenue `$5,349.6 million`, 7.5% margin, D&A and capex of `$160.5 million`, no growth investment and owner cash `$63.2 million`. With zero terminal growth and reinvestment, return on new capital is reported as 0%; total book ROIC is 7.61%, below `r`.

- Central value: **$4.63/share**
- Net borrowing set to zero: **$4.78**; it is higher because the central formula uses shrinking investment to repay debt.
- `r − 100 bp`: **$4.97**
- `r + 100 bp`: **$4.36**
- P6–P10 ratios held at P5 levels: **$1.81**

# O5 — Debt Restructuring

This outcome is valued as a three-year failure path followed by restructuring, not as a going-concern perpetuity. Revenue declines 10%, 12% and 15%; supplier-finance unwind absorbs working capital; lenders provide no incremental financing; and owners fund the shortfall at `r`.

| P1 line | Outcome | Guidance | Latest clean-quarter annualized | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 6,348.6 | 6,999.4–7,108.7 | 6,056.0 | None |
| Operating margin | 3.00% | ~13.70% derived | 9.58% | None |
| Capex | 114.3 | 240.0 | 196.0 | Distress maintenance judgment |
| D&A | 236.0 | Not given | 236.0 | None |
| Tax | 0.00% | 26.80% | 28.00% | No tax benefit on loss |

| Line | P1 2027-11-15 | P2 2028-11-15 | P3 2029-11-15/event |
|---|---:|---:|---:|
| Revenue | 6,348.6 | 5,586.8 | 4,748.8 |
| Operating margin | 3.00% | 0.00% | (3.00%) |
| Interest rate | 7.00% | 10.00% | 12.00% |
| Interest on opening debt | 236.7 | 338.2 | 405.8 |
| Net income attributable to common | (46.3) | (338.2) | (548.3) |
| D&A | 236.0 | 200.0 | 150.0 |
| Capex | 114.3 | 83.8 | 47.5 |
| Working-capital investment/supplier-finance unwind | 222.2 | 223.5 | 237.4 |
| Other identified reinvestment | 127.0 | 111.7 | 71.2 |
| Net borrowing—failed access | 0.0 | 0.0 | 0.0 |
| Owner cash flow/owner funding | (273.7) | (557.2) | (754.4) |
| Ending debt before event | 3,382.0 | 3,382.0 | 3,382.0 |
| Ending operating invested capital | 4,366.4 | 4,585.4 | 4,791.6 |

P1 bridge: `−46.3 + 236.0 − 114.3 − 222.2 − 127.0 + 0 = −$273.7 million`.

Discounted owner funding plus excess assets produces unfloored equity of negative `$1,021.7 million`, or negative `$5.04/share`. Common recovery is a `$0` judgment, so the reported value is floored at:

- Central value: **$0.00/share**
- Net borrowing set to zero: **$0.00**
- `r ± 100 bp`: **$0.00**

# Cross-outcome checks and sensitivities

The DCF formula is:

`equity value = PV(P1–P10 owner cash) + PV(terminal owner cash/(r−g)) + $266 million excess assets`.

Debt is not separately subtracted because net income is already after interest and the owner-cash bridge includes net borrowing. Excess-asset income is excluded, avoiding double counting. Dividends, acquisitions and buybacks are not separate forecast items.

The weighted sensitivities are:

| Sensitivity | Weighted per-share value |
|---|---:|
| Central | **$32.17** |
| Net borrowing set to zero | $29.45 |
| `r − 100 bp` | $36.64 |
| `r + 100 bp` | $28.71 |
| P6–P10 ratios held at P5 levels | $32.19 |

The terminal-growth and new-capital checks are:

| Outcome | Terminal `g` | Reinvestment/NOPAT | `g/reinvestment` | Incremental balance-sheet ROIC | Comparison with `r` |
|---|---:|---:|---:|---:|---|
| O1 | 2.50% | 16.81% | 14.88% | 14.51% | Above; supported only by the named outcome-dependent brand moat |
| O2 | 1.00% | 10.51% | 9.52% | 9.42% | At or below `r` |
| O3 | 1.00% | 15.03% | 6.66% | 6.59% | Below `r` |
| O4 | 0.00% | 0.00% | 0.00% | 0.00% | Below `r` |
| O5 | None | — | — | — | Restructuring mechanism |

# Limitations and unresolved model questions

- Gross operating invested capital is used for `L`. Netting all noninterest operating liabilities would produce an economically awkward debt share above 100% because BBWI has a shareholders’ deficit after large historic buybacks.
- The latest balance sheet predates the valuation date by more than three months. Known debt and dividend cash uses are included, but the central model assumes zero net intervening operating cash because Q3 2026 had not been filed.
- O1’s terminal capex reaches 5.0% of revenue, above the five-year historical high of 4.34%. This is the reinvestment necessary to avoid assigning the brand implausibly high capital-free growth.
- O2 and O3 terminal capex of 4.37% and 4.47% is near or modestly above the historical peak. These amounts enforce returns on new capital no higher than the evidence supports.
- O3 and O4 refinancing rates are judgments conditional on deterioration; no lender commitment fixes those future spreads.
- O5’s zero recovery is a judgment, not a sourced bankruptcy appraisal. A secured-claim waterfall, lease rejection analysis and asset-sale appraisal would be required to establish a nonzero recovery.
- No market quote, analyst target, consensus estimate or reverse DCF entered any outcome, probability or assumption.

Change log: none. The outcome definitions and probabilities are unchanged; per-share values are established for the first time in this stage.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Marketplace Renewal | 25% | $53.01 |
| O2 | Cost-Led Plateau | 44% | $32.82 |
| O3 | Channel Dilution | 21% | $19.52 |
| O4 | Brand Rejection | 8% | $4.63 |
| O5 | Debt Restructuring | 2% | $0.00 |
| **Total/scenario value** |  | **100%** | **$32.17** |