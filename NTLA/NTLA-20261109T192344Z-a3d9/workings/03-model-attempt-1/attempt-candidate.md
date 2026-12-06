**Constants —** `r = 0.0486 + 0.0441 = 0.0927` (9.27%): 4.86% U.S. nominal 10-year par yield observed November 6, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row, “10 Yr”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus 4.41% November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date November 9, 2026; diluted shares 146.656668 million; valuation-date excess assets $372.682 million; `L = $73.731m / ($476.256m − $215.740m) = 28.30190852%`; schedules are USD millions except prices, treatments, shares, percentages and per-share values.

# NTLA — Model

## Conclusion

The probability-weighted scenario value is **$19.04 per diluted share**. This is a scenario value, not a statistical expectation or market-price comparison. No market quote, analyst target, consensus estimate or reverse DCF entered the calculation.

Only O1–O3 produce positive common-equity values after required owner funding:

| Outcome | Value/share | Probability | Weighted contribution |
|---|---:|---:|---:|
| O1 Dual franchise | $56.92 | 16% | $9.11 |
| O2 HAE franchise | $23.37 | 40% | $9.35 |
| O3 ATTR rescue | $7.29 | 8% | $0.58 |
| O4–O7 combined | $0.00 | 36% | $0.00 |
| **Total** |  | **100%** | **$19.04** |

The model is reproduced in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261109T192344Z-a3d9/workings/03-model-dcf.ps1). It uses decimal arithmetic, tests `0.10 + 0.20 = 0.30`, and compounds discount factors by repeated decimal multiplication. Final script SHA-256: `DB4F8877D51F27995424AEE1397401D0EB9A60475770BE6E61E381E5F7ED6960`.

## Evidence and timing

Primary sources were retrieved November 9, 2026, approximately 14:22 CST.

