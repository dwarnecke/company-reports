Constants — `r = 9.5600% = 5.1500%` U.S. Treasury nominal 10-year par yield on 2026-11-13 ([Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 11/13/2026 row, 10-year column) `+ 4.4100%` Damodaran U.S. implied ERP on 2026-11-01, trailing 12-month adjusted payout ([Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Equity Risk Premiums”); valuation date `2026-11-15`; diluted shares `121.0m`; excess assets `$28m`; `L = $12,604m debt-like liabilities / ($12,604m debt + $18,825m common equity − $28m excess assets) = 40.138849%`; schedules are USD millions except per-share amounts and ratios. Sources retrieved 2026-11-15, 02:15–02:24 CST.

# Humana Inc. (NYSE: HUM) — Model stage

`S` denotes a sourced fact, `D` a derived amount, and `J` a judgment. Displayed schedules are rounded to the nearest million; calculations retain decimal precision. The complete rerunnable calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261115T074401Z-6999/workings/03-model-dcf.ps1). The script verifies `7 / 4 = 1.75`, builds discount factors by repeated decimal multiplication, and confirms probabilities sum to `1.000000000`.

No market quotation, consensus estimate, analyst price target, desired value or reverse DCF entered the model.

## Primary evidence

- Humana, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), cover, pp. 3–8, 21, 24, 26–28 and segment note: balance sheet, income statement, D&A, debt, financing capacity and segments.
- Humana, [Q3 2026 detailed earnings release](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), pp. 1–4, 12–13 and schedules S-3–S-10: guidance, adjusted results, segment results and membership.
- Humana, [Q3 2026 prepared remarks](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm), pp. 1–4: 2027 bids, 2028 margin commitment, CenterWell operating evidence and cost trend.
- Humana, [Form 10-Q for June 30, 2026](https://www.sec.gov/Archives/edgar/data/49071/000004907126000050/hum-20260630.htm), p. 8: six-month D&A and capital expenditure inputs used to isolate Q3.
- Humana, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), statements pp. 65–70 and segment/debt notes; [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/49071/000004907124000012/hum-20231231.htm), statements pp. 69–74: five-year margins and reinvestment history.
- CMS, [National Health Expenditure Projections 2025–2034](https://www.cms.gov/files/document/nhe-projections-infographic.pdf), p. 1: 5.4% NHE, 4.1% GDP and 7.7% Medicare projected annual growth.
- Humana, [Q2 2026 earnings-call transcript](https://humana.gcs-web.com/static-files/d10ba81b-24f4-4855-bc93-1f1a104daac2), pp. 6 and 11–12, and [Q3 transcript](https://humana.gcs-web.com/static-files/ee1da3f7-c7e5-476b-9d8b-ba70be06e5e9), pp. 3, 7–8 and 15–16: approximately 600,000 members in exited plans, early retention and sales, and 2027 medical/drug trend.
- Humana, [2027 product announcement](https://policy.humana.com/news-and-resources/news-press/2026/humana-maintains-affordable-medicare-advantage-plans-and-expands), product-footprint section: approximately 2,600 counties and more than 80% county coverage.

## Construction and financing

Period 1 runs from November 15, 2026 through November 15, 2027. It is constructed as 46/365 of the remaining FY2026 run rate plus 319/365 of each outcome’s FY2027 path. Period 2 similarly blends FY2027 and FY2028; periods 3–10 use explicit segment growth.

Consolidated revenue equals:

`Insurance revenue + CenterWell total revenue − CenterWell intersegment revenue`

This follows Humana’s segment presentation. Q3 reported $39.083 billion Insurance revenue, $7.157 billion CenterWell revenue and $(5.085) billion of eliminations. [Humana Q3 release](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), schedule S-7.

The operating balance sheet starts at `$31,401m D`: `$12,504m` debt captions plus the `$100m` FHLB advance classified in accrued liabilities, plus `$18,825m` common equity, less `$28m` separately valued excess cash. Humana’s differently defined covenant debt-to-capital ratio was 40.9%; it had `$5.0bn` undrawn revolver capacity, a 60% maximum covenant, and `$1.5bn` of undrawn P-Caps. [Humana Q3 10-Q](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), pp. 26–28.

For O1–O4:

`net borrowing = 40.138849% × (capex − D&A + WC investment + other reinvestment)`

For O5, new borrowing is zero because loss of ordinary funding access is part of the outcome mechanism. Existing maturities are assumed refinanced without changing net debt in O1–O4. Interest is charged on opening debt.

The owner-cash bridge is:

`NI attributable to common + D&A − capex − WC investment − other reinvestment + net borrowing`

SBC remains an expense inside operating margins and is not added back. Acquisitions, dividends and buybacks are not separate forecast flows. Normalized equity-method losses equal 0.03% of revenue; forecast NCI is zero because the latest attributable difference was immaterial.

The September 30 balance sheet is the latest published balance sheet. Cash generated or spent from October 1 through November 15 is not counted as a future receipt or added to excess cash. In the absence of a valuation-date balance sheet, it is assumed to remain within operating and regulated liquidity requirements; this is a limitation. Gross Gentiva proceeds are not added because they replace an asset already represented in the opening balance sheet, and Research did not classify that investment as an excess asset. Adding the gross proceeds would double count it.

The estimated `$1.4m` annual income on the `$28m` excess cash is removed from unallocated income because the cash is valued separately.

## Period-1 comparison

“Margin” is normalized net-income-attributable-to-common margin. The guidance comparison of 0.718% is derived from adjusted EPS of at least `$9.50 × 121m shares / $160bn revenue`; Humana did not explicitly guide to this margin.

The Q3 annualized run rate uses adjusted revenue of `$41.158bn × 4 = $164.632bn`, adjusted loss of `$0.70 × 121.828m shares`, Q3 net capex of `(390 − 253) × 4 = $548m`, and cash-flow D&A of `(569 − 382) × 4 = $748m D`. The 19.7% quarterly tax rate is GAAP because Humana does not publish a normalized quarterly tax rate.

| Outcome | Line | FY2026 guidance/comparator S or D | Latest-quarter annualized run rate D | Period-1 target or signed condition | Period-1 model J/D |
|---|---|---:|---:|---|---:|
| O1 | Revenue | ≥160,000 | 164,632 | Approved 2027 products; no quantified P1 target | **165,643** |
| O1 | NI margin | 0.718% D | (0.207)% | ≥3% individual-MA pretax margin is a 2028 target, not P1 | **0.947%** |
| O1 | Capex | ≈650 | 548 | BlackRock structure funds future clinic growth; amount not quantified | **745** |
| O1 | D&A | Not guided | 748 | None | **795** |
| O1 | Tax | 25.5% | 19.7% GAAP | None | **25.5%** |
| O2 | Revenue | ≥160,000 | 164,632 | Approved 2027 products; no quantified P1 target | **161,351** |
| O2 | NI margin | 0.718% D | (0.207)% | ≥3% individual-MA pretax margin in 2028 | **0.401%** |
| O2 | Capex | ≈650 | 548 | No quantified P1 target | **645** |
| O2 | D&A | Not guided | 748 | None | **758** |
| O2 | Tax | 25.5% | 19.7% GAAP | None | **25.5%** |
| O3 | Revenue | ≥160,000 | 164,632 | Approximately 600,000 members exposed to plan exits; no revenue target | **151,776** |
| O3 | NI margin | 0.718% D | (0.207)% | Selective-margin recovery; no quantified P1 target | **0.135%** |
| O3 | Capex | ≈650 | 548 | No quantified P1 target | **486** |
| O3 | D&A | Not guided | 748 | None | **698** |
| O3 | Tax | 25.5% | 19.7% GAAP | None | **25.5%** |
| O4 | Revenue | ≥160,000 | 164,632 | No quantified P1 target | **162,885** |
| O4 | NI margin | 0.718% D | (0.207)% | 2027 bids assume 8%–9% aggregate and 14%–15% Part D trend | **(0.677)%** |
| O4 | Capex | ≈650 | 548 | No quantified P1 target | **570** |
| O4 | D&A | Not guided | 748 | None | **749** |
| O4 | Tax | 25.5% | 19.7% GAAP | No current tax benefit recognized on modeled loss | **0.0%** |
| O5 | Revenue | ≥160,000 | 164,632 | Intervention outcome; no management target | **143,219** |
| O5 | NI margin | 0.718% D | (0.207)% | Intervention outcome | **(3.270)%** |
| O5 | Capex | ≈650 | 548 | Emergency preservation spending | **286** |
| O5 | D&A | Not guided | 748 | None | **602** |
| O5 | Tax | 25.5% | 19.7% GAAP | No current tax benefit recognized | **0.0%** |

### Required variance explanations

- O1 revenue is 3.5% above the FY2026 guidance floor because P1 contains 10.5 months of the care-flywheel FY2027 path, including retention and CenterWell growth; it is only 0.6% above the Q3 annualized run rate.
- O5 revenue is 13.0% below the Q3 run rate because capital intervention is defined by sharp plan exits and regulatory or creditor constraints.
- Margin differences are larger than 10% because Q3’s normalized loss is seasonally weak and each outcome deliberately models a different underwriting mechanism. O1 begins recovery; O2 remains in transition; O3 absorbs exits; O4 records another pricing miss; O5 records severe operating impairment.
- O1 capex is 14.6% above guidance and 35.9% above the Q3 run rate because clinic and care-delivery expansion continues. O2 capex is close to guidance but 17.7% above Q3 because the annual period includes 2027 investment. O3 is 25.2% below guidance and 11.3% below the run rate because contraction curtails expansion. O4 is 12.3% below guidance because capital is preserved. O5 cuts capex by more than half.
- O5 D&A is 19.5% below the quarterly run rate after asset sales, impairment and reduced investment.
- O1–O3 use management’s 25.5% full-year rate rather than Q3’s 19.7%, which Humana attributes partly to period-specific tax items. O4–O5 recognize no immediate tax benefit on losses; recoverability during prolonged stress is not established.

## Assumption register

| Assumption | Definition and units | Outcomes and value | Evidence | Uncertainty |
|---|---|---|---|---|
| FY2026 anchors | Segment revenue, USDm | Insurance 155,000; CenterWell 25,000; 80% CenterWell internal; consolidated 160,000 | Q3 guidance, release p. 13 | Guidance is a floor and includes investment income |
| Insurance drivers | Calendar-year revenue growth | O1: +3.5% FY27, +6.0% FY28, 4.0% P10; O2: +0.5%, +3.5%, 3.3%; O3: −6.4%, +0.5%, 3.0%; O4: +1.7%, +0.5%, 3.0%; O5: −12.5%, −10.5% | Approved 2027 products, exits and bid evidence | Retention and risk mix were incomplete at valuation date |
| CenterWell drivers | Total segment-revenue growth | O1: +15%, +18%, 5% P10; O2: +10%, +12%, 4.5%; O3: +5%, +6%, 4%; O4: +8%, +6%, 4%; O5: −6%, −2% | 30% patient growth and 18% pharmacy growth; Q3 remarks pp. 2–4 | Most revenue is internal; mature-clinic returns undisclosed |
| Internal revenue | CenterWell intersegment share | O1 79% FY27 → 71% P10; O2 79% → 73.5%; O3 79% → 74%; O4 79% → 75%; O5 78% → 77% | 2025 share 78.6%; 9M2026 75.6% D | External mix may not improve as modeled |
| Insurance margin | Segment operating income/revenue | O1 1.3% P1, 3.7% peak, 3.2% P10; O2 0.6%, 2.8%, 2.55%; O3 0.3%, 2.7%, 2.45%; O4 −0.5% → 1.99%; O5 −2.5%, then −4.0% | 2028 ≥3% individual-MA target and historical consolidated margins | Individual-MA target is not identical to segment margin |
| CenterWell margin | Segment operating income/total segment revenue | O1 5.0% P1, 7.2% peak, 5.8% P10; O2 4.8%, 6.0%, 5.5%; O3 4.5%, 5.5%, 5.0%; O4 4.2% → 4.8%; O5 2.0% → 0% | 2025 margin 5.96%; Q3 2026 margin 3.40% D | Clinic cohort capital and transfer pricing are undisclosed |
| Unallocated cost | Revenue ratio | 0.30% O1–O3; 0.35% O4; 0.50%–0.60% O5, plus excess-cash income removal | 2025 unallocated operating loss and Q3 segment reconciliation | Includes normalized corporate costs |
| Tax | Positive pretax income | 25.5%; losses receive no current benefit | FY2026 guidance and Q3 tax note | Deferred-tax realization in stress is uncertain |
| Equity-method losses | Revenue ratio after tax | 0.03%; NCI zero | 9M2026 equity loss $52m; attributable NCI difference $4m | Investments may be sold or restructured |
| D&A | Revenue ratio | P1/P10: O1 0.48%/0.51%; O2 0.47%/0.50%; O3–O4 0.46%/0.50%; O5 0.42%/0.38% | 2021–2025 range 0.635%–0.910%; Q3 cash-flow run rate | Older acquired assets and impairments lower current ratio |
| Capex | Revenue ratio | P1/P10: O1 0.45%/0.51%; O2 0.40%/0.50%; O3 0.32%/0.50%; O4 0.35%/0.50%; O5 0.20%/0.15% | 2021–2025 range 0.421%–1.616%; 2026 guidance 0.406% | Acquisitions are excluded by policy |
| Working capital | Investment/revenue | O1 0.20%; O2 0.15%; O3 −0.30% P1, fading to 0.10%; O4 0.35% fading to 0.20%; O5 −0.50% | Five-year range −0.650% to +1.386%; TTM release was abnormal | Claims timing creates substantial volatility |
| Other reinvestment | Regulatory capital, technology and operating investment | O1 0.30% through P9; O2 0.20%; O3 0.10%; O4 0.25%; O5 0.10%; P10 residual set by terminal return | Insurance growth requires capital; BlackRock funds part of clinic growth | Regulatory capital fungibility is limited |
| Interest rate | Opening-debt charge | O1–O4: 6.50%, 6.25%, 6.00%, 5.80%, 5.70%, then 5.60%; O5 7.5%, then 9.0% | 9M2026 interest $607m; debt coupons and revolver spread in debt note | Future benchmark rates and ratings |
| Financing share | Debt/net investment | 40.138849% O1–O4; zero O5 | Opening operating balance sheet and available facilities | O4 remains financeable by outcome definition |
| Terminal growth | Nominal perpetual growth | 3.0% | Below CMS’s 4.1% GDP and 5.4% NHE projection through 2034 | CMS projection does not extend through perpetuity |
| Terminal return | Return on new capital | Reinvestment/NOPAT = 31.381%; `3% / 31.381% = 9.56%` | Policy constraint | No enterprise-wide perpetual moat assumed |
| Shares | Diluted shares | 121.0m constant | FY2026 management guidance | No buyback accretion |
| O5 recovery | Common recovery after intervention | Zero J at end P2 | Claims, operating liabilities and debt rank ahead of common | Strategic sale could produce a positive recovery, but none is established |

## O1 — Care flywheel, 18%

The representative path combines retention, final 2028 Stars, CenterWell growth and measurable care-delivery savings. Insurance margin reaches 3.7% before fading; CenterWell reaches 7.2% before fading. Value is **$567.19/share**, or **$501.58** with net borrowing set to zero.

Period-1 owner-cash bridge, rounded:

`1,569 NI + 795 D&A − 745 capex − 331 WC − 497 other + 312 borrowing = 1,103`

### Operating schedule

| End date | Insurance rev. | CenterWell rev. | Eliminations | Revenue | Insurance OI | CenterWell OI | Corporate | Operating income | Interest | Pretax | Tax | Equity loss | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 159,741 | 28,277 | (22,376) | 165,643 | 2,077 | 1,414 | (498) | 2,992 | 819 | 2,173 | 554 | 50 | 1,569 |
| 2028-11-15 | 168,837 | 33,273 | (25,703) | 176,407 | 4,727 | 2,163 | (531) | 6,360 | 807 | 5,552 | 1,416 | 53 | 4,083 |
| 2029-11-15 | 178,968 | 38,264 | (29,272) | 187,960 | 6,443 | 2,678 | (565) | 8,556 | 796 | 7,760 | 1,979 | 56 | 5,725 |
| 2030-11-15 | 189,706 | 42,855 | (32,356) | 200,205 | 7,019 | 3,086 | (602) | 9,503 | 792 | 8,710 | 2,221 | 60 | 6,429 |
| 2031-11-15 | 200,140 | 47,141 | (35,120) | 212,160 | 7,405 | 3,394 | (638) | 10,161 | 803 | 9,359 | 2,386 | 64 | 6,909 |
| 2032-11-15 | 210,147 | 51,384 | (37,767) | 223,763 | 7,565 | 3,545 | (673) | 10,438 | 813 | 9,625 | 2,454 | 67 | 7,104 |
| 2033-11-15 | 220,023 | 55,494 | (40,233) | 235,284 | 7,701 | 3,663 | (707) | 10,656 | 838 | 9,818 | 2,504 | 71 | 7,244 |
| 2034-11-15 | 229,924 | 59,379 | (42,753) | 246,551 | 7,817 | 3,741 | (741) | 10,817 | 864 | 9,953 | 2,538 | 74 | 7,341 |
| 2035-11-15 | 239,581 | 62,942 | (45,003) | 257,520 | 7,906 | 3,776 | (774) | 10,909 | 892 | 10,017 | 2,554 | 77 | 7,385 |
| 2036-11-15 | 249,165 | 66,089 | (46,923) | 268,330 | 7,973 | 3,833 | (806) | 11,000 | 921 | 10,079 | 2,570 | 80 | 7,428 |

### Owner cash and operating balance sheet

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending debt | Ending invested capital | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 795 | 745 | 331 | 497 | 779 | 312 | 1,103 | 12,916 | 32,180 | 0.91274 | 1,007 |
| 2 | 882 | 882 | 353 | 529 | 882 | 354 | 3,555 | 13,271 | 33,062 | 0.83310 | 2,962 |
| 3 | 977 | 1,015 | 376 | 564 | 977 | 392 | 5,140 | 13,663 | 34,039 | 0.76040 | 3,908 |
| 4 | 1,081 | 1,121 | 400 | 601 | 1,041 | 418 | 5,806 | 14,081 | 35,080 | 0.69405 | 4,030 |
| 5 | 1,167 | 1,188 | 424 | 636 | 1,082 | 434 | 6,261 | 14,515 | 36,162 | 0.63349 | 3,966 |
| 6 | 1,231 | 1,231 | 448 | 671 | 1,119 | 449 | 6,434 | 14,964 | 37,281 | 0.57821 | 3,720 |
| 7 | 1,271 | 1,271 | 471 | 706 | 1,176 | 472 | 6,540 | 15,436 | 38,457 | 0.52776 | 3,451 |
| 8 | 1,307 | 1,307 | 493 | 740 | 1,233 | 495 | 6,603 | 15,931 | 39,690 | 0.48171 | 3,181 |
| 9 | 1,339 | 1,339 | 515 | 773 | 1,288 | 517 | 6,614 | 16,448 | 40,978 | 0.43968 | 2,908 |
| 10 | 1,368 | 1,368 | 537 | 2,035 | 2,572 | 1,032 | 5,889 | 17,480 | 43,549 | 0.40131 | 2,363 |

Terminal: revenue `$268,330m`; operating margin `4.099%`; NI margin `2.768%`; D&A `$1,368m`; capex `$1,368m`; WC investment `$537m`; other reinvestment `$2,035m`; total net investment `$2,572m`. Reinvestment/NOPAT is `31.381%`, formula RONIC `9.560%`, and the P9–P10 balance-sheet incremental return is `2.645%`.

Valuation: explicit PV `$31,496m` + terminal PV `$37,106m` + excess assets `$28m` = `$68,630m`, or **$567.19/share**. Rate sensitivity is `$670.88` at 8.56% and `$490.67` at 10.56%. Holding P5 pre-fade ratios and growth through P10 produces `$756.52`.

## O2 — Bid recovery, 44%

Filed pricing, operating efficiencies and 2028 Stars restore underwriting without requiring exceptional CenterWell economics. Insurance margin peaks at 2.8%; CenterWell peaks at 6.0%. Value is **$378.98/share**, or **$334.08** without net borrowing.

Period-1 bridge:

`648 NI + 758 D&A − 645 capex − 242 WC − 323 other + 181 borrowing = 377`

### Operating schedule

| End date | Insurance rev. | CenterWell rev. | Eliminations | Revenue | Insurance OI | CenterWell OI | Corporate | Operating income | Interest | Pretax | Tax | Equity loss | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 155,677 | 27,185 | (21,511) | 161,351 | 934 | 1,305 | (485) | 1,753 | 819 | 934 | 238 | 48 | 648 |
| 2028-11-15 | 160,540 | 30,384 | (23,739) | 167,185 | 3,692 | 1,671 | (503) | 4,861 | 799 | 4,061 | 1,036 | 50 | 2,976 |
| 2029-11-15 | 167,764 | 33,423 | (25,902) | 175,284 | 4,530 | 1,939 | (527) | 5,941 | 779 | 5,162 | 1,316 | 53 | 3,793 |
| 2030-11-15 | 175,314 | 36,431 | (27,979) | 183,766 | 4,909 | 2,186 | (553) | 6,542 | 766 | 5,776 | 1,473 | 55 | 4,248 |
| 2031-11-15 | 182,326 | 39,345 | (29,981) | 191,690 | 5,105 | 2,361 | (577) | 6,889 | 767 | 6,122 | 1,561 | 58 | 4,504 |
| 2032-11-15 | 189,255 | 42,099 | (31,827) | 199,527 | 5,205 | 2,484 | (600) | 7,088 | 768 | 6,320 | 1,612 | 60 | 4,649 |
| 2033-11-15 | 196,068 | 44,625 | (33,469) | 207,224 | 5,294 | 2,588 | (623) | 7,259 | 784 | 6,475 | 1,651 | 62 | 4,762 |
| 2034-11-15 | 202,930 | 47,079 | (35,074) | 214,935 | 5,378 | 2,684 | (646) | 7,415 | 800 | 6,615 | 1,687 | 64 | 4,864 |
| 2035-11-15 | 209,830 | 49,433 | (36,581) | 222,683 | 5,456 | 2,768 | (669) | 7,554 | 817 | 6,737 | 1,718 | 67 | 4,952 |
| 2036-11-15 | 216,754 | 51,658 | (37,969) | 230,444 | 5,527 | 2,841 | (693) | 7,676 | 835 | 6,841 | 1,744 | 69 | 5,027 |

### Owner cash and operating balance sheet

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending debt | Ending invested capital | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 758 | 645 | 242 | 323 | 452 | 181 | 377 | 12,785 | 31,853 | 0.91274 | 344 |
| 2 | 802 | 719 | 251 | 334 | 502 | 201 | 2,675 | 12,987 | 32,354 | 0.83310 | 2,229 |
| 3 | 859 | 806 | 263 | 351 | 561 | 225 | 3,457 | 13,212 | 32,915 | 0.76040 | 2,629 |
| 4 | 919 | 882 | 276 | 368 | 606 | 243 | 3,885 | 13,455 | 33,522 | 0.69405 | 2,696 |
| 5 | 958 | 939 | 288 | 383 | 652 | 262 | 4,114 | 13,717 | 34,173 | 0.63349 | 2,606 |
| 6 | 998 | 998 | 299 | 399 | 698 | 280 | 4,231 | 13,997 | 34,872 | 0.57821 | 2,446 |
| 7 | 1,036 | 1,036 | 311 | 414 | 725 | 291 | 4,328 | 14,288 | 35,597 | 0.52776 | 2,284 |
| 8 | 1,075 | 1,075 | 322 | 430 | 752 | 302 | 4,413 | 14,590 | 36,349 | 0.48171 | 2,126 |
| 9 | 1,113 | 1,113 | 334 | 445 | 779 | 313 | 4,486 | 14,903 | 37,129 | 0.43968 | 1,972 |
| 10 | 1,152 | 1,152 | 346 | 1,449 | 1,794 | 720 | 3,953 | 15,623 | 38,923 | 0.40131 | 1,586 |

Terminal: revenue `$230,444m`; operating margin `3.331%`; NI margin `2.182%`; D&A/capex `$1,152m`; WC `$346m`; other reinvestment `$1,449m`; net investment `$1,794m`. Reinvestment/NOPAT is `31.381%`; formula RONIC `9.560%`; balance-sheet incremental return `5.035%`.

Valuation: explicit PV `$20,919m` + terminal PV `$24,910m` + `$28m` excess = `$45,857m`, or **$378.98/share**. Sensitivities: `$448.54` at 8.56%, `$327.65` at 10.56%, and `$471.91` with P5 ratios held through P10.

## O3 — Profitable retreat, 22%

Plan exits and benefit reductions initially contract Insurance, release working capital and repay debt. A smaller retained book recovers margin without restructuring. Value is **$287.47/share**, or **$257.99** without net borrowing.

Period-1 bridge:

`206 NI + 698 D&A − 486 capex − (−455 WC) − 152 other − 207 net repayment = 515`

### Operating schedule

| End date | Insurance rev. | CenterWell rev. | Eliminations | Revenue | Insurance OI | CenterWell OI | Corporate | Operating income | Interest | Pretax | Tax | Equity loss | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 146,330 | 26,092 | (20,647) | 151,776 | 439 | 1,174 | (457) | 1,156 | 819 | 337 | 86 | 46 | 206 |
| 2028-11-15 | 145,714 | 27,627 | (21,585) | 151,756 | 2,623 | 1,381 | (457) | 3,547 | 775 | 2,773 | 707 | 46 | 2,020 |
| 2029-11-15 | 147,171 | 29,008 | (22,568) | 153,611 | 3,385 | 1,537 | (462) | 4,460 | 739 | 3,721 | 949 | 46 | 2,726 |
| 2030-11-15 | 149,379 | 30,458 | (23,544) | 156,293 | 3,884 | 1,675 | (470) | 5,089 | 713 | 4,376 | 1,116 | 47 | 3,213 |
| 2031-11-15 | 152,366 | 31,981 | (24,562) | 159,786 | 4,114 | 1,759 | (481) | 5,392 | 702 | 4,690 | 1,196 | 48 | 3,446 |
| 2032-11-15 | 156,175 | 33,420 | (25,500) | 164,096 | 4,139 | 1,805 | (494) | 5,450 | 693 | 4,756 | 1,213 | 49 | 3,494 |
| 2033-11-15 | 160,548 | 34,924 | (26,473) | 169,000 | 4,174 | 1,851 | (508) | 5,517 | 698 | 4,819 | 1,229 | 51 | 3,539 |
| 2034-11-15 | 165,365 | 36,321 | (27,314) | 174,372 | 4,217 | 1,889 | (525) | 5,581 | 703 | 4,878 | 1,244 | 52 | 3,582 |
| 2035-11-15 | 170,326 | 37,774 | (28,179) | 179,920 | 4,258 | 1,926 | (541) | 5,643 | 709 | 4,934 | 1,258 | 54 | 3,622 |
| 2036-11-15 | 175,435 | 39,285 | (29,071) | 185,650 | 4,298 | 1,964 | (558) | 5,704 | 717 | 4,987 | 1,272 | 56 | 3,660 |

### Owner cash and operating balance sheet

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending debt | Ending invested capital | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 698 | 486 | (455) | 152 | (516) | (207) | 515 | 12,397 | 30,885 | 0.91274 | 470 |
| 2 | 713 | 501 | (152) | 152 | (212) | (85) | 2,147 | 12,312 | 30,673 | 0.83310 | 1,789 |
| 3 | 737 | 538 | 0 | 154 | (46) | (18) | 2,754 | 12,293 | 30,626 | 0.76040 | 2,094 |
| 4 | 766 | 594 | 78 | 156 | 63 | 25 | 3,176 | 12,318 | 30,689 | 0.69405 | 2,204 |
| 5 | 799 | 639 | 160 | 160 | 160 | 64 | 3,350 | 12,382 | 30,849 | 0.63349 | 2,122 |
| 6 | 820 | 689 | 164 | 164 | 197 | 79 | 3,376 | 12,461 | 31,046 | 0.57821 | 1,952 |
| 7 | 845 | 744 | 169 | 169 | 237 | 95 | 3,398 | 12,556 | 31,282 | 0.52776 | 1,793 |
| 8 | 872 | 802 | 174 | 174 | 279 | 112 | 3,415 | 12,668 | 31,561 | 0.48171 | 1,645 |
| 9 | 900 | 864 | 180 | 180 | 324 | 130 | 3,428 | 12,798 | 31,885 | 0.43968 | 1,507 |
| 10 | 928 | 928 | 186 | 1,148 | 1,334 | 535 | 2,862 | 13,334 | 33,219 | 0.40131 | 1,148 |

Terminal: revenue `$185,650m`; operating margin `3.072%`; NI margin `1.971%`; D&A/capex `$928m`; WC `$186m`; other reinvestment `$1,148m`; net investment `$1,334m`. Formula RONIC is `9.560%`; balance-sheet incremental return is `3.386%`.

Valuation: explicit PV `$16,725m` + terminal PV `$18,031m` + excess `$28m` = `$34,784m`, or **$287.47/share**. Sensitivities are `$338.36`, `$249.81` and `$352.88` for −100 bp, +100 bp and pre-fade ratios, respectively.

## O4 — Claims outrun bids, 13%

Medical and pharmacy costs repeatedly exceed bids. Humana remains compliant and financeable but must replenish operating capital; owner cash is negative through P3. Insurance margin only reaches 1.99% in P10. Value is **$150.65/share**, or **$119.25** without net borrowing.

Period-1 bridge:

`(1,103) NI + 749 D&A − 570 capex − 570 WC − 407 other + 320 borrowing = (1,581)`

### Operating schedule

| End date | Insurance rev. | CenterWell rev. | Eliminations | Revenue | Insurance OI | CenterWell OI | Corporate | Operating income | Interest | Pretax | Tax | Equity loss | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 157,303 | 26,748 | (21,166) | 162,885 | (787) | 1,123 | (572) | (235) | 819 | (1,054) | 0 | 49 | (1,103) |
| 2028-11-15 | 158,324 | 28,416 | (22,201) | 164,538 | 0 | 1,222 | (577) | 645 | 808 | (163) | 0 | 49 | (213) |
| 2029-11-15 | 159,907 | 29,552 | (23,051) | 166,409 | 640 | 1,300 | (584) | 1,356 | 793 | 563 | 144 | 50 | 370 |
| 2030-11-15 | 161,506 | 30,735 | (23,819) | 168,421 | 1,292 | 1,383 | (591) | 2,084 | 783 | 1,301 | 332 | 51 | 919 |
| 2031-11-15 | 163,929 | 31,964 | (24,612) | 171,280 | 1,967 | 1,470 | (601) | 2,837 | 784 | 2,052 | 523 | 51 | 1,478 |
| 2032-11-15 | 167,207 | 33,243 | (25,431) | 175,019 | 2,508 | 1,562 | (614) | 3,456 | 785 | 2,671 | 681 | 53 | 1,938 |
| 2033-11-15 | 171,388 | 34,572 | (26,275) | 179,685 | 2,914 | 1,659 | (630) | 3,943 | 800 | 3,142 | 801 | 54 | 2,287 |
| 2034-11-15 | 176,186 | 35,955 | (27,218) | 184,923 | 3,348 | 1,726 | (649) | 4,425 | 817 | 3,608 | 920 | 55 | 2,633 |
| 2035-11-15 | 181,472 | 37,393 | (28,157) | 190,708 | 3,629 | 1,795 | (669) | 4,755 | 834 | 3,922 | 1,000 | 57 | 2,864 |
| 2036-11-15 | 186,916 | 38,889 | (29,167) | 196,638 | 3,720 | 1,867 | (690) | 4,897 | 852 | 4,045 | 1,031 | 59 | 2,954 |

### Owner cash and operating balance sheet

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending debt | Ending invested capital | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 749 | 570 | 570 | 407 | 798 | 320 | (1,581) | 12,924 | 32,199 | 0.91274 | (1,443) |
| 2 | 773 | 592 | 494 | 411 | 724 | 291 | (646) | 13,215 | 32,923 | 0.83310 | (538) |
| 3 | 799 | 616 | 466 | 416 | 699 | 281 | (49) | 13,495 | 33,622 | 0.76040 | (37) |
| 4 | 825 | 640 | 421 | 421 | 657 | 264 | 526 | 13,759 | 34,279 | 0.69405 | 365 |
| 5 | 856 | 685 | 394 | 428 | 651 | 261 | 1,088 | 14,020 | 34,930 | 0.63349 | 689 |
| 6 | 875 | 735 | 385 | 438 | 683 | 274 | 1,529 | 14,294 | 35,612 | 0.57821 | 884 |
| 7 | 898 | 791 | 377 | 449 | 719 | 288 | 1,857 | 14,583 | 36,331 | 0.52776 | 980 |
| 8 | 925 | 851 | 370 | 462 | 758 | 304 | 2,179 | 14,887 | 37,089 | 0.48171 | 1,049 |
| 9 | 954 | 915 | 381 | 477 | 820 | 329 | 2,374 | 15,216 | 37,909 | 0.43968 | 1,044 |
| 10 | 983 | 983 | 393 | 751 | 1,145 | 459 | 2,269 | 15,676 | 39,054 | 0.40131 | 911 |

Terminal: revenue `$196,638m`; operating margin `2.490%`; NI margin `1.502%`; D&A/capex `$983m`; WC `$393m`; other reinvestment `$751m`; net investment `$1,145m`. Formula RONIC is `9.560%`; balance-sheet incremental return is `9.191%`, below `r`.

Valuation: explicit PV `$3,904m` + terminal PV `$14,296m` + excess `$28m` = `$18,228m`, or **$150.65/share**. Sensitivities are `$188.54` at 8.56% and `$123.13` at 10.56%. The pre-fade value is lower, `$85.40`, because holding P5 ratios prevents the later partial margin recovery embedded in the representative path.

## O5 — Capital intervention, 3%

This outcome is valued on its intervention mechanism, not a going-concern terminal value. New borrowing is unavailable, owners fund the operating shortfalls, and regulatory or creditor intervention occurs at the end of P2. Common recovery is **zero J**. The unfloored value is **$(70.15)/share**; the reported value is **$0**.

Period-1 bridge:

`(4,684) NI + 602 D&A − 286 capex − (−716 WC) − 143 other + 0 borrowing = (3,796)`

### Pre-event schedule

| End date | Insurance rev. | CenterWell rev. | Eliminations | Revenue | Insurance OI | CenterWell OI | Corporate | Operating income | Interest | Pretax | Tax | Equity loss | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 138,067 | 23,689 | (18,537) | 143,219 | (3,452) | 474 | (718) | (3,695) | 945 | (4,641) | 0 | 43 | (4,684) |
| 2028-11-15 | 123,179 | 23,089 | (17,809) | 128,460 | (4,927) | 0 | (772) | (5,699) | 1,134 | (6,834) | 0 | 39 | (6,872) |

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Ending debt | Ending invested capital | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 602 | 286 | (716) | 143 | (888) | 0 | (3,796) | 12,604 | 30,513 | 0.91274 | (3,465) |
| 2 | 488 | 193 | (642) | 128 | (809) | 0 | (6,063) | 12,604 | 29,704 | 0.83310 | (5,051) |

Explicit PV is `$(8,516)m`; adding `$28m` excess assets and zero recovery gives unfloored equity of `$(8,488)m`, or `$(70.15)/share`. The common-equity floor binds, so the outcome value and all rate/no-borrowing sensitivities are **$0**.

## Valuation summary and terminal sensitivity

Terminal value for O1–O4 is:

`TV at P10 = owner cash P10 × (1 + 3.0%) / (9.56% − 3.0%)`

The pre-fade sensitivity holds each outcome’s P5 segment growth, margins and reinvestment ratios through P10. It is a sensitivity, not an alternate probability-weighted outcome.

| Outcome | Base value/share | Net borrowing zero | `r − 100 bp` | `r + 100 bp` | P5 ratios held |
|---|---:|---:|---:|---:|---:|
| O1 Care flywheel | **567.19** | 501.58 | 670.88 | 490.67 | 756.52 |
| O2 Bid recovery | **378.98** | 334.08 | 448.54 | 327.65 | 471.91 |
| O3 Profitable retreat | **287.47** | 257.99 | 338.36 | 249.81 | 352.88 |
| O4 Claims outrun bids | **150.65** | 119.25 | 188.54 | 123.13 | 85.40 |
| O5 Capital intervention | **0.00** | 0.00 | 0.00 | 0.00 | n/a |
| **Probability-weighted scenario value** | **351.67** | **309.54** | **417.07** | **303.45** | **432.55** |

The weighted value is a scenario value, not a statistical expectation. Terminal value supplies approximately 54%–79% of operating-case equity value, making the terminal reinvestment and return discipline material. No named moat is used to support returns above `r`: formula terminal RONIC equals `r`, while each balance-sheet incremental return is at or below it.

No new evidence contradicted or changed the Weigh outcomes or probabilities. This stage assigns their first per-share values; there is therefore no before-to-after change log.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Care flywheel | 18% | **$567.19** |
| O2 | Bid recovery | 44% | **$378.98** |
| O3 | Profitable retreat | 22% | **$287.47** |
| O4 | Claims outrun bids | 13% | **$150.65** |
| O5 | Capital intervention | 3% | **$0.00** |