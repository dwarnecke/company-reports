Constants — `r = 0.0929 = 0.0488` U.S. Treasury nominal 10-year par yield (4.88%, November 9, 2026) + `0.0441` Damodaran trailing-12-month adjusted-payout implied U.S. ERP (4.41%, November 1, 2026); valuation date November 10, 2026; diluted shares 185.291754 million; excess assets $369.902 million; `L = $1,808.896m homebuilding debt / $14,534.955m invested capital = 12.4451%`, where invested capital is `$13,095.961m equity + $1,808.896m debt − $369.902m excess assets`; schedules are USD millions except closings, ASP in $000s, ratios, and per-share values. [Treasury, Daily Treasury Par Yield Curve Rates, November 2026 table, 11/09/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premiums, November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 10, 2026 about 16:00 CST.

All forecast figures and values below are derived. Company-reported figures are identified as sourced facts; unsupported forward inputs are labeled judgments. The decimal-arithmetic model, including a `2 + 2 = 4` test and unrounded discount factors, is reproducible in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/PHM/PHM-20261110T211347Z-7d1a/workings/03-model-dcf.ps1>).

## Result

The probability-weighted scenario value is **$90.72 per diluted share**. This is not a statistical expected value or a market-price comparison. No outcome or probability from the weigh stage changed because of the valuation result.

| ID | Probability | Per-share value | Value with net borrowing zero | −100 bp `r` | +100 bp `r` | P5 ratios held through terminal |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 49% | **$94.09** | $89.75 | $108.52 | $83.37 | $120.41 |
| O2 | 20% | **$116.14** | $107.85 | $135.67 | $101.58 | $169.88 |
| O3 | 24% | **$70.99** | $70.91 | $80.43 | $64.00 | $75.87 |
| O4 | 5% | **$87.03** | $83.95 | $99.88 | $77.47 | $107.42 |
| O5 | 2% | **$0.00** | $0.00 | $0.00 | $0.00 | Not applicable |

The pre-fade sensitivity mechanically holds P5 gross-margin, SG&A, Financial Services margin, D&A, capex and working-capital ratios through P10 and terminal. It is not the supported central case because it preserves returns from the consumable land position after the research stage’s time-boxed moat should end.

## Evidence and common modeling assumptions

### Starting run rate and operating balance sheet

Q3 2026 annualizes to:

- Total revenue: **$15,895.384 million**
- Home-sale revenue: **$15,436.120 million**
- Closings: **27,504**
- ASP: **$561,000**
- Net income: **$1,902.908 million**
- D&A: **$106.764 million**
- Capex: **$91.696 million**
- Effective tax rate: **23.9%**