- [Intellia Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm): cover page; financial statements pp. 3–6; Notes 3, 8 and 10–12; MD&A pp. 24–30.
- [Intellia Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526337952/ntla-20260630.htm): cash-flow statement p. 6.
- [Intellia 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm): income taxes, Note 14, pp. F-18–F-19.
- [Intellia, Phase 3 HAELO Topline Data](https://www.sec.gov/Archives/edgar/data/1652130/000119312526179401/d138980dex992.htm): slide 12, treated-patient population and chronic-therapy costs.
- [BioCryst Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/882796/000162828026070112/bcrx-20260930.htm), [Alnylam Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1178670/000117867026000076/alny-20260930.htm), and [BridgeBio Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1743881/000174388126000034/bbio-20260930.htm): nine-month revenue and cost-of-revenue statements used as gross-margin analogs.

Period labels are:

| Period | End date | Period | End date |
|---|---|---|---|
| P1 | 2027-11-09 | P6 | 2032-11-09 |
| P2 | 2028-11-09 | P7 | 2033-11-09 |
| P3 | 2029-11-09 | P8 | 2034-11-09 |
| P4 | 2030-11-09 | P9 | 2035-11-09 |
| P5 | 2031-11-09 | P10 | 2036-11-09 |

P1 includes only receipts after November 9, 2026: the remaining portion of Q4 2026, Q1–Q3 2027 and the first part of Q4 2027.

## Assumption register

| Assumption | Value and outcomes | Classification and evidence | Uncertainty |
|---|---|---|---|
| Diluted shares | 146.656668m, constant | Derived: 140.358512m October 30 cover shares plus 6.298156m September 30 unvested RSUs. [Q3 10-Q, cover and Note 11.] Options are omitted because their weighted exercise price was $36.57 and aggregate intrinsic value only $1.727m. | October vesting creates a small timing mismatch. No buyback accretion or future dilution is modeled. |
| September 30 excess assets | $426.304m | Derived: $614.807m unrestricted cash/securities − $200m operating minimum + $11.497m equity investments. Restricted cash is excluded. | The $200m operating minimum remains a judgment. |
| Valuation-date excess assets | $372.682m | Derived: $426.304m − estimated $53.622m September 30–November 9 burn. Stub burn is `Q3 operating loss $122.325m × 4 × 40/365`. | No filed November 9 cash balance exists. Investment income is conservatively ignored. This is a date adjustment, not a correction to research’s September 30 figure. |
| HAE addressable pool | About 7,000 treated U.S. patients, including about 4,400 using long-term prophylaxis | Sourced fact: Intellia SEC-filed HAELO deck, slide 12. It also cites a $684,000 weighted annual long-term-prophylaxis cost. | Company presentation estimates depend on third-party market research. |
| Broad HAE starts | 100, 400, 650, 750, 700, 600, 520, 480, 470, 475; O1/O2 | Judgment. Cumulative 5,145 treatments equal about 73.5% of the stated 7,000 treated pool over ten years. | Access, irreversible-treatment acceptance and incident-patient replenishment are unproven. |
| Niche HAE starts | 20, 45, 65, 75, 75, 75, 76, 77, 78, 79; O4 | Judgment. Cumulative 665 treatments equal about 9.5% of the stated pool. | Particularly sensitive to payer restrictions and treatment-center throughput. |
| HAE net price | Broad $1.750m, growing 2%; niche $1.400m, growing 1% | Judgment anchored to Intellia’s $684,000 annual chronic-cost estimate. The broad price represents about 2.6 years of that cost, not management guidance. | Intellia had not set a price at the valuation date. |
| Nex-z starts | 0, 0, 0, 100, 400, 850, 1,250, 1,450, 1,500, 1,510; O1/O3 | Judgment. Nex-z launches in P4 and reaches the partition test by P10. | Clinical benefit, liver safety, label breadth and contemporary incumbent competition remain unresolved. |
| Nex-z price and economics | $1.500m, growing 1.5%; 75% economic share | Price is judgment. The 75% share reflects the filed fact that Regeneron shares approximately 25% of worldwide development costs and profits. [Q3 10-Q, Item 2, p. 24.] “Nex revenue” in the schedules is an economic-revenue proxy, not a GAAP-accounting assertion. | Actual transfer pricing, co-promotion and gross-versus-net presentation are unknown. |
| Product COGS | Broad HAE 15%; niche HAE and nex-z 20% | Judgment bracketed by derived nine-month cost ratios of 2.24% for BioCryst, 4.66% for BridgeBio and 24.79% for Alnylam. | Gene-editing manufacturing, royalties and monitoring could differ materially from all three analogs. |
| Collaboration revenue | O1–O4: $35m declining to zero by P8; O5: $35m growing to $390m; O6/O7: $30m declining | Judgment. Q3 collaboration revenue was $7.163m and nine-month revenue $29.870m; the 10-Q attributes the decline partly to reduced Regeneron revenue and milestones. No signed O5 transaction exists—the rising series is the representative path conditional on R. | Milestones are lumpy and contract-level forecasts are unavailable. |
| R&D and SG&A | Outcome-specific schedules below | Judgments anchored to annualized Q3 R&D of $333.384m and G&A of $184.568m. Q3 filings show lower R&D but higher commercial-build G&A. Successful-product paths retain substantial replacement R&D; O4/O6 downsize. | Commercial infrastructure, post-marketing studies and pipeline spending are not guided numerically. |
| D&A and capex | Product/platform: `D&A = 8 + 1% revenue`; `capex = 6 + 1.2% revenue`; runoff declines and PPE is floored at zero | Judgment anchored to TTM D&A $8.587m and capex $2.902m; Q3 annualized D&A was $7.692m and capex $3.552m. | Commercial manufacturing may require more or less owned capital depending on outsourcing. |
| Working capital | Opening $(27.087)m; product outcomes 5% of revenue, platform 2%, runoff zero | Judgment because Intellia has no product-revenue history. ΔWC is the annual change in this balance. | Gross-to-net reserves and payment terms could make product working capital materially larger. |
| SBC | 15% of R&D plus SG&A in P1, declining 0.7 points annually to an 8% floor | Judgment anchored to $45.950m nine-month SBC, 12.57% of nine-month operating expense. SBC remains inside R&D/SG&A and is never added back. | Future grant value and forfeiture rates are uncertain. |
| Tax | Filed NOL rules, then 21% federal tax; full 21% in terminal year | Derived application of $36.9m pre-2018 NOLs and $1,634.4m post-2017 NOLs limited to 80% of taxable income. Credits and state taxes are omitted conservatively. [2025 10-K, Note 14, pp. F-18–F-19.] | Section 382 changes and credit utilization are uncertain. |
| Financing | `L = 28.3019%` for every operating outcome; 11.1% interest throughout | Required calculation from $73.731m carrying debt and $260.516m opening invested capital. The filed loan bears SOFR, floored at 3%, plus 6.15%, matures September 4, 2031 and had an 11.1% effective cost. It is refinanced at that same cost. | Conditional tranches exist, but no lower lender pricing is evidenced. Owners fund all residual shortfalls at `r` without changing shares. |
| Terminal growth | 2.5% | Judgment below the 4.86% nominal Treasury yield. P9–P10 revenue growth is 2.49% O1, 3.08% O2, 2.18% O3, 2.30% O4 and 2.63% O5. | A one-time treatment’s demand can deplete; perpetual growth therefore requires replacement assets. |
| Terminal return | Reinvestment rate `g/r = 26.9687%`; RONIC and economic-balance-sheet return both 9.27% | Derived constraint. Research found no structural moat, so no perpetual excess return is assumed. Terminal economic invested capital is `NOPAT/r`; other reinvestment fills the gap between required reinvestment and capex less D&A plus ΔWC. | Economic invested capital includes replacement franchise/intangible capital not recognized on the accounting balance sheet. |

## P1 cross-check

The latest-quarter annualized run rate is revenue $28.652m, operating margin `(122.325 × 4)/28.652 = −1,707.73%`, capex $3.552m, D&A $7.692m and tax zero. The company gave no quantitative revenue, margin, capex, D&A or tax guidance. Its observable P1 target was the March 10, 2027 PDUFA date and planned Q1 2027 HAE launch, not a signed sales contract or numerical forecast. [Q3 10-Q, pp. 24–30.]

| Outcome | Metric | P1 forecast | Numerical guidance | Q3 annualized run rate | Management target or signed contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 210.00 | None | 28.652 | Planned Q1 2027 launch; no sales contract |
| O1 | Operating margin | −165.36% | None | −1,707.73% | None |
| O1 | Capex | 8.52 | None | 3.552 | Launch readiness, not numerical |
| O1 | D&A | 10.10 | None | 7.692 | None |
| O1 | Tax | 0.00 | None | 0.00 | None |
| O2 | Revenue | 210.00 | None | 28.652 | Planned Q1 2027 launch; no sales contract |
| O2 | Operating margin | −125.00% | None | −1,707.73% | None |
| O2 | Capex | 8.52 | None | 3.552 | Launch readiness, not numerical |
| O2 | D&A | 10.10 | None | 7.692 | None |
| O2 | Tax | 0.00 | None | 0.00 | None |
| O3 | Revenue | 35.00 | None | 28.652 | Nex-z remains in Phase 3; no P1 product target |
| O3 | Operating margin | −1,357.14% | None | −1,707.73% | None |
| O3 | Capex | 6.42 | None | 3.552 | None |
| O3 | D&A | 8.35 | None | 7.692 | None |
| O3 | Tax | 0.00 | None | 0.00 | None |
| O4 | Revenue | 63.00 | None | 28.652 | Planned Q1 2027 launch; no sales contract |
| O4 | Operating margin | −304.44% | None | −1,707.73% | None |
| O4 | Capex | 6.76 | None | 3.552 | Launch readiness, not numerical |
| O4 | D&A | 8.63 | None | 7.692 | None |
| O4 | Tax | 0.00 | None | 0.00 | None |
| O5 | Revenue | 35.00 | None | 28.652 | No signed renewal transaction |
| O5 | Operating margin | −943.57% | None | −1,707.73% | None |
| O5 | Capex | 6.42 | None | 3.552 | None |
| O5 | D&A | 8.35 | None | 7.692 | None |
| O5 | Tax | 0.00 | None | 0.00 | None |
| O6 | Revenue | 30.00 | None | 28.652 | None |
| O6 | Operating margin | −1,000.00% | None | −1,707.73% | None |
| O6 | Capex | 2.00 | None | 3.552 | None |
| O6 | D&A | 7.50 | None | 7.692 | None |
| O6 | Tax | 0.00 | None | 0.00 | None |
| O7 | Revenue | 30.00 | None | 28.652 | None |
| O7 | Operating margin | −1,166.67% | None | −1,707.73% | None |
| O7 | Capex | 2.00 | None | 3.552 | None |
| O7 | D&A | 7.50 | None | 7.692 | None |
| O7 | Tax | 0.00 | None | 0.00 | None |

The O1/O2/O4 revenue differences exceeding 10% are caused by modeled post-PDUFA product launches: 100 broad treatments or 20 niche treatments during approximately eight post-PDUFA months. O3/O5’s $35m collaboration revenue is 22.2% above the annualized quarter but below TTM collaboration revenue of $52.887m. Margin differences arise because the quarterly comparison has no product revenue, while each outcome carries a different commercial or downsizing mechanism. Product/platform capex above the run rate funds launch and commercial scale; runoff capex below it reflects cessation. O1/O2 D&A above the run rate follows the larger revenue-supporting asset base. No guidance-midpoint test is possible because management supplied no numerical midpoint.

## Schedule conventions

- “Nex” means Intellia’s modeled 75% economic share, not asserted GAAP revenue.
- Operating cash is held at $200m in every operating period; owner funding or distributions keep it there.
- Ending WC is 5% of revenue for O1–O4, 2% for O5 and zero for O6/O7.
- Invested capital starts at $260.516m and rolls by capex − D&A + ΔWC + other reinvestment.
- Other reinvestment is zero in P1–P10 and becomes explicit in the terminal year.
- SBC is a memo amount already expensed in R&D/SG&A.
- Debt is not separately deducted from FCFE values because interest and net borrowing already enter owner cash. O6 separately pays remaining debt and the 7% exit fee when operations terminate.

# Outcome schedules

## O1 — Dual franchise

Broad HAE begins in P1, nex-z in P4. Owner-cash margins fade from 36.40% in P7 to 34.30% in P10. Value is **$56.92/share**, or **$53.44** with the net-borrowing line set to zero.

| P | Collab | HAE | Nex | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35.0 | 175.0 | 0.0 | 210.0 | 26.2 | 330.0 | 201.0 | −347.2 | 8.2 | 0.0 | −355.4 |
| 2 | 30.0 | 714.0 | 0.0 | 744.0 | 107.1 | 340.0 | 265.7 | 31.2 | 9.3 | 0.0 | 21.9 |
| 3 | 25.0 | 1,183.5 | 0.0 | 1,208.5 | 177.5 | 350.0 | 322.0 | 358.9 | 10.1 | 14.0 | 334.8 |
| 4 | 20.0 | 1,392.8 | 112.5 | 1,525.3 | 231.4 | 360.0 | 360.6 | 573.3 | 10.9 | 23.6 | 538.8 |
| 5 | 15.0 | 1,326.0 | 456.8 | 1,797.7 | 290.2 | 370.0 | 393.9 | 743.6 | 11.4 | 30.8 | 701.4 |
| 6 | 10.0 | 1,159.3 | 985.2 | 2,154.4 | 370.9 | 380.0 | 437.3 | 966.2 | 11.9 | 56.1 | 898.2 |
| 7 | 5.0 | 1,024.8 | 1,470.5 | 2,500.3 | 447.8 | 390.0 | 479.4 | 1,183.0 | 12.5 | 245.8 | 924.7 |
| 8 | 0.0 | 964.9 | 1,731.3 | 2,696.2 | 491.0 | 450.0 | 503.5 | 1,251.7 | 13.2 | 260.1 | 978.4 |
| 9 | 0.0 | 963.7 | 1,817.9 | 2,781.6 | 508.1 | 500.0 | 513.8 | 1,259.7 | 13.6 | 261.7 | 984.4 |
| 10 | 0.0 | 993.4 | 1,857.5 | 2,850.9 | 520.5 | 550.0 | 522.1 | 1,258.3 | 13.8 | 261.3 | 983.1 |

| P | D&A | Capex | ΔWC | Net borrowing | Owner cash | Debt | PPE | Invested capital | SBC memo |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.1 | 8.5 | 37.6 | 10.2 | −381.3 | 83.9 | 12.3 | 296.5 | 79.6 |
| 2 | 15.4 | 14.9 | 26.7 | 7.4 | 3.1 | 91.3 | 11.8 | 322.7 | 86.6 |
| 3 | 20.1 | 20.5 | 23.2 | 6.7 | 317.8 | 98.0 | 12.2 | 346.4 | 91.4 |
| 4 | 23.3 | 24.3 | 15.8 | 4.8 | 526.7 | 102.8 | 13.3 | 363.2 | 93.0 |
| 5 | 26.0 | 27.6 | 13.6 | 4.3 | 690.5 | 107.1 | 14.9 | 378.5 | 93.2 |
| 6 | 29.5 | 31.9 | 17.8 | 5.7 | 883.8 | 112.8 | 17.2 | 398.6 | 94.0 |
| 7 | 33.0 | 36.0 | 17.3 | 5.7 | 910.2 | 118.6 | 20.2 | 418.9 | 93.9 |
| 8 | 35.0 | 38.4 | 9.8 | 3.7 | 969.0 | 122.3 | 23.6 | 432.1 | 96.3 |
| 9 | 35.8 | 39.4 | 4.3 | 2.2 | 978.8 | 124.5 | 27.2 | 439.9 | 95.3 |
| 10 | 36.5 | 40.2 | 3.5 | 2.0 | 978.0 | 126.5 | 30.9 | 447.1 | 93.3 |

P1 owner-cash bridge: `−355.4 + 10.1 − 8.5 − 37.6 − 0 + 10.2 = −381.3`.

Partition tests:

| P | HAE direct OCF | HAE cumulative | H | Nex direct OCF | N | A | R | D |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 30.8 | 30.8 | 0 | −230.0 | 0 | 0 | 0 | 0 |
| 2 | 411.4 | 442.2 | 0 | −230.0 | 0 | 0 | 0 | 0 |
| 3 | 762.3 | 1,204.4 | 0 | −230.0 | 0 | 0 | 0 | 0 |
| 4 | 930.2 | 2,134.7 | 0 | −160.2 | 0 | 0 | 0 | 0 |
| 5 | 894.6 | 3,029.2 | 1 | 58.8 | 0 | 0 | 0 | 0 |
| 6 | 776.2 | 3,805.4 | 1 | 403.6 | 0 | 0 | 0 | 0 |
| 7 | 675.1 | 4,480.5 | 1 | 731.0 | 0 | 0 | 0 | 0 |
| 8 | 627.0 | 5,107.5 | 1 | 917.0 | 0 | 0 | 0 | 0 |
| 9 | 623.2 | 5,730.7 | 1 | 983.7 | 0 | 0 | 0 | 0 |
| 10 | 643.6 | 6,374.4 | 1 | 1,012.5 | 1 | 0 | 0 | 0 |

## O2 — HAE franchise

The HAE start path matches O1, but nex-z produces no revenue and unsuccessful ATTR spending is curtailed. Owner-cash margin fades from 32.77% in P7 to 25.73% in P10. Value is **$23.37/share**, or **$22.38** without net borrowing.

| P | Collab | HAE | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35.0 | 175.0 | 210.0 | 26.2 | 300.0 | 146.2 | −262.5 | 8.2 | 0.0 | −270.7 |
| 2 | 30.0 | 714.0 | 744.0 | 107.1 | 280.0 | 227.1 | 129.8 | 9.3 | 3.5 | 117.0 |
| 3 | 25.0 | 1,183.5 | 1,208.5 | 177.5 | 250.0 | 297.5 | 483.4 | 10.1 | 19.9 | 453.4 |
| 4 | 20.0 | 1,392.8 | 1,412.8 | 208.9 | 220.0 | 328.9 | 655.0 | 10.9 | 27.1 | 617.1 |
| 5 | 15.0 | 1,326.0 | 1,341.0 | 198.9 | 200.0 | 318.9 | 623.2 | 11.2 | 25.7 | 586.3 |
| 6 | 10.0 | 1,159.3 | 1,169.3 | 173.9 | 190.0 | 293.9 | 511.5 | 11.1 | 21.0 | 479.3 |
| 7 | 5.0 | 1,024.8 | 1,029.8 | 153.7 | 185.0 | 273.7 | 417.4 | 10.9 | 73.9 | 332.6 |
| 8 | 0.0 | 964.9 | 964.9 | 144.7 | 200.0 | 264.7 | 355.4 | 10.7 | 72.4 | 272.4 |
| 9 | 0.0 | 963.7 | 963.7 | 144.6 | 220.0 | 264.6 | 334.6 | 10.6 | 68.0 | 256.0 |
| 10 | 0.0 | 993.4 | 993.4 | 149.0 | 240.0 | 269.0 | 335.4 | 10.6 | 68.2 | 256.6 |

| P | D&A | Capex | ΔWC | Net borrowing | Owner cash | Debt | PPE | Invested capital | SBC memo |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.1 | 8.5 | 37.6 | 10.2 | −296.5 | 83.9 | 12.3 | 296.5 | 66.9 |
| 2 | 15.4 | 14.9 | 26.7 | 7.4 | 98.2 | 91.3 | 11.8 | 322.7 | 72.5 |
| 3 | 20.1 | 20.5 | 23.2 | 6.7 | 436.5 | 98.0 | 12.2 | 346.4 | 74.5 |
| 4 | 22.1 | 23.0 | 10.2 | 3.1 | 609.1 | 101.1 | 13.1 | 357.4 | 70.8 |
| 5 | 21.4 | 22.1 | −3.6 | −0.8 | 588.3 | 100.3 | 13.8 | 354.5 | 63.3 |
| 6 | 19.7 | 20.0 | −8.6 | −2.3 | 485.3 | 98.0 | 14.1 | 346.2 | 55.6 |
| 7 | 18.3 | 18.4 | −7.0 | −2.0 | 337.5 | 96.0 | 14.1 | 339.3 | 49.5 |
| 8 | 17.6 | 17.6 | −3.2 | −0.9 | 274.7 | 95.1 | 14.1 | 336.0 | 46.9 |
| 9 | 17.6 | 17.6 | −0.1 | 0.0 | 256.1 | 95.1 | 14.0 | 335.9 | 45.5 |
| 10 | 17.9 | 17.9 | 1.5 | 0.4 | 255.6 | 95.5 | 14.0 | 337.3 | 44.3 |

P1 owner-cash bridge: `−270.7 + 10.1 − 8.5 − 37.6 − 0 + 10.2 = −296.5`.

The HAE direct-OCF and cumulative tests equal O1’s HAE columns. H becomes 1 in P5; N, A, R and D remain zero through P10. Final assignment is therefore O2.

## O3 — ATTR rescue

Lonvo-z produces no revenue. Nex-z launches in P4 and becomes owner-cash positive in P6. Owner-cash margin is 21.54%, 27.87%, 25.59% and 22.32% in P7–P10. Value is **$7.29/share**, or **$6.00** without net borrowing.

| P | Collab | Nex | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35.0 | 0.0 | 35.0 | 0.0 | 330.0 | 180.0 | −475.0 | 8.2 | 0.0 | −483.2 |
| 2 | 30.0 | 0.0 | 30.0 | 0.0 | 350.0 | 180.0 | −500.0 | 9.0 | 0.0 | −509.0 |
| 3 | 25.0 | 0.0 | 25.0 | 0.0 | 370.0 | 180.0 | −525.0 | 9.0 | 0.0 | −534.0 |
| 4 | 20.0 | 112.5 | 132.5 | 22.5 | 390.0 | 196.9 | −476.9 | 8.9 | 0.0 | −485.8 |
| 5 | 15.0 | 456.8 | 471.8 | 91.4 | 410.0 | 248.5 | −278.1 | 9.0 | 0.0 | −287.1 |
| 6 | 10.0 | 985.2 | 995.2 | 197.0 | 420.0 | 327.8 | 50.3 | 9.5 | 0.2 | 40.7 |
| 7 | 5.0 | 1,470.5 | 1,475.5 | 294.1 | 420.0 | 400.6 | 360.8 | 10.3 | 14.7 | 335.8 |
| 8 | 0.0 | 1,731.3 | 1,731.3 | 346.3 | 420.0 | 439.7 | 525.4 | 11.1 | 21.6 | 492.7 |
| 9 | 0.0 | 1,817.9 | 1,817.9 | 363.6 | 500.0 | 452.7 | 501.6 | 11.6 | 20.6 | 469.5 |
| 10 | 0.0 | 1,857.5 | 1,857.5 | 371.5 | 580.0 | 458.6 | 447.4 | 11.7 | 18.3 | 417.3 |

| P | D&A | Capex | ΔWC | Net borrowing | Owner cash | Debt | PPE | Invested capital | SBC memo |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.4 | 6.4 | 28.8 | 7.6 | −502.5 | 81.3 | 12.0 | 287.4 | 76.5 |
| 2 | 8.3 | 6.4 | −0.2 | −0.6 | −507.5 | 80.7 | 10.0 | 285.2 | 75.8 |
| 3 | 8.2 | 6.3 | −0.2 | −0.6 | −532.4 | 80.1 | 8.1 | 283.0 | 74.8 |
| 4 | 9.3 | 7.6 | 5.4 | 1.0 | −488.4 | 81.1 | 6.4 | 286.7 | 75.7 |
| 5 | 12.7 | 11.7 | 17.0 | 4.5 | −298.5 | 85.6 | 5.3 | 302.6 | 80.3 |
| 6 | 18.0 | 17.9 | 26.2 | 7.4 | 21.9 | 93.0 | 5.3 | 328.7 | 86.0 |
| 7 | 22.8 | 23.7 | 24.0 | 7.1 | 317.9 | 100.1 | 6.2 | 353.7 | 88.6 |
| 8 | 25.3 | 26.8 | 12.8 | 4.0 | 482.4 | 104.1 | 7.7 | 368.0 | 86.8 |
| 9 | 26.2 | 27.8 | 4.3 | 1.7 | 465.2 | 105.8 | 9.3 | 373.9 | 89.6 |
| 10 | 26.6 | 28.3 | 2.0 | 1.0 | 414.7 | 106.9 | 11.1 | 377.6 | 90.4 |

P1 owner-cash bridge: `−483.2 + 8.4 − 6.4 − 28.8 − 0 + 7.6 = −502.5`.

Partition tests:

| P | Nex marketed | Nex direct OCF | N | H | A | R | D |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | −230.0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 0 | −230.0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 0 | −230.0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 1 | −160.2 | 0 | 0 | 0 | 0 | 0 |
| 5 | 1 | 58.8 | 0 | 0 | 0 | 0 | 0 |
| 6 | 1 | 403.6 | 0 | 0 | 0 | 0 | 0 |
| 7 | 1 | 731.0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 1 | 917.0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 1 | 983.7 | 0 | 0 | 0 | 0 | 0 |
| 10 | 1 | 1,012.5 | 1 | 0 | 0 | 0 | 0 |

## O4 — Niche HAE

Only 665 cumulative HAE patients are treated. Direct HAE economics remain negative under the partition allocation, while corporate downsizing moves total owner-cash margin from −9.43% in P7 to 3.92% in P10. Unfloored value is **−$0.38/share**; the common-equity floor produces **$0.00**, both with and without net borrowing.

| P | Collab | HAE | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | NI | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35.0 | 28.0 | 63.0 | 5.6 | 200.0 | 49.2 | −191.8 | 8.2 | 0.0 | −200.0 | −220.3 |
| 2 | 30.0 | 63.6 | 93.6 | 12.7 | 150.0 | 54.5 | −123.6 | 9.1 | 0.0 | −132.7 | −132.5 |
| 3 | 25.0 | 92.8 | 117.8 | 18.6 | 110.0 | 58.9 | −69.7 | 9.1 | 0.0 | −78.7 | −78.3 |
| 4 | 20.0 | 108.2 | 128.2 | 21.6 | 80.0 | 61.2 | −34.7 | 9.0 | 0.0 | −43.7 | −42.9 |
| 5 | 15.0 | 109.3 | 124.3 | 21.9 | 60.0 | 61.4 | −19.0 | 9.0 | 0.0 | −28.0 | −26.6 |
| 6 | 10.0 | 110.4 | 120.4 | 22.1 | 50.0 | 61.6 | −13.3 | 8.9 | 0.0 | −22.2 | −20.8 |
| 7 | 5.0 | 112.9 | 117.9 | 22.6 | 37.0 | 61.9 | −3.6 | 8.9 | 0.0 | −12.5 | −11.1 |
| 8 | 0.0 | 115.6 | 115.6 | 23.1 | 30.0 | 62.3 | 0.1 | 8.8 | 0.0 | −8.7 | −7.6 |
| 9 | 0.0 | 118.2 | 118.2 | 23.6 | 25.0 | 62.7 | 6.9 | 8.8 | 0.0 | −1.9 | −2.0 |
| 10 | 0.0 | 121.0 | 121.0 | 24.2 | 20.0 | 63.1 | 13.6 | 8.8 | 0.0 | 4.8 | 4.7 |

P1 owner-cash bridge: `−200.0 + 8.6 − 6.8 − 30.2 − 0 + 8.0 = −220.3`.

PPE falls to zero by P8; ending debt and invested capital are $79.2m and $279.7m. The A flag is 1 in every period after launch, while H, N, R and D remain zero. HAE direct OCF declines from $(144.9)m in P1 to $(88.8)m in P10; cumulative direct OCF reaches $(1,027.9)m. The path therefore cannot satisfy H.

## O5 — Platform renewal

A new partnered or royalty platform reaches the R condition in P7, but its early funding requirement is larger than the later positive cash flow. Unfloored value is **−$4.88/share**; the reported value is **$0.00**, including with net borrowing removed.

| P | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | NI | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35.0 | 1.8 | 280.0 | 83.5 | −330.2 | 8.2 | 0.0 | −338.4 | −357.0 |
| 2 | 40.0 | 2.0 | 260.0 | 84.0 | −306.0 | 9.0 | 0.0 | −315.0 | −313.7 |
| 3 | 55.0 | 2.8 | 250.0 | 85.5 | −283.2 | 8.9 | 0.0 | −292.2 | −291.0 |
| 4 | 80.0 | 4.0 | 240.0 | 88.0 | −252.0 | 8.9 | 0.0 | −260.9 | −259.9 |
| 5 | 120.0 | 6.0 | 230.0 | 92.0 | −208.0 | 8.8 | 0.0 | −216.8 | −216.2 |
| 6 | 170.0 | 8.5 | 220.0 | 97.0 | −155.5 | 8.8 | 0.0 | −164.3 | −163.8 |
| 7 | 230.0 | 11.5 | 210.0 | 103.0 | −94.5 | 8.8 | 0.0 | −103.3 | −103.1 |
| 8 | 300.0 | 15.0 | 205.0 | 110.0 | −30.0 | 8.8 | 0.0 | −38.8 | −38.8 |
| 9 | 380.0 | 19.0 | 200.0 | 118.0 | 43.0 | 8.8 | 0.0 | 34.2 | 33.1 |
| 10 | 390.0 | 19.5 | 195.0 | 119.0 | 56.5 | 8.8 | 1.9 | 45.8 | 45.6 |

P1 owner-cash bridge: `−338.4 + 8.4 − 6.4 − 27.8 − 0 + 7.3 = −357.0`.

R is 0 in P1–P6 and 1 in P7–P10. H, N, A and D remain zero. Ending debt is $79.7m, PPE zero and invested capital $281.5m.

## O6 — Asset runoff

Collaboration revenue ends after P4, R&D and SG&A end after P6, and no terminal operating value is assigned. Remaining P10 debt plus the 7% exit fee has a $34.15m present value. Unfloored common value is **−$3.05/share** and reported value is **$0.00**.

| P | Revenue | R&D | SG&A | EBIT | Interest | NI | D&A | Capex | ΔWC | Net borrowing | Owner cash | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 30.0 | 220.0 | 110.0 | −300.0 | 8.2 | −308.2 | 7.5 | 2.0 | 27.1 | 6.1 | −323.7 | 79.8 |
| 2 | 20.0 | 160.0 | 90.0 | −230.0 | 8.9 | −238.9 | 7.0 | 2.0 | 0.0 | −1.4 | −235.3 | 78.4 |
| 3 | 10.0 | 100.0 | 70.0 | −160.0 | 8.7 | −168.7 | 4.4 | 1.0 | 0.0 | −1.0 | −166.3 | 77.5 |
| 4 | 5.0 | 60.0 | 50.0 | −105.0 | 8.6 | −113.6 | 1.0 | 1.0 | 0.0 | 0.0 | −113.6 | 77.5 |
| 5 | 0.0 | 30.0 | 35.0 | −65.0 | 8.6 | −73.6 | 0.0 | 0.0 | 0.0 | 0.0 | −73.6 | 77.5 |
| 6 | 0.0 | 10.0 | 20.0 | −30.0 | 8.6 | −38.6 | 0.0 | 0.0 | 0.0 | 0.0 | −38.6 | 77.5 |
| 7–10 each | 0.0 | 0.0 | 0.0 | 0.0 | 8.6 | −8.6 | 0.0 | 0.0 | 0.0 | 0.0 | −8.6 | 77.5 |

P1 owner-cash bridge: `−308.2 + 7.5 − 2.0 − 27.1 − 0 + 6.1 = −323.7`.

D, H, N, A and R are zero in every period. The residual partition rule assigns the path to O6.

## O7 — Capital break

P1–P2 reflect continued funding while lead assets fail. D occurs in P3; subsequent common cash flows and common recovery are zero. The first-priority secured lien and lack of a supported surplus recovery make zero common recovery a judgment. Excess assets are not separately added because they are consumed before the restructuring event.

| P | Revenue | R&D | SG&A | EBIT | Interest | NI | D&A | Capex | ΔWC | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 30.0 | 260.0 | 120.0 | −350.0 | 8.2 | −358.2 | 7.5 | 2.0 | 27.1 | 6.1 | −373.7 |
| 2 | 20.0 | 180.0 | 90.0 | −250.0 | 8.9 | −258.9 | 7.0 | 2.0 | 0.0 | −1.4 | −255.3 |
| 3–10 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |

P1 owner-cash bridge: `−358.2 + 7.5 − 2.0 − 27.1 − 0 + 6.1 = −373.7`.

Unfloored value is **−$3.79/share** and reported common value is **$0.00**, with or without net borrowing. D is zero in P1–P2 and one from P3 onward; all other tests remain zero.

# Terminal value and sensitivities

The terminal year is the twelve months ending November 9, 2037. Terminal value at P10 is `terminal owner cash/(r−g)`. O6 and O7 have no terminal value.

| ID | Terminal revenue | EBIT margin | NOPAT | D&A | Capex | ΔWC | Other reinvestment | Total reinvestment | Net borrowing | NI | Owner cash | Economic IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2,922.18 | 44.14% | 1,018.90 | 37.42 | 41.22 | 3.56 | 267.43 | 274.78 | 77.77 | 1,007.80 | 810.79 | 10,991.36 |
| O2 | 1,018.26 | 33.76% | 271.59 | 18.38 | 18.37 | 1.24 | 72.01 | 73.24 | 20.73 | 263.21 | 210.70 | 2,929.73 |
| O3 | 1,903.92 | 24.08% | 362.25 | 27.24 | 29.00 | 2.32 | 93.62 | 97.70 | 27.65 | 352.88 | 282.84 | 3,907.82 |
| O4 | 123.99 | 11.26% | 11.03 | 7.64 | 7.64 | 0.15 | 2.82 | 2.98 | 0.84 | 4.09 | 1.96 | 119.02 |
| O5 | 399.75 | 14.49% | 45.75 | 10.95 | 10.95 | 0.20 | 12.14 | 12.34 | 3.49 | 38.77 | 29.92 | 493.54 |

For every terminal outcome:

- Reinvestment rate = **26.9687%**.
- Cash-flow implied RONIC = `2.5% / 26.9687% = 9.27%`.
- Economic-balance-sheet return = `NOPAT / economic invested capital = 9.27%`.
- Thus no structural-moat excess return survives beyond P10.

Valuation reconciliation:

| ID | PV owner cash | PV terminal | Excess assets | Debt settlement PV | Unfloored equity | Unfloored/share | Reported/share | No-borrow/share | P7-ratios sensitivity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3,039.05 | 4,935.25 | 372.68 | 0.00 | 8,346.98 | 56.92 | **56.92** | 53.44 | 59.37 |
| O2 | 1,772.74 | 1,282.52 | 372.68 | 0.00 | 3,427.94 | 23.37 | **23.37** | 22.38 | 25.20 |
| O3 | −1,025.60 | 1,721.63 | 372.68 | 0.00 | 1,068.71 | 7.29 | **7.29** | 6.00 | 7.47 |
| O4 | −440.67 | 11.91 | 372.68 | 0.00 | −56.07 | −0.38 | **0.00** | 0.00 | 0.00 |
| O5 | −1,270.64 | 182.11 | 372.68 | 0.00 | −715.85 | −4.88 | **0.00** | 0.00 | 0.00 |
| O6 | −786.56 | 0.00 | 372.68 | 34.15 | −448.03 | −3.05 | **0.00** | 0.00 | 0.00 |
| O7 | −555.76 | 0.00 | 0.00 | 0.00 | −555.76 | −3.79 | **0.00** | 0.00 | 0.00 |

The P7-ratios sensitivity holds P7 operating-margin, D&A, capex and working-capital ratios into the terminal year while retaining the no-excess-return reinvestment constraint.

Rate sensitivity, using `r ± 100 bp` everywhere:

| ID | 8.27% | 9.27% | 10.27% |
|---|---:|---:|---:|
| O1 | $68.01 | $56.92 | $48.68 |
| O2 | $26.56 | $23.37 | $20.94 |
| O3 | $10.78 | $7.29 | $4.78 |
| O4 | $0.00 | $0.00 | $0.00 |
| O5 | $0.00 | $0.00 | $0.00 |
| O6 | $0.00 | $0.00 | $0.00 |
| O7 | $0.00 | $0.00 | $0.00 |

## Partition confirmation

Tests are applied in the weigh-stage order:

1. D first.
2. H and N together → O1.
3. H without N → O2.
4. N without H → O3.
5. A with neither H nor N → O4.
6. R after H, N and A fail → O5.
7. Residual → O6.

H requires HAE launch by P2, marketing through P5, positive direct owner cash in P4 and P5, and nonnegative cumulative direct owner cash by P5. N requires launch by P8, marketing through P10 and positive direct owner cash in P9 and P10. A means a lonvo-z launch without H. R means another program reaches the stipulated registrational or binding-transaction condition by P10. D is restructuring, default or liquidation.

The modeled paths satisfy exactly one final assignment:

| ID | D | H | N | A | R | Assignment |
|---|---:|---:|---:|---:|---:|---|
| O1 | 0 | 1 | 1 | 0 | 0 | Dual franchise |
| O2 | 0 | 1 | 0 | 0 | 0 | HAE franchise |
| O3 | 0 | 0 | 1 | 0 | 0 | ATTR rescue |
| O4 | 0 | 0 | 0 | 1 | 0 | Niche HAE |
| O5 | 0 | 0 | 0 | 0 | 1 | Platform renewal |
| O6 | 0 | 0 | 0 | 0 | 0 | Residual asset runoff |
| O7 | 1 | — | — | — | — | Capital break |

No modeled path passes another outcome’s higher-priority final tests, and the residual covers all remaining futures.

## Limitations

- Product prices are judgments because Intellia had not published them. The HAE price is anchored to the company’s treated-patient and chronic-cost evidence, not a market quote or analyst estimate.
- No product sales, backlog or binding payer contracts existed at the valuation date. P1 launch revenue is therefore unusually uncertain.
- Nex-z’s 75% economic-revenue proxy may differ from future GAAP presentation.
- Valuation-date cash is estimated because the latest balance sheet predates the valuation date by 40 days.
- Terminal economic invested capital is a competitive replacement-capital normalization. It is deliberately larger than accounting invested capital because internally developed and replacement franchise assets are not carried at economic value.
- The policy-required constant share count means owner funding does not create dilution. Negative owner cash is instead valued as a contribution at `r`; this is especially important in O3–O7.
- O4 and O5 have small positive terminal values but remain below zero after early owner funding. Their $0 reported values are common-equity floors, not statements that the underlying assets have no optionality.
- No new evidence contradicted the weigh-stage outcome definitions or probabilities.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 16% → 16% | Not set → $56.92 |
| M2 | O2 | 40% → 40% | Not set → $23.37 |
| M3 | O3 | 8% → 8% | Not set → $7.29 |
| M4 | O4 | 18% → 18% | Not set → $0.00 |
| M5 | O5 | 5% → 5% | Not set → $0.00 |
| M6 | O6 | 7% → 7% | Not set → $0.00 |
| M7 | O7 | 6% → 6% | Not set → $0.00 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual franchise | 16% | **$56.92** |
| O2 | HAE franchise | 40% | **$23.37** |
| O3 | ATTR rescue | 8% | **$7.29** |
| O4 | Niche HAE | 18% | **$0.00** |
| O5 | Platform renewal | 5% | **$0.00** |
| O6 | Asset runoff | 7% | **$0.00** |
| O7 | Capital break | 6% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$19.04** |