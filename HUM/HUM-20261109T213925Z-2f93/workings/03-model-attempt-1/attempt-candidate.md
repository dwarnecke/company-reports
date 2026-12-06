Constants — `r = 0.0486 + 0.0420 = 0.0906` without intermediate rounding: 4.86% U.S. Treasury nominal 10-year par yield observed November 6, 2026 ([Treasury, 11/06/26 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus 4.20% Damodaran trailing-12-month adjusted-payout implied U.S. ERP dated October 1, 2026 ([Damodaran ERP page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 9, 2026; diluted shares 121.83725 million; excess assets $28 million; `L = $12,504m debt / $31,301m operating invested capital = 0.3994760550781125203667614453`; schedules are USD millions except per-share values, member/patient counts are millions, and clinic counts are units.

The probability-weighted scenario value is **$290.31 per HUM share**. O1, O2 and O3 values are $512.08, $378.35 and $72.84; O4 and O5 bind at the $0 common-equity floor.

## Prominent correction to the weigh stage

The weigh stage described O4’s shrinking membership as producing a working-capital release. That was directionally wrong. Humana has negative operating working capital because claims and other operating liabilities exceed corresponding current operating assets. Shrinkage therefore requires those liabilities to be paid down and is a **cash use**: O4 working-capital investment is $1.278 billion in P1, $1.496 billion in P2 and $1.597 billion in P3. Regulatory-capital releases partly offset this, but do not reverse the effect. The O4 probability remains 8%; its newly calculated common value is floored at zero.

## Evidence and calculation convention

Facts are identified as sourced facts; arithmetic from those facts is derived; forward inputs are judgments unless management or a regulator supplied them.

Primary sources, all retrieved November 9, 2026 by 16:21 CST:

- **S1 — U.S. Treasury**, “Daily Treasury Par Yield Curve Rates,” November 6, 2026 row, 10-year column: 4.86%. [Source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- **S2 — Aswath Damodaran**, “Equity Risk Premiums,” October 1, 2026 update: trailing-12-month adjusted-payout implied ERP 4.20%. [Source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- **S3 — Humana**, Q3 2026 Form 10-Q, cover; pp. 3–8; Notes 8, 9, 11–14; MD&A liquidity and segment sections. [SEC filing](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm)
- **S4 — Humana**, “Third Quarter 2026 Detailed Earnings Release,” pp. 1–5, 13 and tables S-3 through S-14. [Filed exhibit](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm)
- **S5 — Humana**, Q3 2026 earnings-call transcript, pp. 3–5 and 14–15. [Company transcript](https://humana.gcs-web.com/static-files/ee1da3f7-c7e5-476b-9d8b-ba70be06e5e9)
- **S6 — Humana**, 2025 Form 10-K, consolidated statements; Items 1 and 7; Notes 8, 9, 13 and 18. [SEC filing](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm)
- **S7 — CMS**, “2027 Medicare Advantage and Part D Rate Announcement,” net-impact table: 2.48% expected average increase, including a 5.33% effective growth rate, a 1.12% risk-model/normalization reduction and a 1.53% diagnosis-source reduction. [CMS fact sheet](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-rate-announcement)
- **S8 — Humana**, 2025 Investor Day, integrated-care and transformation sections, pp. 20–30. [Presentation](https://humana.gcs-web.com/static-files/87c8a256-79a1-46b4-8bdc-be61c84f0bc4)

The reproducible decimal model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261109T213925Z-2f93/workings/03-model-dcf.ps1). It reports an exact probability sum of 1, zero owner-cash bridge error, and a maximum operating-balance-sheet identity residue below $10^-18 million.

## Common mechanics

P1 covers November 10, 2026 through November 9, 2027. It comprises 52/92 of the remaining fourth quarter of 2026 plus 313/365 of calendar 2027. Cash flows from October 1 through November 9, 2026 are excluded as past receipts. Because no November 9 balance sheet exists, September 30 balances are used as valuation-date proxies and the unreported intervening net investment is assumed to be zero—a judgment and limitation.

Insurance revenue growth is:

`70% × [(1 + individual-MA membership growth) × (1 + price/mix growth) − 1] + 30% × other-Insurance growth`.

The 70% weight is a judgment rounded from individual MA’s share of Insurance revenue. CenterWell growth is 30% patient growth plus 70% other CenterWell growth. Consolidated revenue deducts modeled intersegment eliminations.

The common discount schedule is:

| Period | End date | Discount factor | Present-value factor |
|---:|---|---:|---:|
| 1 | 2027-11-09 | 1.090600 | 0.916926 |
| 2 | 2028-11-09 | 1.189408 | 0.840754 |
| 3 | 2029-11-09 | 1.297169 | 0.770910 |
| 4 | 2030-11-09 | 1.414692 | 0.706868 |
| 5 | 2031-11-09 | 1.542863 | 0.648146 |
| 6 | 2032-11-09 | 1.682647 | 0.594302 |
| 7 | 2033-11-09 | 1.835095 | 0.544931 |
| 8 | 2034-11-09 | 2.001354 | 0.499662 |
| 9 | 2035-11-09 | 2.182677 | 0.458153 |
| 10 | 2036-11-09 | 2.380427 | 0.420093 |

## Period-1 comparison

The annualized Q3 run rate excludes the disclosed put/call mark, restructuring, impairment and other one-offs: adjusted revenue $41.158 billion × 4 = $164.632 billion; adjusted pretax loss $104 million, or a negative 0.25% margin; Q3 cash-flow D&A $187 million × 4 = $748 million; capex $137 million × 4 = $548 million. The 19.7% tax rate is the reported Q3 GAAP rate. Sourced facts: S3–S4; annualizations are derived.

| Outcome | Line | P1 forecast | FY26 guidance or benchmark | Latest-quarter annualized run rate | Outside-topic management target |
|---|---|---:|---|---:|---|
| O1 | Revenue | 168,545.2 | ≥160,000 | 164,632 | 2027 membership expected up; no revenue target |
| O1 | Pretax margin | 1.48% | Insurance OI approximately breakeven; no consolidated margin guide | (0.25)% | Progress toward ≥3% Insurance margin in 2028 |
| O1 | Capex | 807.9 | ≈650 | 548 | None |
| O1 | D&A | 842.4 | No guidance; model FY26 estimate 760 | 748 | None |
| O1 | Tax rate | 25.5% | ≈25.5% | 19.7% | None |
| O2 | Revenue | 166,024.0 | ≥160,000 | 164,632 | 2027 membership expected up; no revenue target |
| O2 | Pretax margin | 1.02% | Insurance OI approximately breakeven | (0.25)% | Progress toward ≥3% Insurance margin in 2028 |
| O2 | Capex | 753.3 | ≈650 | 548 | None |
| O2 | D&A | 829.8 | No guidance; model FY26 estimate 760 | 748 | None |
| O2 | Tax rate | 25.5% | ≈25.5% | 19.7% | None |
| O3 | Revenue | 163,076.5 | ≥160,000 | 164,632 | Same management direction, but outcome assumes claims offset pricing |
| O3 | Pretax margin | 0.10% | Insurance OI approximately breakeven | (0.25)% | Progress target not achieved |
| O3 | Capex | 712.6 | ≈650 | 548 | None |
| O3 | D&A | 815.0 | No guidance; model FY26 estimate 760 | 748 | None |
| O3 | Tax rate | 25.5% | ≈25.5% | 19.7% | None |
| O4 | Revenue | 152,594.9 | ≥160,000 | 164,632 | Conflicts with management’s current membership direction |
| O4 | Pretax margin | (1.49)% | Insurance OI approximately breakeven | (0.25)% | Recovery target fails |
| O4 | Capex | 539.7 | ≈650 | 548 | None |
| O4 | D&A | 762.6 | No guidance; model FY26 estimate 760 | 748 | None |
| O4 | Tax rate | 0.0% | ≈25.5% | 19.7% | No loss tax benefit recognized |
| O5 | Revenue | 148,486.4 | ≥160,000 | 164,632 | Conflicts with management’s current direction |
| O5 | Pretax margin | (3.31)% | Insurance OI approximately breakeven | (0.25)% | Capital-failure path |
| O5 | Capex | 464.0 | ≈650 | 548 | None |
| O5 | D&A | 742.1 | No guidance; model FY26 estimate 760 | 748 | None |
| O5 | Tax rate | 0.0% | ≈25.5% | 19.7% | No loss tax benefit recognized |

P1 is mostly 2027, so comparison with FY26 guidance is not like-for-like. O1 and O2 revenue exceed the FY26 guide by 5.3% and 3.8% because they include 2027 price/mix growth and stable-to-rising membership. O1–O3 margins differ sharply from the adverse Q3 run rate because the model includes the remaining seasonal Q4 loss and then 313 days of 2027 repricing and cost action. O4 and O5 reject that recovery.

O1 and O2 capex exceed guidance and the run rate as fixed-asset spending returns from an unusually low 2025–26 level; even O1’s P1 capex is only 0.48% of revenue, versus 0.49%–1.62% in 2021–25. O1 and O2 D&A are 12.6% and 10.9% above the Q3 run rate but remain approximately 0.50% of revenue, below the 2021–25 historical range of 0.64%–0.91%. O4–O5 cut capex as their operating systems contract. Historical ratios are derived from S6; current guidance and run rates are from S3–S4.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and status | Principal uncertainty |
|---|---|---|---|---|
| Hurdle | `r = 9.06%` | All | S1–S2, sourced and derived | Future Treasury and ERP changes |
| Shares | 121.83725m, constant | All | 120.10325m cover shares + 0.005m options + 1.729m restricted shares; S3, derived | Future issuance ignored as instructed |
| Excess assets | $28m; no forecast income assigned | All | $528m parent cash less $500m operating minimum; S4, judgment | Exact parent liquidity requirement |
| Invested capital | $18,825m common equity + $12,504m debt − $28m excess = $31,301m | All | S3, derived | Accounting equity is an imperfect regulatory-capital proxy |
| Financing share | `L=39.9476055%`; net borrowing equals L times net investment | All until O5 event | Derived; filed covenant capitalization was 40.9% and maximum covenant 60%, with $5.0bn facility capacity; S3 | Future lender appetite |
| Interest | 6.5% O1–O3; 7.5% O4; 10%/12% O5 P1/P2 | As shown | 9M interest $607m and debt $12.504bn support approximately 6.5%; coupons range 1.35%–8.15%; S3. O4–O5 premiums are judgments | Refinancing spreads and ratings |
| Insurance drivers | Formula stated above; full vectors given with outcomes | All | 2026 individual-MA revenue and membership in S4; future rates are judgments informed by S5 and S7 | Retention, mix, risk scores and medical trend |
| CenterWell drivers | 30% patient growth + 70% other growth | All | Patient, center and business-line data in S4; weighting and forecasts are judgments | Acquired versus organic growth and intersegment pricing |
| Segment eliminations | O1 78%→65%; O2 79%→72%; O3 80%→76%; O4 82%→80%; O5 82% until failure | As shown | 2025 external/intersegment revenue in S6; future mix judgment | External-client growth |
| Tax | 25.5% on O1–O3 pretax; 25.5% on positive O4; no loss benefit O4–O5 | As shown | FY26 guidance, S4; stress treatment judgment | Deductibility and NOL realization |
| SBC | 0.18% of revenue, already expensed; never added back | All | Historical 0.165%–0.233%, S3 and S6; normalized judgment | Award valuation |
| Equity-method losses | 0.03% of revenue | All operating periods | 9M26 loss $52m, S3; normalized judgment | JV performance |
| NCI | Zero in forecast | All | Recent difference between consolidated and attributable income was immaterial; S3; judgment | Future JV consolidation |
| D&A and capex | Outcome-specific schedules; terminal ratios O1 0.50%/0.60%, O2 0.50%/0.55%, O3 0.45%/0.45%, O4 0.35%/0.35% | As shown | Historical D&A 0.64%–0.91%, capex 0.42%–1.62%; S6 | Technology and clinic requirements |
| NWC | Opening negative $8,603m; terminal revenue ratios O1/O2 −5.0%, O3 −4.5%, O4 −2.0% | As shown | September 2026 current operating balances, S3; future ratios judgments | Claims timing and Part D settlements |
| Regulatory reinvestment | 9.8% of incremental Insurance revenue, including releases when revenue contracts | All operating paths | Management said subsidiary capital had fallen from about 12% to just under 10% of premiums; S5 pp. 14–15 | Required capital is entity- and product-specific |
| CenterWell reinvestment | O1 1.0%→4.7% of segment revenue; O2 0.5%→3.5%; O3 0.25%→0.6%; O4/O5 zero | As shown | Judgment needed to prevent unsupported terminal excess returns; clinic/JV growth evidence in S3–S6 | Full organic maintenance and growth capital are undisclosed |
| Terminal fade | P10 revenue growth within one point of g; incremental returns capped below r | O1–O4 | Judgment; no structural company-wide moat supports perpetual excess returns | Long-run MA economics |
| O5 recovery | Zero common recovery at P2; $28m excess assets is consumed against negative pre-event cash | O5 | Labeled judgment | Actual restructuring timing and creditor recoveries |

No acquisitions or dividends are separate forecast lines. Statutory-capital growth and CenterWell organic platform requirements are included once as other reinvestment. Owners fund any residual shortfall at `r` without additional shares.

# O1 — Integrated engine

Driver vectors P1–P10: individual-MA growth `3, 3, 3, 2.5, 2.5, 2, 2, 1.8, 1.5, 1.5%`; price/mix `5, 4.5, 4, 3.8, 3.5, 3.3, 3.2, 3, 3, 2.8%`; patient growth `12, 10, 8, 7, 6, 5, 4, 4, 3.5, 3%`. The outcome assumes future primary evidence validates the integrated-care mechanism; current evidence has not yet done so.

### Income schedule

| P/end | Insurance revenue | CenterWell revenue | Revenue | Ins. margin | CW margin | Operating income | Interest | Pretax | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 163,581.1 | 26,360.3 | 168,545.2 | 1.06% | 6.37% | 3,297.4 | 806.1 | 2,491.3 | 635.3 | 1,805.5 |
| 2 / 2028-11-09 | 173,795.9 | 28,627.3 | 180,666.5 | 3.60% | 6.50% | 7,756.1 | 855.1 | 6,901.0 | 1,759.7 | 5,087.0 |
| 3 / 2029-11-09 | 184,022.1 | 30,717.0 | 192,008.5 | 3.20% | 7.00% | 7,654.9 | 874.5 | 6,780.4 | 1,729.0 | 4,993.8 |
| 4 / 2030-11-09 | 193,805.6 | 32,652.2 | 202,948.2 | 3.10% | 7.30% | 7,985.7 | 897.2 | 7,088.5 | 1,807.6 | 5,220.0 |
| 5 / 2031-11-09 | 203,517.7 | 34,382.8 | 213,832.5 | 3.00% | 7.50% | 8,256.6 | 925.4 | 7,331.2 | 1,869.4 | 5,397.6 |
| 6 / 2032-11-09 | 212,688.6 | 35,981.6 | 224,022.8 | 3.00% | 7.50% | 8,631.2 | 957.3 | 7,673.9 | 1,956.9 | 5,649.9 |
| 7 / 2033-11-09 | 221,993.3 | 37,420.9 | 234,155.1 | 3.00% | 7.50% | 8,998.1 | 991.6 | 8,006.4 | 2,041.6 | 5,894.5 |
| 8 / 2034-11-09 | 231,001.4 | 38,786.7 | 243,994.9 | 3.00% | 7.50% | 9,351.1 | 1,033.4 | 8,317.7 | 2,121.0 | 6,123.5 |
| 9 / 2035-11-09 | 239,875.3 | 40,062.8 | 253,697.0 | 3.00% | 7.50% | 9,693.6 | 1,085.0 | 8,608.6 | 2,195.2 | 6,337.3 |
| 10 / 2036-11-09 | 248,605.3 | 41,264.7 | 263,048.0 | 3.00% | 7.50% | 10,026.9 | 1,148.4 | 8,878.5 | 2,264.0 | 6,535.6 |

### Owner-cash bridge, discounting and balance sheet

| P | NI | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | PV | NWC | Invested capital | Debt | Common op. capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,805.5 | 842.4 | 807.9 | (161.3) | 1,827.3 | 651.8 | 825.7 | 757.1 | (8,764.3) | 32,932.5 | 13,155.8 | 19,776.8 |
| 2 | 5,087.0 | 903.3 | 993.7 | (630.3) | 1,287.3 | 298.5 | 4,638.2 | 3,899.6 | (9,394.7) | 33,679.9 | 13,454.3 | 20,225.6 |
| 3 | 4,993.8 | 960.0 | 1,113.6 | (589.8) | 1,309.3 | 348.8 | 4,469.4 | 3,445.5 | (9,984.4) | 34,553.0 | 13,803.1 | 20,749.9 |
| 4 | 5,220.0 | 1,014.7 | 1,217.7 | (467.4) | 1,350.6 | 433.9 | 4,567.8 | 3,228.8 | (10,451.8) | 35,639.2 | 14,237.0 | 21,402.2 |
| 5 | 5,397.6 | 1,069.2 | 1,283.0 | (453.6) | 1,467.5 | 490.5 | 4,660.3 | 3,020.5 | (10,905.5) | 36,866.9 | 14,727.5 | 22,139.5 |
| 6 | 5,649.9 | 1,120.1 | 1,344.1 | (519.7) | 1,618.4 | 528.4 | 4,855.6 | 2,885.7 | (11,425.2) | 38,189.6 | 15,255.8 | 22,933.8 |
| 7 | 5,894.5 | 1,170.8 | 1,404.9 | (399.7) | 1,772.5 | 642.0 | 4,929.5 | 2,686.2 | (11,824.8) | 39,796.6 | 15,897.8 | 23,898.8 |
| 8 | 6,123.5 | 1,220.0 | 1,464.0 | (496.9) | 2,240.3 | 793.9 | 4,930.0 | 2,463.3 | (12,321.7) | 41,784.1 | 16,691.7 | 25,092.3 |
| 9 | 6,337.3 | 1,268.5 | 1,522.2 | (363.1) | 2,552.3 | 975.9 | 4,870.3 | 2,231.3 | (12,684.8) | 44,226.9 | 17,667.6 | 26,559.3 |
| 10 | 6,535.6 | 1,315.2 | 1,578.3 | (467.5) | 2,795.0 | 1,034.8 | 4,979.9 | 2,092.0 | (13,152.4) | 46,817.4 | 18,702.4 | 28,115.0 |

### Partition tests

Thresholds: MA below 5.1655m for two consecutive dates; patients below 0.57411m or clinics below 359.1; O1 external revenue must exceed the displayed 6%-growth threshold, Insurance margin ≥2.5%, CenterWell margin ≥7%, and owner-cash margin ≥2.1% three times from P5. `M` is the O1 external/margin/evidence milestone; `H` counts high owner-cash observations.

| P | MA | Patients | Clinics | External / threshold | Ins./CW margins | OCF margin | O5 | O4 | M | H | Assigned-path pass |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---|
| 1 | 6.651 | 0.714 | 430.9 | 6,500 / 5,411 | 1.06% / 6.37% | 0.49% | 0 | 0 | — | 0 | 0 |
| 2 | 6.850 | 0.786 | 461.1 | 7,150 / 5,736 | 3.60% / 6.50% | 2.57% | 0 | 0 | — | 0 | 0 |
| 3 | 7.056 | 0.849 | 488.7 | 7,794 / 6,080 | 3.20% / 7.00% | 2.33% | 0 | 0 | — | 0 | 0 |
| 4 | 7.232 | 0.908 | 513.2 | 8,417 / 6,445 | 3.10% / 7.30% | 2.25% | 0 | 0 | — | 0 | 0 |
| 5 | 7.413 | 0.963 | 533.7 | 9,006 / 6,832 | 3.00% / 7.50% | 2.18% | 0 | 0 | 1 | 1 | Interim milestone |
| 6 | 7.561 | 1.011 | 549.7 | 9,547 / 7,242 | 3.00% / 7.50% | 2.17% | 0 | 0 | — | 2 | 0 |
| 7 | 7.712 | 1.051 | 563.5 | 10,024 / 7,676 | 3.00% / 7.50% | 2.11% | 0 | 0 | — | 3 | 0 |
| 8 | 7.851 | 1.093 | 574.7 | 10,475 / 8,137 | 3.00% / 7.50% | 2.02% | 0 | 0 | — | 3 | 0 |
| 9 | 7.969 | 1.132 | 583.4 | 10,894 / 8,625 | 3.00% / 7.50% | 1.92% | 0 | 0 | — | 3 | 0 |
| 10 | 8.088 | 1.165 | 589.2 | 11,275 / 9,142 | 3.00% / 7.50% | 1.89% | 0 | 0 | 1 | 3 | **O1 = 1** |

The cash-margin condition passes at P5–P7 even though terminal reinvestment subsequently lowers owner cash below 2.1%.

### O1 valuation

Terminal revenue is $270,939.4 million, terminal growth 3.0%, terminal owner cash $5,142.9 million, and terminal net investment $2,604.9 million. Net investment is 33.86% of NOPAT, implying an 8.86% return on new capital; the independently calculated change in NOPAT divided by change in invested capital is 8.60%. Both are below `r`, so no perpetual excess return is credited to the outcome-dependent scale and ecosystem moats.

Explicit PV is $26,710.2 million; terminal PV $35,651.8 million; excess assets $28 million; equity value $62,390.0 million, or **$512.08 per share**. With net borrowing set to zero, value is **$444.45**. Holding P5 margins and reinvestment ratios through the terminal year raises value to **$567.81**. Rate sensitivity is **$614.93 at 8.06%** and **$438.27 at 10.06%**.

# O2 — Pricing recovery

Driver vectors: MA growth `1.5, 1, 1, 1, 0.8, 0.8, 0.7, 0.5, 0.5, 0.5%`; price/mix `4.5, 4, 3.5, 3.2, 3, 2.8, 2.7, 2.5, 2.5, 2.3%`; patient growth `8, 6, 5, 4, 3.5, 3, 3, 2.5, 2.5, 2%`. Recovery comes from annual pricing, Stars normalization and cost control without proving O1’s integration benefit.

### Income schedule

| P/end | Insurance revenue | CenterWell revenue | Revenue | Ins. margin | CW margin | Operating income | Interest | Pretax | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 161,444.1 | 25,652.8 | 166,024.0 | 0.70% | 6.03% | 2,496.8 | 806.1 | 1,690.8 | 431.1 | 1,209.8 |
| 2 / 2028-11-09 | 168,350.7 | 27,012.4 | 174,293.4 | 3.10% | 5.80% | 6,349.9 | 848.5 | 5,501.4 | 1,402.9 | 4,046.2 |
| 3 / 2029-11-09 | 174,856.6 | 28,173.9 | 181,336.6 | 2.80% | 6.20% | 6,189.4 | 857.5 | 5,331.9 | 1,359.6 | 3,917.9 |
| 4 / 2030-11-09 | 181,190.6 | 29,202.3 | 188,199.2 | 2.80% | 6.30% | 6,442.6 | 868.2 | 5,574.4 | 1,421.5 | 4,096.5 |
| 5 / 2031-11-09 | 187,127.9 | 30,122.2 | 194,658.4 | 2.80% | 6.40% | 6,680.8 | 883.8 | 5,797.0 | 1,478.2 | 4,260.3 |
| 6 / 2032-11-09 | 192,995.6 | 30,983.7 | 201,051.4 | 2.80% | 6.50% | 6,915.2 | 902.1 | 6,013.1 | 1,533.3 | 4,419.4 |
| 7 / 2033-11-09 | 198,772.4 | 31,804.7 | 207,200.7 | 2.75% | 6.50% | 7,015.5 | 922.7 | 6,092.8 | 1,553.7 | 4,477.0 |
| 8 / 2034-11-09 | 204,037.4 | 32,599.8 | 212,839.4 | 2.75% | 6.50% | 7,197.9 | 951.2 | 6,246.7 | 1,592.9 | 4,590.0 |
| 9 / 2035-11-09 | 209,441.8 | 33,369.2 | 218,618.4 | 2.70% | 6.50% | 7,277.4 | 981.1 | 6,296.3 | 1,605.5 | 4,625.1 |
| 10 / 2036-11-09 | 214,694.7 | 34,036.6 | 224,225.0 | 2.70% | 6.50% | 7,448.6 | 1,019.0 | 6,429.6 | 1,639.6 | 4,722.8 |

### Owner-cash bridge, discounting and balance sheet

| P | NI | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | PV | NWC | Invested capital | Debt | Common op. capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,209.8 | 829.8 | 753.3 | (30.2) | 1,482.5 | 549.6 | 383.6 | 351.7 | (8,633.2) | 32,676.8 | 13,053.6 | 19,623.2 |
| 2 | 4,046.2 | 871.5 | 836.6 | (430.0) | 811.9 | 138.6 | 3,837.8 | 3,226.7 | (9,063.3) | 33,023.8 | 13,192.2 | 19,831.6 |
| 3 | 3,917.9 | 906.7 | 906.7 | (366.2) | 778.4 | 164.7 | 3,670.4 | 2,829.5 | (9,429.5) | 33,436.0 | 13,356.9 | 20,079.1 |
| 4 | 4,096.5 | 941.0 | 978.6 | (262.8) | 825.1 | 239.7 | 3,736.1 | 2,640.9 | (9,692.3) | 34,036.1 | 13,596.6 | 20,439.5 |
| 5 | 4,260.3 | 973.3 | 1,031.7 | (235.3) | 883.1 | 282.1 | 3,836.3 | 2,486.5 | (9,927.6) | 34,742.2 | 13,878.7 | 20,863.5 |
| 6 | 4,419.4 | 1,005.3 | 1,085.7 | (326.0) | 1,039.8 | 317.3 | 3,942.5 | 2,343.0 | (10,253.6) | 35,536.4 | 14,195.9 | 21,340.5 |
| 7 | 4,477.0 | 1,036.0 | 1,139.6 | (210.0) | 1,202.2 | 437.7 | 3,818.9 | 2,081.1 | (10,463.6) | 36,632.2 | 14,633.7 | 21,998.5 |
| 8 | 4,590.0 | 1,064.2 | 1,170.6 | (284.8) | 1,331.0 | 460.4 | 3,897.8 | 1,947.6 | (10,748.4) | 37,784.8 | 15,094.1 | 22,690.7 |
| 9 | 4,625.1 | 1,093.1 | 1,202.4 | (182.5) | 1,530.7 | 582.2 | 3,749.9 | 1,718.0 | (10,930.9) | 39,242.3 | 15,676.4 | 23,566.0 |
| 10 | 4,722.8 | 1,121.1 | 1,233.2 | (280.3) | 1,706.1 | 614.3 | 3,799.3 | 1,596.0 | (11,211.2) | 40,780.2 | 16,290.7 | 24,489.5 |

### Partition tests

| P | MA | Patients | Clinics | External / threshold | Ins./CW margins | OCF margin | O5 | O4 | O1 milestone | O3 low count | Result |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---|
| 1 | 6.554 | 0.689 | 415.0 | 6,200 / 5,411 | 0.70% / 6.03% | 0.23% | 0 | 0 | — | 0 | — |
| 2 | 6.619 | 0.730 | 427.4 | 6,572 / 5,736 | 3.10% / 5.80% | 2.20% | 0 | 0 | — | 0 | — |
| 3 | 6.685 | 0.767 | 438.1 | 6,901 / 6,080 | 2.80% / 6.20% | 2.02% | 0 | 0 | — | 0 | — |
| 4 | 6.752 | 0.797 | 446.9 | 7,177 / 6,445 | 2.80% / 6.30% | 1.99% | 0 | 0 | — | 0 | — |
| 5 | 6.806 | 0.825 | 453.6 | 7,392 / 6,832 | 2.80% / 6.40% | 1.97% | 0 | 0 | 0 | 0 | — |
| 6 | 6.861 | 0.850 | 460.4 | 7,614 / 7,242 | 2.80% / 6.50% | 1.96% | 0 | 0 | — | 0 | — |
| 7 | 6.909 | 0.876 | 465.0 | 7,804 / 7,676 | 2.75% / 6.50% | 1.84% | 0 | 0 | — | 0 | — |
| 8 | 6.943 | 0.898 | 469.6 | 7,999 / 8,137 | 2.75% / 6.50% | 1.83% | 0 | 0 | — | 0 | — |
| 9 | 6.978 | 0.920 | 472.0 | 8,159 / 8,625 | 2.70% / 6.50% | 1.72% | 0 | 0 | — | 0 | — |
| 10 | 7.013 | 0.938 | 474.3 | 8,322 / 9,142 | 2.70% / 6.50% | 1.69% | 0 | 0 | 0 | 0 | **O2 residual = 1** |

O2 avoids failure, scale unwind and three low-cash observations, but CenterWell never reaches the 7% O1 margin threshold. It is therefore the ordered residual.

### O2 valuation

Terminal revenue is $229,830.6 million, growth 2.5%, owner cash $3,880.2 million and net investment $1,581.7 million. Reinvestment is 27.81% of NOPAT, implying an 8.99% return on new capital; the balance-sheet incremental return is 8.77%, both below `r`.

Explicit PV is $21,221.1 million; terminal PV $24,848.5 million; equity value including excess assets $46,097.6 million, or **$378.35 per share**. With net borrowing zero, value is **$339.08**. P5 ratios held through terminal produce **$421.84**. Rate sensitivity is **$447.13 at 8.06%** and **$327.66 at 10.06%**.

# O3 — Medical squeeze

Driver vectors: MA growth `0, −1, −1, −1, 0, 0, 0, 0, 0, 0%`; price/mix `4, 3, 2.5, 2, 2, 1.8, 1.8, 1.5, 1.5, 1.5%`; patient growth `2, 1, 0, −1, 0, 0, 0, 0, 0, 0%`.

### Income schedule

| P/end | Insurance revenue | CenterWell revenue | Revenue | Ins. margin | CW margin | Operating income | Interest | Pretax | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 158,922.3 | 24,666.6 | 163,076.5 | 0.00% | 5.25% | 976.1 | 806.1 | 170.0 | 43.3 | 77.7 |
| 2 / 2028-11-09 | 161,590.7 | 25,086.0 | 166,733.3 | 1.50% | 5.00% | 3,094.6 | 852.1 | 2,242.5 | 571.8 | 1,620.6 |
| 3 / 2029-11-09 | 163,743.8 | 25,349.4 | 169,067.2 | 1.20% | 4.80% | 2,590.0 | 851.9 | 1,738.1 | 443.2 | 1,244.1 |
| 4 / 2030-11-09 | 165,358.4 | 25,450.8 | 170,830.3 | 1.00% | 4.50% | 2,201.0 | 857.7 | 1,343.2 | 342.5 | 949.5 |
| 5 / 2031-11-09 | 168,268.7 | 25,628.9 | 173,907.0 | 0.80% | 4.30% | 1,839.5 | 863.9 | 975.6 | 248.8 | 674.7 |
| 6 / 2032-11-09 | 170,994.6 | 25,844.2 | 176,680.4 | 0.80% | 4.30% | 1,860.9 | 873.1 | 987.8 | 251.9 | 682.9 |
| 7 / 2033-11-09 | 173,764.7 | 26,061.3 | 179,628.5 | 0.90% | 4.50% | 2,107.9 | 879.0 | 1,228.9 | 313.4 | 861.7 |
| 8 / 2034-11-09 | 176,214.8 | 26,280.2 | 182,259.3 | 0.90% | 4.50% | 2,130.6 | 889.8 | 1,240.8 | 316.4 | 869.7 |
| 9 / 2035-11-09 | 178,699.4 | 26,501.0 | 184,927.2 | 1.00% | 4.50% | 2,332.3 | 896.0 | 1,436.3 | 366.3 | 1,014.6 |
| 10 / 2036-11-09 | 181,219.1 | 26,723.6 | 187,632.8 | 1.00% | 4.50% | 2,358.0 | 907.4 | 1,450.7 | 369.9 | 1,024.5 |

### Owner-cash bridge, discounting and balance sheet

| P | NI | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | PV | NWC | Invested capital | Debt | Common op. capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 77.7 | 815.0 | 712.6 | 449.2 | 1,168.8 | 605.4 | (832.4) | (763.3) | (8,153.8) | 32,816.6 | 13,109.4 | 19,707.1 |
| 2 | 1,620.6 | 817.0 | 666.9 | (182.8) | 324.2 | (3.5) | 1,625.8 | 1,366.9 | (8,336.7) | 32,807.9 | 13,106.0 | 19,701.9 |
| 3 | 1,244.1 | 811.5 | 710.1 | 52.4 | 274.4 | 90.0 | 1,108.8 | 854.8 | (8,284.3) | 33,033.2 | 13,196.0 | 19,837.2 |
| 4 | 949.5 | 802.9 | 734.6 | 84.4 | 221.8 | 95.1 | 806.6 | 570.1 | (8,199.9) | 33,271.2 | 13,291.0 | 19,980.1 |
| 5 | 674.7 | 800.0 | 765.2 | 26.2 | 362.1 | 141.2 | 462.3 | 299.7 | (8,173.6) | 33,624.7 | 13,432.3 | 20,192.4 |
| 6 | 682.9 | 795.1 | 795.1 | (130.3) | 357.6 | 90.8 | 546.4 | 324.7 | (8,304.0) | 33,851.9 | 13,523.0 | 20,328.9 |
| 7 | 861.7 | 808.3 | 808.3 | 41.1 | 375.7 | 166.5 | 611.4 | 333.2 | (8,262.9) | 34,268.7 | 13,689.5 | 20,579.2 |
| 8 | 869.7 | 820.2 | 820.2 | (121.0) | 358.4 | 94.8 | 727.2 | 363.4 | (8,383.9) | 34,506.1 | 13,784.4 | 20,721.7 |
| 9 | 1,014.6 | 832.2 | 832.2 | 62.2 | 376.0 | 175.1 | 751.4 | 344.3 | (8,321.7) | 34,944.3 | 13,959.4 | 20,984.9 |
| 10 | 1,024.5 | 844.3 | 844.3 | (121.8) | 407.3 | 114.1 | 853.0 | 358.3 | (8,443.5) | 35,229.8 | 14,073.5 | 21,156.3 |

### Partition tests

`L` counts owner-cash margins no greater than 1% from P4.

| P | MA | Patients | Clinics | External / threshold | Ins./CW margins | OCF margin | O5 | O4 | O1 | L | Result |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---|
| 1 | 6.457 | 0.651 | 399.0 | 5,800 / 5,411 | 0.00% / 5.25% | (0.51)% | 0 | 0 | 0 | 0 | — |
| 2 | 6.392 | 0.657 | 399.0 | 5,916 / 5,736 | 1.50% / 5.00% | 0.98% | 0 | 0 | 0 | 0 | — |
| 3 | 6.328 | 0.657 | 399.0 | 6,005 / 6,080 | 1.20% / 4.80% | 0.66% | 0 | 0 | 0 | 0 | — |
| 4 | 6.265 | 0.651 | 395.0 | 6,065 / 6,445 | 1.00% / 4.50% | 0.47% | 0 | 0 | 0 | 1 | — |
| 5 | 6.265 | 0.651 | 395.0 | 6,125 / 6,832 | 0.80% / 4.30% | 0.27% | 0 | 0 | 0 | 2 | — |
| 6 | 6.265 | 0.651 | 395.0 | 6,187 / 7,242 | 0.80% / 4.30% | 0.31% | 0 | 0 | 0 | 3 | **O3 = 1** |
| 7 | 6.265 | 0.651 | 395.0 | 6,249 / 7,676 | 0.90% / 4.50% | 0.34% | 0 | 0 | 0 | 4 | O3 remains |
| 8 | 6.265 | 0.651 | 395.0 | 6,311 / 8,137 | 0.90% / 4.50% | 0.40% | 0 | 0 | 0 | 5 | O3 remains |
| 9 | 6.265 | 0.651 | 395.0 | 6,374 / 8,625 | 1.00% / 4.50% | 0.41% | 0 | 0 | 0 | 6 | O3 remains |
| 10 | 6.265 | 0.651 | 395.0 | 6,438 / 9,142 | 1.00% / 4.50% | 0.45% | 0 | 0 | 0 | 7 | O3 remains |

### O3 valuation

Terminal revenue is $190,447.3 million, growth 1.5%, owner cash $862.8 million and net investment $302.5 million. Reinvestment is 16.96% of NOPAT; implied new-capital return is 8.84% and the balance-sheet incremental return 8.71%, below `r`.

Explicit PV is $4,052.1 million; terminal PV $4,794.4 million; equity value including excess assets $8,874.5 million, or **$72.84 per share**. With net borrowing zero, value is **$63.70**. P5 ratios held through terminal produce **$72.20**. Rate sensitivity is **$84.94 at 8.06%** and **$63.60 at 10.06%**.

# O4 — Scale unwind

Driver vectors: MA growth `−8, −8, −6, −5, −3, −2, −1, 0, 0, 0%`; price/mix `3, 2, 2, 1.5, 1.5, 1, 1, 1, 1, 1%`; patient growth `−8, −10, −10, −8, −5, −3, −2, 0, 0, 0%`.

### Income schedule

| P/end | Insurance revenue | CenterWell revenue | Revenue | Ins. margin | CW margin | Operating income | Interest | Pretax | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 149,129.0 | 23,273.2 | 152,594.9 | (1.00)% | 3.10% | (1,367.2) | 913.3 | (2,280.5) | 0.0 | (2,326.2) |
| 2 / 2028-11-09 | 141,803.7 | 21,760.4 | 145,720.6 | (0.50)% | 1.00% | (1,365.7) | 973.8 | (2,339.6) | 0.0 | (2,383.3) |
| 3 / 2029-11-09 | 137,288.7 | 20,346.0 | 141,052.7 | (0.50)% | (2.00)% | (1,939.7) | 987.1 | (2,926.8) | 0.0 | (2,969.1) |
| 4 / 2030-11-09 | 133,853.1 | 19,430.4 | 137,544.8 | 0.00% | (2.00)% | (1,076.3) | 1,013.3 | (2,089.6) | 0.0 | (2,130.8) |
| 5 / 2031-11-09 | 132,405.4 | 19,002.9 | 136,111.0 | 0.50% | 0.00% | (18.5) | 1,019.9 | (1,038.4) | 0.0 | (1,079.3) |
| 6 / 2032-11-09 | 131,857.3 | 18,831.9 | 135,623.7 | 0.80% | 1.00% | 632.9 | 1,024.9 | (392.0) | 0.0 | (432.7) |
| 7 / 2033-11-09 | 132,243.6 | 18,718.9 | 135,987.4 | 1.00% | 2.00% | 1,152.9 | 1,029.3 | 123.6 | 31.5 | 51.3 |
| 8 / 2034-11-09 | 133,566.1 | 18,718.9 | 137,309.8 | 1.20% | 3.00% | 1,615.1 | 1,029.4 | 585.7 | 149.4 | 395.2 |
| 9 / 2035-11-09 | 134,901.7 | 18,718.9 | 138,645.5 | 1.20% | 3.00% | 1,625.8 | 1,032.1 | 593.7 | 151.4 | 400.7 |
| 10 / 2036-11-09 | 136,250.7 | 18,718.9 | 139,994.5 | 1.20% | 3.00% | 1,636.6 | 1,035.2 | 601.4 | 153.4 | 406.0 |

### Owner-cash bridge, discounting and balance sheet

| P | NI | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | PV | NWC | Invested capital | Debt | Common op. capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (2,326.2) | 762.6 | 539.7 | 1,278.4 | 147.4 | 480.6 | (3,048.6) | (2,795.4) | (7,324.6) | 32,504.0 | 12,984.6 | 19,519.4 |
| 2 | (2,383.3) | 699.5 | 364.3 | 1,495.7 | (717.9) | 176.8 | (2,649.2) | (2,227.3) | (5,828.8) | 32,946.7 | 13,161.4 | 19,785.3 |
| 3 | (2,969.1) | 634.7 | 352.6 | 1,597.2 | (442.5) | 348.6 | (3,493.2) | (2,692.9) | (4,231.6) | 33,819.3 | 13,510.0 | 20,309.3 |
| 4 | (2,130.8) | 577.7 | 343.9 | 793.0 | (336.7) | 88.9 | (2,264.4) | (1,600.7) | (3,438.6) | 34,041.8 | 13,598.9 | 20,442.9 |
| 5 | (1,079.3) | 544.4 | 408.3 | 444.2 | (141.9) | 66.4 | (1,179.1) | (764.2) | (2,994.4) | 34,208.0 | 13,665.3 | 20,542.7 |
| 6 | (432.7) | 515.4 | 434.0 | 282.0 | (53.7) | 58.7 | (520.9) | (309.6) | (2,712.5) | 34,354.9 | 13,723.9 | 20,630.9 |
| 7 | 51.3 | 503.2 | 476.0 | (7.3) | 37.9 | 1.4 | 49.2 | 26.8 | (2,719.7) | 34,358.2 | 13,725.3 | 20,632.9 |
| 8 | 395.2 | 494.3 | 480.6 | (26.4) | 129.6 | 35.7 | 341.5 | 170.6 | (2,746.2) | 34,447.7 | 13,761.0 | 20,686.6 |
| 9 | 400.7 | 485.3 | 485.3 | (26.7) | 130.9 | 41.6 | 338.2 | 154.9 | (2,772.9) | 34,551.8 | 13,802.6 | 20,749.2 |
| 10 | 406.0 | 490.0 | 490.0 | (27.0) | 132.2 | 42.0 | 342.9 | 144.0 | (2,799.9) | 34,657.1 | 13,844.7 | 20,812.4 |

Negative other reinvestment in P2–P6 is released regulatory capital. It does not represent acquisition proceeds and is smaller than the working-capital cash use.

### Partition tests

| P | MA | Patients | Clinics | External / threshold | Ins./CW margins | OCF margin | First/consecutive low MA | O4 pass | Result |
|---:|---:|---:|---:|---:|---|---:|---|---:|---|
| 1 | 5.940 | 0.587 | 359.1 | 5,200 / 5,411 | (1.00)% / 3.10% | (2.00)% | No | 0 | — |
| 2 | 5.465 | 0.528 | 323.2 | 4,784 / 5,736 | (0.50)% / 1.00% | (1.82)% | No | 0 | — |
| 3 | 5.137 | 0.475 | 290.9 | 4,401 / 6,080 | (0.50)% / (2.00)% | (2.48)% | First | 0 | — |
| 4 | 4.880 | 0.437 | 276.3 | 4,181 / 6,445 | 0.00% / (2.00)% | (1.65)% | Consecutive | 1 | **O4 = 1** |
| 5 | 4.734 | 0.415 | 268.0 | 4,056 / 6,832 | 0.50% / 0.00% | (0.87)% | Consecutive | 1 | O4 remains |
| 6 | 4.639 | 0.403 | 262.7 | 3,975 / 7,242 | 0.80% / 1.00% | (0.38)% | Consecutive | 1 | O4 remains |
| 7 | 4.593 | 0.395 | 260.1 | 3,935 / 7,676 | 1.00% / 2.00% | 0.04% | Consecutive | 1 | O4 remains |
| 8 | 4.593 | 0.395 | 260.1 | 3,935 / 8,137 | 1.20% / 3.00% | 0.25% | Consecutive | 1 | O4 remains |
| 9 | 4.593 | 0.395 | 260.1 | 3,935 / 8,625 | 1.20% / 3.00% | 0.24% | Consecutive | 1 | O4 remains |
| 10 | 4.593 | 0.395 | 260.1 | 3,935 / 9,142 | 1.20% / 3.00% | 0.24% | Consecutive | 1 | O4 remains |

### O4 valuation

Terminal growth is zero, terminal revenue $139,994.5 million, owner cash $403.7 million and net investment zero. Explicit PV is negative $9,893.6 million; terminal PV is $1,871.9 million. Including excess assets, unfloored equity is negative $7,993.8 million, or **negative $65.61 per share**. Reported value is therefore **$0**. Net-borrowing-zero value is also **$0**. Holding P5 ratios gives an unfloored negative $113.20 per share, also floored at zero. Both rate sensitivities remain below zero before the floor.

# O5 — Capital failure

The representative event occurs at P2. MA growth is negative 10% in P1 and 15% in P2; the assumed common recovery after the event is zero.

### Pre-event schedule and recovery

| P/end | Revenue | Operating income | Interest | Pretax | NI common | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 148,486.4 | (3,727.0) | 1,181.3 | (4,908.3) | (4,952.9) | 742.1 | 464.0 | 1,921.1 | (239.7) | 560.6 | (5,795.6) | (5,314.1) |
| 2 / 2028-11-09 | 129,005.8 | (6,654.2) | 1,567.8 | (8,222.0) | (8,260.7) | 580.5 | 193.5 | 4,101.8 | (1,920.7) | 716.7 | (9,338.0) | (7,851.0) |
| 3–10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

P1 ending invested capital is $32,704.3 million, debt $13,064.6 million and common operating capital $19,639.7 million. Immediately before the P2 event, modeled invested capital is $34,498.4 million and debt $13,781.3 million. Those accounting balances do not imply common recovery because regulatory claims, creditor priority and distress costs intervene.

### Partition tests

| P | MA | Patients | Clinics | OCF margin | Qualifying capital event | O5 pass |
|---:|---:|---:|---:|---:|---|---:|
| 1 | 5.811 | 0.574 | 359.1 | (3.90)% | No | 0 |
| 2 | 4.940 | 0.488 | 305.2 | (7.24)% | Default, rehabilitation, distressed exchange or forced sale assumed | **1** |
| 3 / 2029-11-09 | 0 | 0 | 0 | — | Post-event | 1 |
| 4 / 2030-11-09 | 0 | 0 | 0 | — | Post-event | 1 |
| 5 / 2031-11-09 | 0 | 0 | 0 | — | Post-event | 1 |
| 6 / 2032-11-09 | 0 | 0 | 0 | — | Post-event | 1 |
| 7 / 2033-11-09 | 0 | 0 | 0 | — | Post-event | 1 |
| 8 / 2034-11-09 | 0 | 0 | 0 | — | Post-event | 1 |
| 9 / 2035-11-09 | 0 | 0 | 0 | — | Post-event | 1 |
| 10 / 2036-11-09 | 0 | 0 | 0 | — | Post-event | 1 |

Explicit PV is negative $13,165.1 million. After the $28 million excess-asset amount, unfloored equity is negative $13,137.1 million, or **negative $107.83 per share**. The common-equity floor produces **$0**. Net-borrowing-zero value and both rate sensitivities also remain at the floor.

## Terminal comparison and sensitivities

| Outcome | g | P10 revenue growth | Terminal revenue | Terminal OCF | Terminal net investment | Reinvestment / NOPAT | `g / reinvestment` | Incremental BS return | P5-ratio value | r−100 bp | Base | r+100 bp |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.0% | 3.69% | 270,939.4 | 5,142.9 | 2,604.9 | 33.86% | 8.86% | 8.60% | $567.81 | $614.93 | $512.08 | $438.27 |
| O2 | 2.5% | 2.56% | 229,830.6 | 3,880.2 | 1,581.7 | 27.81% | 8.99% | 8.77% | $421.84 | $447.13 | $378.35 | $327.66 |
| O3 | 1.5% | 1.46% | 190,447.3 | 862.8 | 302.5 | 16.96% | 8.84% | 8.71% | $72.20 | $84.94 | $72.84 | $63.60 |
| O4 | 0.0% | 0.97% | 139,994.5 | 403.7 | 0 | n.m. | n.m. | n.m. | $0 floor | $0 | $0 | $0 |
| O5 | n.a. | n.a. | 0 | 0 | 0 | n.a. | n.a. | n.a. | n.a. | $0 | $0 | $0 |

O1–O3 terminal incremental returns were deliberately faded below the 9.06% hurdle. Humana’s research-stage structural moat—home-health certificates, licenses and operating footprint—is too narrow and economically uncertain to support company-wide excess returns. The larger provider-scale and CenterWell barriers were classified as outcome-dependent, so they support the operating paths and probabilities but not a perpetual return above `r`.

No outcome or probability changed from the weigh stage, and no prior fair values existed to revise.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated engine | 0.15 | **$512.08** |
| O2 | Pricing recovery | 0.52 | **$378.35** |
| O3 | Medical squeeze | 0.23 | **$72.84** |
| O4 | Scale unwind | 0.08 | **$0.00** |
| O5 | Capital failure | 0.02 | **$0.00** |
|  | **Probability-weighted scenario value** | **1.00** | **$290.31** |