These are derived from Q3 revenue, income, regional closing and ASP tables and the difference between nine- and six-month cash-flow statements. [PulteGroup Q3 2026 Form 10-Q, consolidated operations p.4, cash flows p.7, segment data pp.25–33](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

Opening modeled working capital is:

`$14,090.509 inventory + $50.702 net mortgage asset + $141.741 unconsolidated investments − $747.157 accounts payable − $515.886 customer deposits = $13,019.909 million`.

The $50.702 million mortgage asset is the $433.947 million loan asset net of $383.245 million warehouse financing. The warehouse funds **88.3161%** of that asset and is an operating liability, not debt, because substantially all loans are sold in about 30 days. Its funding cost remains inside the Financial Services margin. [Q3 2026 10-Q, Notes 3–4, pp.14–17; Financial Services discussion pp.32–33](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

### Assumption register

Sequences run from P1 through P10.

| Assumption | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Regional base | Q3 annualized regional revenue and closings | All | Latest filed operating state; exact schedules below. Q3 may not represent a normal seasonal year. |
| Unit growth | O1: `1,−2,2,3,3,2.5,1.5,1,0.75,0.5%`; O2: `3,6,7,6,4,2,0,0,0,0%`; O3: `−8,−10,−5,0,2,4,4,3.5,1,0.5%`; O4: `0,−3,−4,0,2,3,3,2,1,0.5%`; O5: `−15,−25%`, then restructuring | Respective outcome | Judgment sized to weigh-stage closing ranges, backlog, current orders, community rollout and stress mechanisms. |
| ASP growth | O1: `0,−1,1,2,2.5,2.5,2.5,2.5,2.5,2.5%`; O2: `1,1.5,2,2,2,2,2.5,2.8,3,3%`; O3: `−5,−4,−2,0,1,2,2,2,2,2.5%`; O4: `0,0,−1,0,1,2,2,2,2,2.5%`; O5: `−8,−10%` | Respective outcome | Judgment reflecting current incentives, regional mix and outcome mechanism. |
| P1 regional unit adjustments | O1 NE/SE/FL/MW/TX/W: `−3/−1/+3/+1/−4/−5%`; O2 `+0.5/+0.5/+2/+0.5/−0.5/+1%`; O3 `+1/0/0/+1/−4/−3%`; O4 zero; O5 `0/0/−1/0/−4/−4%` | Respective outcome | Current filing shows relative weakness in Texas and West and stronger Florida orders. Adjustments fade to zero by P10. |
| Core home margin before explicit land charges and financing interest | O1: `26.0,25.8,25.9,26.1,26.2,25.6,25.0,24.4,23.8,23.2%`; O2: `26.2,26.7,27.6,28.4,29.0,29.0,28.2,27.0,25.1,23.2%`; O3: `22.5,21.5,21.0,22.0,23.2,24.0,24.6,24.6,23.9,23.2%`; O4: `26.0,25.8,25.7,25.8,25.9,25.4,24.9,24.3,23.7,23.2%` | O1–O4 | Filing-style margin shown in schedules deducts land charges and interest. Historical reported margin was 26.81%–30.10% in 2021–2024, 26.29% in 2025 and 24.7% in 9M26. Terminal fade reflects absence of a structural moat. |
| SG&A/home revenue | O1: `10.6,10.8,10.6,10.5,10.5,10.7,10.9,11.1,11.3,11.5%`; O2: `10.5,10.3,10.0,9.8,9.7,9.7,10.1,10.6,11.1,11.5%`; O3: `12.0,13.0,13.5,12.5,11.8,11.2,11.0,11.1,11.3,11.5%`; O4: `10.6,10.8,11.0,11.0,10.9,10.9,11.0,11.1,11.3,11.5%` | O1–O4 | Q3 was 10.3%; 9M26 was 10.6%. Stress paths reflect fixed community costs; terminal convergence removes scale-based excess returns. |
| Operating NWC/revenue | O1: `81.5,80,80,80.5,81,82.5,84.5,87,90,93%`; O2: `83,85,86,85,83,82,84,86,89.5,93%`; O3: `78,70,68,69,72,76,80,84.5,88.5,93%`; O4: `81,80,79,79,80,81.5,84,86,89.5,93%` | O1–O4 | Starting ratio is about 81.5%. O2 initially consumes working capital; O3 releases inventory. The terminal 93% judgment reflects slower turns after current site-specific land advantages are consumed. |
| D&A/revenue | Generally 0.65% initially, fading to 0.60% | O1–O4 | Filed five-year range was about 0.44%–0.65%. |
| Capex/revenue | O1/O4 about 0.70%, fading to 0.65%; O2 0.85% initially, fading to 0.65%; O3 0.45%–0.40% during reset, recovering to 0.65% | O1–O4 | Filed five-year range was about 0.53%–0.71%. Land and development inventory remains working capital, not PP&E capex. |
| Financial Services revenue | $15,565 per closing in P1, growing 2% annually; O2 receives 95% of that rate | All operating outcomes | Q3 annualized FS revenue divided by annualized closings. O2 discount reflects more cash buyers; judgment. |
| Financial Services pretax margin | O1 38% initially; O2 39%–42% during capture; O3 25%–35%; O4 38% initially; all fade to 30% | O1–O4 | Q3 margin was 42.6%; 9M26 was 34.6%; 2025 was 40.7%. |
| Land/other revenue | 0.5% of home revenue with 25% gross margin | O1–O4 | Judgment within recent variability; these sales are irregular. |
| Operating-cash income | $25 million in P1, growing 2% | O1–O4 | Judgment for earnings on the $1 billion minimum operating balance. Income attributable to excess cash is removed. |
| Tax | 24.5% of positive pretax income; no tax benefit on losses | All | Management’s Q4 guide was 24.5%; Q3 actual was 23.9%. No loss benefit is recognized where realizability is uncertain. |
| Interest | 5.8% on opening homebuilding debt in P1–P4; 6.0% thereafter | O1–O4 | Current $1.8 billion senior notes have a 5.7625% weighted coupon, derived from the 4.25%, 7.875%, 6.375%, 6.0% and 4.9% issues. Six percent refinancing is a judgment supported by current coupons and maturities. [Q3 10-Q, Note 4, pp.16–17](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm). |
| Lender share | 12.4451% of each period’s net investment | O1–O4 | Latest homebuilding debt/invested capital. The revolver had $1.4 billion available and no borrowing; covenants were satisfied. |
| O5 lender share | 0% | O5 | The outcome’s defining mechanism is unavailable ordinary refinancing. Lenders are not assumed to supply capital merely because the model needs it. |
| Shares | 185.291754 million, constant | All | October 15 shares plus Q3 diluted-over-basic effect. No buyback accretion. |
| Terminal growth | 2.5% | O1–O4 | Judgment anchored to the Federal Reserve’s 2% long-run inflation objective and CBO’s roughly 0.3% next-decade population growth. P10 modeled revenue growth is about 3%, within 0.5 percentage point. [Federal Reserve, July 2026 Monetary Policy Report, longer-run goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm); [CBO, *The Demographic Outlook: 2026 to 2056*, Population Growth](https://www.cbo.gov/publication/61994). |
| Terminal return | Incremental and balance-sheet return no higher than `r` | O1–O4 | No structural moat was established. The narrow controlled-land advantage is consumed or competitively replenished by terminal. |
| Acquisitions/dividends | No separate forecast items | All | Required policy treatment. Any necessary operating investment is in working capital, capex or other reinvestment. |

SBC remains an expense inside forecast margins and is not added back.

## Period 1 construction and checks

P1 runs from November 10, 2026 through November 10, 2027. Home revenue and closings combine:

- 51/92 of Q4 2026 guidance from the valuation date to year-end; and
- 314/365 of the modeled 2027 operating state.

The FY2026 guidance midpoint implies `$27,250 closings × $555,000 ASP = $15,123.750 million` of home-sale revenue. Management supplied no 2027 financial target or signed customer contract. The announced 843-site Verona and approximately 900-site Utah projects are development scope, not contracted P1 revenue. [Q3 2026 guidance deck, PDF pp.4 and 8–9](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf).

| Outcome | Line | Model P1 | Company guidance | Latest-quarter annualized run rate | P1 target or signed contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | $16,052.74 total / $15,543.20 home | $15,123.75 implied home | $15,895.38 total / $15,436.12 home | None |
| O1 | Home margin | 24.68% | FY26 24.5%–25.0%; Q4 24.0%–24.5% | 24.8% | None |
| O1 | Capex | $112.37 | None | $91.70 | None |
| O1 | D&A | $104.34 | None | $106.76 | None |
| O1 | Tax rate | 24.5% | Q4 24.5% | 23.9% | None |
| O2 | Revenue | $16,674.42 / $16,170.79 home | $15,123.75 home | $15,895.38 / $15,436.12 home | No quantified target |
| O2 | Home margin | 24.99% | 24.5%–25.0%; Q4 24.0%–24.5% | 24.8% | None |
| O2 | Capex | $141.73 | None | $91.70 | Explore/Del Webb rollout, no dollar target |
| O2 | D&A | $116.72 | None | $106.76 | None |
| O2 | Tax rate | 24.5% | 24.5% | 23.9% | None |
| O3 | Revenue | $14,208.53 / $13,741.53 home | $15,123.75 home | $15,895.38 / $15,436.12 home | None |
| O3 | Home margin | 19.55% | 24.5%–25.0%; Q4 24.0%–24.5% | 24.8% | None |
| O3 | Capex | $63.94 | None | $91.70 | None |
| O3 | D&A | $92.36 | None | $106.76 | None |
| O3 | Tax rate | 24.5% | 24.5% | 23.9% | None |
| O4 | Revenue | $16,018.24 / $15,509.85 home | $15,123.75 home | $15,895.38 / $15,436.12 home | None |
| O4 | Home margin | 24.68% | 24.5%–25.0%; Q4 24.0%–24.5% | 24.8% | None |
| O4 | Capex | $112.13 | None | $91.70 | None |
| O4 | D&A | $104.12 | None | $106.76 | None |
| O4 | Tax rate | 24.5% | 24.5% | 23.9% | None |
| O5 | Revenue | $12,865.92 / $12,433.69 home | $15,123.75 home | $15,895.38 / $15,436.12 home | None |
| O5 | Home margin | 14.13% | 24.5%–25.0%; Q4 24.0%–24.5% | 24.8% | None |
| O5 | Capex | $38.60 | None | $91.70 | None |
| O5 | D&A | $83.63 | None | $106.76 | None |
| O5 | Tax rate | 24.5% on positive pretax | 24.5% | 23.9% | None |

Required deviation explanations:

- O1, O2 and O4 home revenue is respectively 2.77%, 6.92% and 2.55% above the FY2026 guidance midpoint because P1 is mostly 2027, not FY2026. O2 additionally includes the active-adult community conversion mechanism.
- O3 total revenue is 10.61% below the Q3 annualized run rate and its margin is materially below guidance because incentives, lower closings and land repricing define O3.
- O5 total revenue is 19.06% below the run rate and margin is 42.89% below the guidance midpoint because a housing/credit break precedes restructuring.
- O1/O4 capex is about 22% above the Q3 run rate because the 0.70% forecast ratio is closer to the 2025 full-year ratio than Q3’s unusually low annualization.
- O2 capex is 54.57% above the Q3 run rate because the representative path funds new amenity communities.
- O3 capex is 30.27% below the run rate and D&A is 13.50% lower because discretionary investment is curtailed and revenue contracts.
- O5 capex and D&A are 57.91% and 21.67% below the run rate because lenders stop funding expansion and operations contract sharply.

The latest balance sheet is September 30, 2026. No November 10 balance sheet exists. Accordingly, September 30 operating balances are used as the opening proxy, while P1 revenue includes only receipts after November 10. Cash generated or spent from October 1 through November 10 is not separately valued or added to excess cash; this is an unresolved timing limitation.

## O1 — Adaptive through-cycle operation

**Representative path:** price/pace discipline and lower starts preserve roughly 27,000–30,000 closings through the cycle. Margin remains around 24%–25% through P7, then fades as current land positions are consumed. Value is **$94.09 per share**, or **$89.75** with net borrowing zero.

### Segment and driver schedule

| P / end | Closings | ASP | NE | SE | FL | MW | TX | West | Home | Land/other | FS | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 27,743 | 560.25 | 1,005.64 | 2,739.16 | 4,583.97 | 2,715.83 | 1,415.90 | 3,082.71 | 15,543.20 | 77.72 | 431.83 | 16,052.74 |
| 2 / 2028-11-10 | 26,951 | 556.26 | 946.85 | 2,633.03 | 4,587.16 | 2,664.16 | 1,319.17 | 2,841.72 | 14,992.09 | 74.96 | 427.89 | 15,494.93 |
| 3 / 2029-11-10 | 27,185 | 560.20 | 938.47 | 2,663.18 | 4,825.84 | 2,748.72 | 1,294.11 | 2,758.89 | 15,229.21 | 76.15 | 440.07 | 15,745.42 |
| 4 / 2030-11-10 | 27,836 | 570.62 | 954.60 | 2,763.34 | 5,204.43 | 2,908.24 | 1,303.14 | 2,749.98 | 15,883.74 | 79.42 | 459.26 | 16,422.41 |
| 5 / 2031-11-10 | 28,565 | 584.50 | 977.81 | 2,887.17 | 5,651.01 | 3,098.17 | 1,321.47 | 2,760.47 | 16,696.11 | 83.48 | 480.18 | 17,259.77 |
| 6 / 2032-11-10 | 29,228 | 599.12 | 1,003.12 | 3,010.85 | 6,084.40 | 3,283.36 | 1,344.46 | 2,785.07 | 17,511.27 | 87.56 | 500.43 | 18,099.26 |
| 7 / 2033-11-10 | 29,665 | 614.11 | 1,025.68 | 3,117.23 | 6,455.41 | 3,441.49 | 1,366.05 | 2,811.88 | 18,217.73 | 91.09 | 517.15 | 18,825.97 |
| 8 / 2034-11-10 | 29,961 | 629.47 | 1,049.07 | 3,215.63 | 6,772.04 | 3,580.23 | 1,391.22 | 2,851.36 | 18,859.55 | 94.30 | 531.63 | 19,485.48 |
| 9 / 2035-11-10 | 30,187 | 645.22 | 1,076.40 | 3,314.37 | 7,042.97 | 3,706.83 | 1,424.21 | 2,912.31 | 19,477.09 | 97.39 | 545.03 | 20,119.51 |
| 10 / 2036-11-10 | 30,347 | 661.35 | 1,108.30 | 3,414.45 | 7,263.43 | 3,820.82 | 1,466.02 | 2,996.98 | 20,069.99 | 100.35 | 557.38 | 20,727.72 |

### Income, owner cash and operating balance sheet

| P | Home GM | SG&A | Land chg. | Claims | Interest | Pretax | Tax | Net income | D&A | Capex | WC investment | Other reinv. | Net borrow | Owner cash | NWC | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24.68% | 1,647.58 | 100.00 | — | 104.92 | 2,397.26 | 587.33 | 1,809.93 | 104.34 | 112.37 | 63.07 | 16.05 | 10.85 | 1,733.62 | 13,082.98 | 1,819.74 | 14,622.11 |
| 2 | 24.43% | 1,619.15 | 100.00 | — | 105.55 | 2,245.83 | 550.23 | 1,695.60 | 100.72 | 105.37 | (687.04) | 15.49 | (83.00) | 2,279.50 | 12,395.95 | 1,736.75 | 13,955.22 |
| 3 | 24.65% | 1,614.30 | 90.00 | — | 100.73 | 2,351.60 | 576.14 | 1,775.46 | 100.77 | 107.07 | 200.39 | 15.75 | 27.68 | 1,580.71 | 12,596.34 | 1,764.43 | 14,177.65 |
| 4 | 24.89% | 1,667.79 | 90.00 | — | 102.34 | 2,510.99 | 615.19 | 1,895.80 | 103.46 | 110.03 | 623.71 | 16.42 | 80.48 | 1,329.58 | 13,220.04 | 1,844.91 | 14,824.35 |
| 5 | 25.00% | 1,753.09 | 90.00 | — | 110.69 | 2,655.73 | 650.65 | 2,005.08 | 107.01 | 113.91 | 760.37 | 17.26 | 97.64 | 1,318.18 | 13,980.41 | 1,942.55 | 15,608.88 |
| 6 | 24.45% | 1,873.71 | 85.00 | — | 116.55 | 2,642.18 | 647.33 | 1,994.84 | 110.41 | 117.65 | 951.47 | 18.10 | 121.57 | 1,139.59 | 14,931.89 | 2,064.11 | 16,585.69 |
| 7 | 23.85% | 1,985.73 | 85.00 | — | 123.85 | 2,591.63 | 634.95 | 1,956.68 | 112.96 | 122.37 | 976.06 | 18.83 | 124.99 | 1,077.37 | 15,907.95 | 2,189.10 | 17,589.99 |
| 8 | 23.28% | 2,093.41 | 80.00 | — | 131.35 | 2,524.49 | 618.50 | 1,905.99 | 116.91 | 126.66 | 1,044.42 | 19.49 | 133.62 | 965.96 | 16,952.37 | 2,322.72 | 18,663.64 |
| 9 | 22.67% | 2,200.91 | 80.00 | — | 139.36 | 2,437.58 | 597.21 | 1,840.37 | 120.72 | 130.78 | 1,155.19 | 20.12 | 147.52 | 802.52 | 18,107.56 | 2,470.24 | 19,849.01 |
| 10 | 22.06% | 2,308.05 | 80.00 | — | 148.21 | 2,341.78 | 573.73 | 1,768.04 | 124.37 | 134.73 | 1,169.22 | 20.73 | 149.38 | 717.11 | 19,276.78 | 2,619.62 | 21,049.32 |

P1 owner-cash bridge:

`$1,809.93 NI + $104.34 D&A − $112.37 capex − $63.07 WC investment − $16.05 other reinvestment + $10.85 net borrowing = $1,733.62 million`.

### Terminal and valuation

| Terminal line | Amount |
|---|---:|
| Revenue / home GM | $21,245.91 / 22.04% |
| Net income | $1,808.09 |
| D&A / capex | $127.48 / $138.10 |
| WC / other reinvestment | $481.92 / $25.96 |
| Total net investment / net borrowing | $518.50 / $64.53 |
| Owner cash | $1,354.12 |
| NOPAT / terminal invested capital | $1,926.76 / $21,567.83 |
| Reinvestment rate / incremental return | 26.91% / 9.29% |
| Balance-sheet return | 9.04% |
| PV explicit / PV terminal / excess assets | $8,860.56 / $8,203.18 / $369.90 |
| Equity / per share | **$17,433.64 / $94.09** |

## O2 — Active-adult share capture

**Representative path:** active-adult share reaches 31% in P3 and 35% in P5; the complete O2 test first passes in P5. Closings reach about 38,000 while mature margins peak near 28%. The premium fades by P10 because neither Del Webb nor Explore was classified as a structural brand moat. Value is **$116.14**, or **$107.85** with net borrowing zero.

### Segment and driver schedule

| P / end | Closings | ASP | NE | SE | FL | MW | TX | West | Home | Land/other | FS | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 28,592 | 565.58 | 1,062.88 | 2,845.51 | 4,661.76 | 2,773.78 | 1,497.08 | 3,329.77 | 16,170.79 | 80.85 | 422.78 | 16,674.42 |
| 2 / 2028-11-10 | 30,249 | 575.09 | 1,138.62 | 3,048.28 | 5,065.13 | 2,971.44 | 1,588.53 | 3,583.99 | 17,395.99 | 86.98 | 456.23 | 17,939.20 |
| 3 / 2029-11-10 | 32,588 | 586.68 | 1,246.19 | 3,336.26 | 5,621.21 | 3,252.16 | 1,722.38 | 3,940.87 | 19,119.07 | 95.60 | 501.15 | 19,715.82 |
| 4 / 2030-11-10 | 34,870 | 598.87 | 1,355.38 | 3,628.57 | 6,199.63 | 3,537.10 | 1,855.74 | 4,306.23 | 20,882.65 | 104.41 | 546.56 | 21,533.62 |
| 5 / 2031-11-10 | 36,663 | 611.29 | 1,448.29 | 3,877.32 | 6,719.30 | 3,779.58 | 1,964.07 | 4,623.36 | 22,411.91 | 112.06 | 585.50 | 23,109.47 |
| 6 / 2032-11-10 | 37,763 | 623.89 | 1,516.82 | 4,060.77 | 7,121.90 | 3,958.40 | 2,040.48 | 4,861.53 | 23,559.88 | 117.80 | 614.23 | 24,291.91 |
| 7 / 2033-11-10 | 38,077 | 639.35 | 1,562.75 | 4,183.74 | 7,405.97 | 4,078.27 | 2,089.19 | 5,024.32 | 24,344.23 | 121.72 | 630.59 | 25,096.55 |
| 8 / 2034-11-10 | 38,222 | 657.21 | 1,609.30 | 4,308.35 | 7,675.32 | 4,199.74 | 2,142.25 | 5,185.00 | 25,119.96 | 125.60 | 644.31 | 25,889.86 |
| 9 / 2035-11-10 | 38,300 | 676.87 | 1,659.02 | 4,441.47 | 7,939.39 | 4,329.50 | 2,203.42 | 5,351.27 | 25,924.07 | 129.62 | 656.95 | 26,710.64 |
| 10 / 2036-11-10 | 38,310 | 697.18 | 1,709.02 | 4,575.34 | 8,182.01 | 4,460.00 | 2,269.21 | 5,513.30 | 26,708.89 | 133.54 | 668.44 | 27,510.87 |

### Income, owner cash and operating balance sheet

| P | Home GM | SG&A | Land | Interest | Pretax | Tax | Net income | D&A | Capex | WC investment | Other | Net borrow | Owner cash | NWC | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24.99% | 1,697.93 | 90 | 104.92 | 2,553.99 | 625.73 | 1,928.27 | 116.72 | 141.73 | 819.86 | 33.35 | 109.30 | 1,159.34 | 13,839.77 | 1,918.19 | 15,413.18 |
| 2 | 25.57% | 1,791.79 | 85 | 111.26 | 2,886.43 | 707.17 | 2,179.25 | 125.57 | 152.48 | 1,408.55 | 35.88 | 183.11 | 891.02 | 15,248.32 | 2,101.30 | 16,884.51 |
| 3 | 26.52% | 1,911.91 | 85 | 121.88 | 3,413.45 | 836.30 | 2,577.16 | 136.04 | 161.67 | 1,707.28 | 39.43 | 220.57 | 1,025.38 | 16,955.60 | 2,321.87 | 18,656.86 |
| 4 | 27.37% | 2,046.50 | 80 | 134.67 | 3,951.66 | 968.16 | 2,983.50 | 146.43 | 172.27 | 1,347.97 | 38.76 | 175.80 | 1,746.73 | 18,303.58 | 2,497.67 | 20,069.43 |
| 5 | 27.97% | 2,173.96 | 80 | 149.86 | 4,396.56 | 1,077.16 | 3,319.40 | 154.83 | 180.25 | 877.28 | 34.66 | 116.66 | 2,498.69 | 19,180.86 | 2,614.33 | 21,006.80 |
| 6 | 27.99% | 2,285.31 | 80 | 156.86 | 4,625.12 | 1,133.16 | 3,491.97 | 160.33 | 182.19 | 738.51 | 31.58 | 98.56 | 2,798.58 | 19,919.36 | 2,712.89 | 21,798.75 |
| 7 | 27.20% | 2,458.77 | 80 | 162.77 | 4,467.89 | 1,094.63 | 3,373.26 | 160.62 | 180.70 | 1,161.74 | 30.12 | 150.83 | 2,312.16 | 21,081.10 | 2,863.71 | 23,010.68 |
| 8 | 26.00% | 2,662.72 | 80 | 171.82 | 4,159.70 | 1,019.13 | 3,140.57 | 160.52 | 178.64 | 1,184.18 | 28.48 | 153.17 | 2,062.96 | 22,265.28 | 3,016.88 | 24,241.46 |
| 9 | 24.09% | 2,877.57 | 80 | 181.01 | 3,646.56 | 893.41 | 2,753.15 | 162.93 | 178.96 | 1,640.74 | 26.71 | 209.51 | 1,279.18 | 23,906.02 | 3,226.40 | 25,924.94 |
| 10 | 22.18% | 3,071.52 | 80 | 193.58 | 3,114.77 | 763.12 | 2,351.66 | 165.07 | 178.82 | 1,679.09 | 27.51 | 214.10 | 845.40 | 25,585.11 | 3,440.50 | 27,645.29 |

P1 bridge:

`$1,928.27 + $116.72 − $141.73 − $819.86 − $33.35 + $109.30 = $1,159.34 million`.

### Terminal and valuation

| Terminal line | Amount |
|---|---:|
| Revenue / home GM | $28,198.65 / 22.15% |
| Net income | $2,404.22 |
| D&A / capex | $169.19 / $183.29 |
| WC / other reinvestment | $639.63 / $35.21 |
| Net investment / net borrowing | $688.93 / $85.74 |
| Owner cash | $1,801.03 |
| NOPAT / invested capital | $2,560.08 / $28,334.23 |
| Reinvestment rate / incremental return | 26.91% / 9.29% |
| Balance-sheet return | 9.15% |
| PV explicit / terminal / excess | $10,239.35 / $10,910.54 / $369.90 |
| Equity / per share | **$21,519.79 / $116.14** |

## O3 — High-cost land reset

**Representative path:** Texas and West weaken disproportionately; P2–P4 filing-style margins are below 21%; three-period charges reach $950 million; land spending falls below $3.975 billion. Cash is supported by inventory liquidation even while earnings weaken. Value is **$70.99**, or **$70.91** with net borrowing zero.

### Segment and driver schedule

| P / end | Closings | ASP | NE | SE | FL | MW | TX | West | Home | Land/other | FS | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 25,589 | 537.00 | 921.10 | 2,443.66 | 3,954.04 | 2,403.77 | 1,249.17 | 2,769.78 | 13,741.53 | 68.71 | 398.30 | 14,208.53 |
| 2 / 2028-11-10 | 22,744 | 515.98 | 801.83 | 2,103.88 | 3,404.25 | 2,092.52 | 1,027.71 | 2,305.22 | 11,735.42 | 58.68 | 361.09 | 12,155.19 |
| 3 / 2029-11-10 | 21,257 | 504.36 | 745.92 | 1,936.41 | 3,133.27 | 1,946.60 | 905.33 | 2,053.47 | 10,720.99 | 53.60 | 344.09 | 11,118.69 |
| 4 / 2030-11-10 | 20,944 | 503.23 | 745.78 | 1,916.56 | 3,101.15 | 1,946.24 | 859.61 | 1,970.42 | 10,539.75 | 52.70 | 345.56 | 10,938.01 |
| 5 / 2031-11-10 | 21,157 | 507.93 | 772.70 | 1,966.35 | 3,181.72 | 2,016.50 | 847.13 | 1,961.78 | 10,746.18 | 53.73 | 355.65 | 11,155.56 |
| 6 / 2032-11-10 | 21,827 | 517.70 | 823.00 | 2,077.71 | 3,361.91 | 2,147.75 | 866.40 | 2,023.04 | 11,299.82 | 56.50 | 373.71 | 11,730.03 |
| 7 / 2033-11-10 | 22,611 | 528.27 | 878.29 | 2,204.04 | 3,566.31 | 2,292.06 | 896.91 | 2,107.22 | 11,944.83 | 59.72 | 394.18 | 12,398.74 |
| 8 / 2034-11-10 | 23,357 | 538.97 | 931.63 | 2,328.29 | 3,767.37 | 2,431.24 | 931.86 | 2,198.51 | 12,588.90 | 62.94 | 414.45 | 13,066.30 |
| 9 / 2035-11-10 | 23,637 | 549.80 | 965.07 | 2,406.53 | 3,893.96 | 2,518.52 | 954.58 | 2,257.19 | 12,995.84 | 64.98 | 426.78 | 13,487.60 |
| 10 / 2036-11-10 | 23,768 | 563.18 | 994.42 | 2,479.05 | 4,011.30 | 2,595.12 | 982.28 | 2,323.32 | 13,385.48 | 66.93 | 436.54 | 13,888.95 |

### Income, owner cash and operating balance sheet

| P | Home GM | SG&A | Land | Interest | Pretax | Tax | NI | D&A | Capex | WC investment | Other | Net borrow | Owner cash | NWC | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19.55% | 1,648.98 | 300 | 104.92 | 1,199.61 | 293.90 | 905.71 | 92.36 | 63.94 | (1,937.25) | 7.10 | (243.75) | 2,620.53 | 11,082.66 | 1,565.15 | 12,576.39 |
| 2 | 17.74% | 1,525.61 | 350 | 90.78 | 694.40 | 170.13 | 524.27 | 79.01 | 48.62 | (2,574.02) | 3.65 | (323.67) | 2,801.36 | 8,508.63 | 1,241.48 | 9,975.63 |
| 3 | 17.53% | 1,447.33 | 300 | 72.01 | 557.49 | 136.59 | 420.91 | 71.16 | 44.47 | (947.93) | 3.34 | (120.88) | 1,271.31 | 7,560.71 | 1,120.60 | 9,004.35 |
| 4 | 19.30% | 1,317.47 | 220 | 65.00 | 852.71 | 208.91 | 643.80 | 68.91 | 49.22 | (13.48) | 5.47 | (3.45) | 668.05 | 7,547.23 | 1,117.16 | 8,976.65 |
| 5 | 21.18% | 1,268.05 | 150 | 67.03 | 1,158.72 | 283.89 | 874.83 | 69.16 | 55.78 | 484.78 | 7.81 | 59.64 | 455.27 | 8,032.01 | 1,176.79 | 9,455.85 |
| 6 | 22.40% | 1,265.58 | 110 | 70.61 | 1,434.46 | 351.44 | 1,083.01 | 71.55 | 64.52 | 882.82 | 9.38 | 110.16 | 308.01 | 8,914.82 | 1,286.95 | 10,341.01 |
| 7 | 23.20% | 1,313.93 | 90 | 77.22 | 1,638.17 | 401.35 | 1,236.82 | 74.39 | 74.39 | 1,004.17 | 11.16 | 126.36 | 347.85 | 9,918.99 | 1,413.31 | 11,356.34 |
| 8 | 23.29% | 1,397.37 | 80 | 84.80 | 1,719.85 | 421.36 | 1,298.49 | 78.40 | 81.01 | 1,122.03 | 13.07 | 141.59 | 302.37 | 11,041.02 | 1,554.90 | 12,494.05 |
| 9 | 22.57% | 1,468.53 | 80 | 93.29 | 1,646.00 | 403.27 | 1,242.73 | 80.93 | 86.32 | 895.51 | 13.49 | 113.80 | 442.13 | 11,936.53 | 1,668.70 | 13,408.44 |
| 10 | 21.85% | 1,539.33 | 80 | 100.12 | 1,563.17 | 382.98 | 1,180.20 | 83.33 | 90.28 | 980.19 | 13.89 | 124.58 | 303.75 | 12,916.72 | 1,793.28 | 14,409.47 |

P1 bridge:

`$905.71 + $92.36 − $63.94 − (−$1,937.25) − $7.10 + (−$243.75) = $2,620.53 million`.

The large cash flow is an inventory release, not healthy normalized earnings.

### Terminal and valuation

| Terminal line | Amount |
|---|---:|
| Revenue / home GM | $14,236.17 / 21.82% |
| NI / owner cash | $1,205.77 / $902.53 |
| Net investment / net borrowing | $346.34 / $43.10 |
| NOPAT / invested capital | $1,287.00 / $14,755.81 |
| Reinvestment rate / RONIC / BS return | 26.91% / 9.29% / 8.83% |
| PV explicit / terminal / excess | $7,317.06 / $5,467.48 / $369.90 |
| Equity / per share | **$13,154.44 / $70.99** |

## O4 — Construction-claims disruption

**Representative path:** qualifying claims costs are $150 million, $250 million and $300 million in P1–P3, producing a $700 million three-period total. Operations remain otherwise solvent and demand recovers after remediation. Value is **$87.03**, or **$83.95** with no net borrowing.

### Segment schedule

| P / end | Closings | ASP | NE | SE | FL | MW | TX | West | Home | Land/other | FS | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 27,680 | 560.33 | 1,023.16 | 2,739.16 | 4,432.18 | 2,670.10 | 1,453.22 | 3,192.03 | 15,509.85 | 77.55 | 430.84 | 16,018.24 |
| 2 / 2028-11-10 | 26,794 | 561.23 | 992.01 | 2,655.78 | 4,297.27 | 2,588.83 | 1,408.99 | 3,094.86 | 15,037.74 | 75.19 | 425.39 | 15,538.32 |
| 3 / 2029-11-10 | 25,761 | 556.43 | 945.60 | 2,531.52 | 4,096.20 | 2,467.70 | 1,343.06 | 2,950.06 | 14,334.14 | 71.67 | 417.01 | 14,822.82 |
| 4 / 2030-11-10 | 25,612 | 555.62 | 938.75 | 2,513.19 | 4,066.55 | 2,449.84 | 1,333.34 | 2,928.70 | 14,230.37 | 71.15 | 422.57 | 14,724.09 |
| 5 / 2031-11-10 | 26,052 | 560.41 | 963.14 | 2,578.49 | 4,172.20 | 2,513.48 | 1,367.98 | 3,004.79 | 14,600.08 | 73.00 | 437.95 | 15,111.03 |
| 6 / 2032-11-10 | 26,798 | 570.87 | 1,009.20 | 2,701.79 | 4,371.72 | 2,633.68 | 1,433.40 | 3,148.48 | 15,298.28 | 76.49 | 458.82 | 15,833.60 |
| 7 / 2033-11-10 | 27,602 | 582.29 | 1,060.26 | 2,838.50 | 4,592.93 | 2,766.95 | 1,505.93 | 3,307.80 | 16,072.38 | 80.36 | 481.18 | 16,633.92 |
| 8 / 2034-11-10 | 28,192 | 593.92 | 1,104.55 | 2,957.06 | 4,784.76 | 2,882.51 | 1,568.83 | 3,445.95 | 16,743.65 | 83.72 | 500.24 | 17,327.61 |
| 9 / 2035-11-10 | 28,512 | 605.78 | 1,139.43 | 3,050.43 | 4,935.85 | 2,973.53 | 1,618.37 | 3,554.76 | 17,272.37 | 86.36 | 514.80 | 17,873.54 |
| 10 / 2036-11-10 | 28,675 | 620.51 | 1,173.76 | 3,142.36 | 5,084.59 | 3,063.14 | 1,667.14 | 3,661.89 | 17,792.88 | 88.96 | 526.66 | 18,408.50 |

### Income, owner cash and operating balance sheet

| P | Home GM | SG&A | Land | Claims | Interest | Pretax | Tax | NI | D&A | Capex | WC investment | Other | Net borrow | Owner cash | NWC | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24.68% | 1,644.04 | 100 | 150 | 104.92 | 2,241.71 | 549.22 | 1,692.49 | 104.12 | 112.13 | (45.14) | 16.02 | (2.63) | 1,710.97 | 12,974.77 | 1,806.27 | 14,513.85 |
| 2 | 24.44% | 1,624.08 | 100 | 250 | 104.76 | 2,002.59 | 490.63 | 1,511.96 | 101.00 | 108.77 | (544.11) | 15.54 | (64.82) | 1,967.95 | 12,430.66 | 1,741.45 | 13,993.04 |
| 3 | 24.30% | 1,576.76 | 100 | 300 | 101.00 | 1,800.15 | 441.04 | 1,359.12 | 96.35 | 100.80 | (720.63) | 14.82 | (87.29) | 1,973.19 | 11,710.03 | 1,654.17 | 13,291.68 |
| 4 | 24.49% | 1,565.34 | 90 | 150 | 95.94 | 1,966.57 | 481.81 | 1,484.76 | 94.23 | 100.12 | (78.00) | 14.72 | (7.14) | 1,535.00 | 11,632.03 | 1,647.03 | 13,234.30 |
| 5 | 24.61% | 1,591.41 | 90 | 50 | 98.82 | 2,158.48 | 528.83 | 1,629.65 | 95.20 | 101.24 | 456.79 | 15.11 | 59.48 | 1,211.19 | 12,088.82 | 1,706.51 | 13,712.24 |
| 6 | 24.18% | 1,667.51 | 85 | — | 102.39 | 2,242.66 | 549.45 | 1,693.21 | 98.17 | 104.50 | 815.56 | 15.83 | 104.26 | 959.74 | 12,904.38 | 1,810.76 | 14,549.97 |
| 7 | 23.70% | 1,767.96 | 85 | — | 108.65 | 2,256.92 | 552.95 | 1,703.97 | 101.47 | 108.12 | 1,068.11 | 16.63 | 135.83 | 748.40 | 13,972.49 | 1,946.59 | 15,641.37 |
| 8 | 23.12% | 1,858.55 | 80 | — | 116.80 | 2,227.87 | 545.83 | 1,682.05 | 103.97 | 112.63 | 929.25 | 17.33 | 118.88 | 845.69 | 14,901.74 | 2,065.47 | 16,596.61 |
| 9 | 22.52% | 1,951.78 | 80 | — | 123.93 | 2,148.03 | 526.27 | 1,621.76 | 107.24 | 116.18 | 1,095.07 | 17.87 | 139.62 | 639.50 | 15,996.82 | 2,205.09 | 17,718.49 |
| 10 | 22.01% | 2,046.18 | 80 | — | 132.31 | 2,079.20 | 509.40 | 1,569.80 | 110.45 | 119.66 | 1,123.09 | 18.41 | 143.21 | 562.30 | 17,119.91 | 2,348.30 | 18,869.20 |

P1 bridge:

`$1,692.49 + $104.12 − $112.13 − (−$45.14) − $16.02 + (−$2.63) = $1,710.97 million`.

### Terminal and valuation

| Terminal line | Amount |
|---|---:|
| Revenue / home GM | $18,868.72 / 21.98% |
| NI / owner cash | $1,604.87 / $1,201.67 |
| Net investment / borrowing | $460.51 / $57.31 |
| NOPAT / invested capital | $1,711.25 / $19,329.71 |
| Reinvestment rate / RONIC / BS return | 26.91% / 9.29% / 8.96% |
| PV explicit / terminal / excess | $8,476.78 / $7,279.69 / $369.90 |
| Equity / per share | **$16,126.37 / $87.03** |

## O5 — Capital restructuring

The representative path contracts sharply in P1, loses ordinary lender support, and restructures in P2. No post-event DCF is assigned to the existing common security.

| P / end | Closings | ASP | Revenue | Home GM | Pretax | NI | D&A | Capex | WC investment | Net borrowing | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 23,775 | 522.97 | 12,865.92 | 14.13% | 6.99 | 5.27 | 83.63 | 38.60 | 489.31 | — | (439.00) | 1,808.90 | 14,979.23 |
| 2 / 2028-11-10 | 17,736 | 474.24 | 8,734.86 | 6.43% | (908.97) | (908.97) | 56.78 | 17.47 | (843.67) | — | (25.99) | 1,808.90 | 14,096.26 |
| 3–10 | Existing common restructured | — | — | — | — | — | — | — | — | — | — | — | — |

P1 bridge:

`$5.27 + $83.63 − $38.60 − $489.31 − $0 + $0 = −$439.00 million`.

Positive operating cash, if any, is assumed trapped for creditors rather than distributable. Excess cash is consumed in the financing break. Discounted owner capital calls produce an **unfloored equity value of −$423.45 million**. Common recovery is **$0**, a judgment supported by the outcome’s missed/accelerated-obligation mechanism but not by a presently filed restructuring plan. The common-equity floor therefore binds at **$0 per share**.

## Partition-rule tests

Priority is O5 restructuring, then O4 claims, then O3 land reset, then O2 active-adult capture; O1 receives the residual if no test has been met by P10. First satisfaction fixes the outcome.

Thresholds:

- O4: rolling three-period qualifying claims cost at least **$654.798 million**.
- O3: any two of rolling three-period land charges at least **$704.525 million**, home GM at or below 21% for two periods, land spending at or below **$3.975 billion**, or owner-cash margin at or below 3% for two periods.
- O2: active-adult share at least 30%, relative-growth flag 1, owner-cash margin at least 8%, and debt/capital at most 20%, all for two consecutive periods from P3 onward.

`Land flags` are charges / two-period GM / spending / two-period owner cash.

### O1 tests

| P | Claims 3P | Land 3P | GM | Spend | OCF margin | Land flags / pass | AA / relative / debt-cap | O2 all / two-period | Assignment |
|---|---:|---:|---:|---:|---:|---|---|---|---|
| 1 | 0 | 100 | 24.68% | 4,400 | 10.80% | 0/0/0/0; 0 | 25% / 0 / 12.45% | 0 / 0 | — |
| 2 | 0 | 200 | 24.43% | 4,200 | 14.71% | 0/0/0/0; 0 | 26% / 0 / 12.45% | 0 / 0 | — |
| 3 | 0 | 290 | 24.65% | 4,400 | 10.04% | 0/0/0/0; 0 | 27% / 0 / 12.45% | 0 / 0 | — |
| 4 | 0 | 280 | 24.89% | 4,600 | 8.10% | 0/0/0/0; 0 | 27% / 0 / 12.45% | 0 / 0 | — |
| 5 | 0 | 270 | 25.00% | 4,800 | 7.64% | 0/0/0/0; 0 | 27% / 0 / 12.45% | 0 / 0 | — |
| 6 | 0 | 265 | 24.45% | 4,900 | 6.30% | 0/0/0/0; 0 | 27% / 0 / 12.45% | 0 / 0 | — |
| 7 | 0 | 260 | 23.85% | 5,000 | 5.72% | 0/0/0/0; 0 | 27% / 0 / 12.45% | 0 / 0 | — |
| 8 | 0 | 250 | 23.28% | 5,100 | 4.96% | 0/0/0/0; 0 | 27% / 0 / 12.45% | 0 / 0 | — |
| 9 | 0 | 245 | 22.67% | 5,200 | 3.99% | 0/0/0/0; 0 | 27% / 0 / 12.45% | 0 / 0 | — |
| 10 | 0 | 240 | 22.06% | 5,300 | 3.46% | 0/0/0/0; 0 | 27% / 0 / 12.45% | 0 / 0 | **O1 residual** |

### O2 tests

| P | Claims 3P | Land 3P | GM | Spend | OCF margin | Land pass | AA / relative / debt-cap | O2 all / two-period | Assignment |
|---|---:|---:|---:|---:|---:|---:|---|---|---|
| 1 | 0 | 90 | 24.99% | 5,600 | 6.95% | 0 | 26% / 0 / 12.45% | 0 / 0 | — |
| 2 | 0 | 175 | 25.57% | 6,000 | 4.97% | 0 | 29% / 1 / 12.45% | 0 / 0 | — |
| 3 | 0 | 260 | 26.52% | 6,200 | 5.20% | 0 | 31% / 1 / 12.45% | 0 / 0 | — |
| 4 | 0 | 250 | 27.37% | 6,000 | 8.11% | 0 | 33% / 1 / 12.45% | 1 / 0 | — |
| 5 | 0 | 245 | 27.97% | 5,800 | 10.81% | 0 | 35% / 1 / 12.45% | 1 / 1 | **O2** |
| 6 | 0 | 240 | 27.99% | 5,600 | 11.52% | 0 | 36% / 1 / 12.45% | 1 / 1 | Locked O2 |
| 7 | 0 | 240 | 27.20% | 5,400 | 9.21% | 0 | 36% / 1 / 12.45% | 1 / 1 | Locked O2 |
| 8 | 0 | 240 | 26.00% | 5,300 | 7.97% | 0 | 36% / 1 / 12.45% | 0 / 0 | Locked O2 |
| 9 | 0 | 240 | 24.09% | 5,300 | 4.79% | 0 | 36% / 1 / 12.45% | 0 / 0 | Locked O2 |
| 10 | 0 | 240 | 22.18% | 5,300 | 3.07% | 0 | 36% / 1 / 12.45% | 0 / 0 | Locked O2 |

### O3 tests

| P | Land charges 3P | GM | Spend | OCF margin | Land flags | Count / pass | Assignment |
|---|---:|---:|---:|---:|---|---|---|
| 1 | 300 | 19.55% | 4,000 | 18.44% | 0/0/0/0 | 0 / 0 | — |
| 2 | 650 | 17.74% | 3,600 | 23.05% | 0/1/1/0 | 2 / 1 | **O3** |
| 3 | 950 | 17.53% | 3,200 | 11.43% | 1/1/1/0 | 3 / 1 | Locked O3 |
| 4 | 870 | 19.30% | 3,300 | 6.11% | 1/1/1/0 | 3 / 1 | Locked O3 |
| 5 | 670 | 21.18% | 3,600 | 4.08% | 0/0/1/0 | 1 / 0 | Locked O3 |
| 6 | 480 | 22.40% | 4,000 | 2.63% | 0/0/0/0 | 0 / 0 | Locked O3 |
| 7 | 350 | 23.20% | 4,400 | 2.81% | 0/0/0/1 | 1 / 0 | Locked O3 |
| 8 | 280 | 23.29% | 4,700 | 2.31% | 0/0/0/1 | 1 / 0 | Locked O3 |
| 9 | 250 | 22.57% | 5,000 | 3.28% | 0/0/0/0 | 0 / 0 | Locked O3 |
| 10 | 240 | 21.85% | 5,300 | 2.19% | 0/0/0/0 | 0 / 0 | Locked O3 |

### O4 tests

| P | Qualifying claims | Claims 3P | O4 pass | Land-test count | Assignment |
|---|---:|---:|---:|---:|---|
| 1 | 150 | 150 | 0 | 0 | — |
| 2 | 250 | 400 | 0 | 0 | — |
| 3 | 300 | 700 | 1 | 0 | **O4** |
| 4 | 150 | 700 | 1 | 0 | Locked O4 |
| 5 | 50 | 500 | 0 | 0 | Locked O4 |
| 6 | — | 200 | 0 | 0 | Locked O4 |
| 7 | — | 50 | 0 | 0 | Locked O4 |
| 8–10 | — | — | 0 | 0 | Locked O4 |

### O5 tests and overlap finding

| P | Restructuring flag | Land charges 3P | GM | Spend | OCF margin | Raw land conditions | Priority assignment |
|---|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | 500 | 14.13% | 3,000 | −3.41% | 1 | — |
| 2 | 1 | 1,200 | 6.43% | 1,500 | −0.30% | 4 | **O5** |
| 3–10 | 1 | Post-event | — | — | — | Not retested | Locked O5 |

**Prominent overlap finding:** O5 also satisfies all four raw land-reset conditions in P2. The partition nevertheless assigns it to O5 because restructuring is tested before O3. No other representative path satisfies a higher-priority outcome before its intended assignment.

## Financing, terminal economics and limitations

For O1–O4, each period’s net borrowing equals `12.4451% × (capex − D&A + WC investment + other reinvestment)`. Negative investment therefore produces debt repayment. Interest is charged on opening debt. Mortgage warehouse financing is separately netted against mortgage loans and its cost stays inside Financial Services expense.

The terminal year grows P10 revenue by 2.5%. Terminal investment is no less than the amount required to constrain incremental return to `r`; the 93% terminal NWC/revenue ratio also keeps balance-sheet return below `r`.

| Outcome | Terminal revenue growth | Reinvestment rate | Incremental return | Balance-sheet return | Relation to `r` |
|---|---:|---:|---:|---:|---|
| O1 | 2.5% | 26.91% | 9.29% | 9.04% | No excess return |
| O2 | 2.5% | 26.91% | 9.29% | 9.15% | No excess return |
| O3 | 2.5% | 26.91% | 9.29% | 8.83% | Below hurdle |
| O4 | 2.5% | 26.91% | 9.29% | 8.96% | Below hurdle |

Key limitations:

- There is no filed November 10 balance sheet or FY2027 guidance.
- Regional revenue is driven from the latest quarterly regional base; management does not guide regional volumes.
- Land-charge, claims and stress timing are representative-path judgments, not company forecasts.
- Filing-style home margin is reconstructed by deducting explicit land charges and modeled financing interest from core home economics. It is not a separately reported forward GAAP measure.
- O5’s zero recovery is a judgment; no present restructuring plan supplies a recovery waterfall.
- The P5-ratio sensitivity is deliberately inconsistent with the conclusion that the current land position is time-boxed; it shows the valuation effect of suppressing the competitive fade.
- No market quotation, consensus estimate, price target or reverse DCF entered any assumption.

No outcome or probability changed. This model stage supplies their initial per-share values, so there is no before-to-after value revision log.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Adaptive through-cycle operation | 49% | **$94.09** |
| O2 | Active-adult share capture | 20% | **$116.14** |
| O3 | High-cost land reset | 24% | **$70.99** |
| O4 | Construction-claims disruption | 5% | **$87.03** |
| O5 | Capital restructuring | 2% | **$0.00** |
| **Weighted** | **Scenario value** | **100%** | **$90.72** |