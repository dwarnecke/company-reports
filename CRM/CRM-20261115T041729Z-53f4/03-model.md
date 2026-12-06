Constants — `r = 9.56% = 5.15%` [U.S. Treasury nominal 10-year par yield, 2026-11-13](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) `+ 4.41%` [Damodaran implied U.S. ERP, trailing-12-month adjusted payout, 2026-11-01](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); valuation date `2026-11-14`; diluted shares `789.64 million`; valuation-date excess assets `$11,627 million`; `L = $39,288 million debt / $60,939 million invested capital = 64.4710%`; all schedules are USD millions except per-share values.

# Salesforce (CRM) — Model

The probability-weighted scenario value is **$204.37 per share**. The outcome probabilities remain exactly those established in Weigh; valuation results did not feed back into them.

`F` denotes a sourced fact, `D` a derived amount, and `J` a judgment. All linked evidence was retrieved on 2026-11-14 at approximately 22:55 CST.

## Primary evidence

| Source | Precise locator and use | Retrieved |
|---|---|---:|
| [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | 2026-11-13 row, 10-year column: 5.15% | 2026-11-14 22:55 CST |
| [Aswath Damodaran, Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | “Equity Risk Premiums,” 2026-11-01: 4.41%, trailing-12-month adjusted payout | Same |
| [Salesforce Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm) | Cover; balance sheet pp. 3; operations p. 4; cash flows p. 7; Note 8 debt pp. 23–25; Notes 9 and 11 pp. 25–28; MD&A pp. 40–44 | Same |
| [Salesforce Q2 FY2027 results, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm) | “Guidance” and FY2027 guidance tables; quarterly financial statements and cash-flow table | Same |
| [Salesforce FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm) | MD&A “Operating Segments,” “Sources of Revenues,” attrition and contract terms; statements of operations and cash flows; capitalized-commission note | Same |
| [Salesforce FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852424000005/crm-20240131.htm) | FY2022–FY2024 statements of operations and cash flows, completing the five-year history | Same |
| [Salesforce 2026 Investor Day filing](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm) | Slide 9: FY2030 revenue of at least $63 billion, profitable-growth framework of 50, and targets including Informatica and announced M&A | Same |
| [Salesforce–Braze transaction announcement, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015851/dp255272_ex9902.htm) | “Transaction Details”: approximately $5.66 billion enterprise value, cash consideration, expected FY2028 close, no FY2027-guidance or long-term-target update | Same |
| [Braze Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1676238/000167623826000040/brze-20260731.htm) | Statements of operations pp. 5–6 and MD&A pp. 36–37: quarterly revenue $227.230 million and operating loss $18.123 million | Same |
| [Salesforce Contentful announcement](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-contentful/) and [Fin announcement](https://investor.salesforce.com/news/news-details/2026/Salesforce-Signs-Definitive-Agreement-to-Acquire-Fin/default.aspx) | Contentful closed 2026-09-01; Fin closed 2026-09-10; stated consideration approximately $1.5 billion and $3.6 billion | Same |
| [Federal Reserve, September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) | Table 1: longer-run median real GDP growth 2.0% and longer-run inflation objective 2.0% | Same |
| [ServiceNow, Autonomous CRM Engine announcement](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Autonomous-CRM-Engine-enables-fast-CRM-deployments-that-free-enterprises-from-legacy-platforms/default.aspx) | 2026-11-12 announcement, especially “deploy … in weeks” and controlled availability | Same |

## Rate, opening balance and timing

The decimal calculation is:

```text
0.0515 + 0.0441 = 0.0956
```

No beta, company spread, market quote or reverse DCF enters `r`.

### Opening operating capital

| Calculation | Amount | Status |
|---|---:|---|
| July debt | 39,288 | F |
| July stockholders’ equity | 38,378 | F |
| Cash and marketable securities | 11,403 | F |
| Less minimum operating cash | (6,000) | J |
| Strategic investments | 11,324 | F |
| July excess assets | 16,727 | D |
| July operating invested capital: debt + equity − excess assets | 60,939 | D |
| `L = 39,288 / 60,939` | 64.4710% | D |
| Contentful and Fin stated cash prices, closed after July 31 | 5,100 | F/D |
| Valuation-date opening operating capital | 66,039 | D |
| Valuation-date excess assets | 11,627 | D |

The `$6.0 billion` operating-cash balance remains the Research-stage judgment. The `$5.1 billion` known Contentful/Fin spending converts excess cash into operating goodwill and intangibles: it reduces excess assets and increases operating capital by the same amount. Cash generated between July 31 and November 14 is not added because no filed post-Q2 balance exists. This is conservative; acquired cash and purchase-price adjustments are also unavailable.

Revenue and cash earned through November 14 are past, not future receipts. Period 1 covers November 15, 2026 through November 14, 2027. Its revenue formula is:

```text
FY27 implied Q4 revenue
= $46,250 FY27 midpoint − $22,478 H1 − $11,460 Q3 midpoint
= $12,312

Period-1 revenue
= 78/92 × $12,312
+ 287/365 × outcome FY28 revenue
```

The signed Braze acquisition is assumed to close before November 14, 2027. The company only committed to a close during FY2028, which runs through January 31, 2028; a later closing would shift its cash consideration and contribution from period 1 into period 2.

## Baseline carried into the forecasts

| Line | TTM ended 2026-07-31 | Treatment |
|---|---:|---|
| Revenue | 43,938 | Starting scale |
| Net income attributable to common | 9,662 | Not used unadjusted |
| Less after-tax strategic-investment gain | (3,247.4) | Removed with the separately valued investment portfolio |
| Normalized net income | 6,414.6 | D |
| D&A | 3,922 | Forecast from historical ratios and acquisition mix |
| Capex | 596 | Forecast from historical ratios |
| Working-capital investment | (3,562) | Cash release not extrapolated |
| Net capitalized-commission investment | 816 | Included in other identified reinvestment |
| Normalized owner cash before acquisitions, borrowing and unusual WC release | 8,924.6 | 20.31% of revenue, D |

Strategic-investment gains and income on separately valued excess assets are zero in every forecast. SBC remains an expense inside GAAP operating margin and net income; it is never added back.

## Period-1 comparison

The latest-quarter run rate excludes the identified `$94 million` Q2 restructuring charge. The normalized Q2 tax rate removes the `$2.613 billion` strategic-investment gain using the company’s stated 23.5% tax effect.

| ID | Line | Outcome | FY2027 guidance | Latest-quarter normalized annual run rate | Period-1 target or signed contract |
|---|---|---:|---:|---:|---|
| W1 | Revenue | 51,350.7 | 46,100–46,400 | 45,380.0 | Braze annualized revenue 908.9; $5,660 cash consideration |
| W1 | GAAP operating margin | 22.0% | 20.1% | 21.38% | Braze standalone margin −7.98% |
| W1 | Capex/revenue | 1.5% | Approximately 1.5% | 1.51% | None |
| W1 | D&A/revenue | 9.5% | None | 8.51% | No D&A target |
| W1 | Tax rate | 22.3% | 22.3% | 21.25% | None |
| W2 | Revenue | 49,168.7 | 46,100–46,400 | 45,380.0 | Same signed Braze contract |
| W2 | GAAP operating margin | 21.0% | 20.1% | 21.38% | Braze standalone margin −7.98% |
| W2 | Capex/revenue | 1.5% | Approximately 1.5% | 1.51% | None |
| W2 | D&A/revenue | 9.5% | None | 8.51% | No D&A target |
| W2 | Tax rate | 22.3% | 22.3% | 21.25% | None |
| W3 | Revenue | 49,714.2 | 46,100–46,400 | 45,380.0 | Same signed Braze contract |
| W3 | GAAP operating margin | 18.0% | 20.1% | 21.38% | Braze standalone margin −7.98% |
| W3 | Capex/revenue | 1.5% | Approximately 1.5% | 1.51% | None |
| W3 | D&A/revenue | 10.5% | None | 8.51% | No D&A target |
| W3 | Tax rate | 23.5% | 22.3% | 21.25% | None |
| W4 | Revenue | 46,259.4 | 46,100–46,400 | 45,380.0 | Same signed Braze contract |
| W4 | GAAP operating margin | 14.0% | 20.1% | 21.38% | Braze standalone margin −7.98% |
| W4 | Capex/revenue | 1.4% | Approximately 1.5% | 1.51% | None |
| W4 | D&A/revenue | 9.5% | None | 8.51% | No D&A target |
| W4 | Tax rate | 22.3% | 22.3% | 21.25% | None |

Required deviations:

- W1 revenue is 11.03% above FY2027 guidance midpoint and 13.16% above the Q2 run rate because period 1 contains 287 days of FY2028, the signed Braze contribution, and the Agentic Platform mechanism.
- W2 and W3 revenue are respectively 6.31% and 7.49% above the FY2027 midpoint for the same timing reason. W3 additionally assumes continued acquisition contribution.
- W3’s 18.0% margin is 15.79% below the normalized Q2 run rate because recurring integration and amortization prevent operating leverage.
- W4’s 14.0% margin is 34.50% below the normalized run rate because renewal and seat pressure meet a largely fixed near-term cost base.
- W1, W2 and W4 D&A ratios are 11.57% above the Q2 run rate, and W3 is 23.32% above it. All assume new amortization following Braze; W3 also assumes recurring acquired intangibles.
- FY2027 guidance is an anchor, not a directly matched forecast period. Almost four-fifths of period 1 occurs in FY2028.

## Assumption register

| ID | Definition and units | Period and value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|---|
| A1 | Equity hurdle | 9.56% throughout | All | Treasury and Damodaran sources above | Changes only in ±100 bp sensitivities |
| A2 | Reported revenue growth = organic composite + acquired contribution | Full paths in schedules | All | Salesforce reports one segment and does not disclose price, seats or usage revenue separately | Organic component is a judgment combining renewal, seat, usage and pricing |
| A3 | W1 organic/acquired growth | P1 10.5%/2.0%; P5 10.0%/1.5%; P10 5.0%/0.5% | W1 | Q2 cRPO 14%; Agentforce ARR above $1.5bn; AI/Data ARR near $3.9bn; Investor Day target | Agentforce definition changed and total customer denominator is undisclosed |
| A4 | W2 organic/acquired growth | P1 4.5%/2.0%; P5 4.0%/1.5%; P10 3.0%/1.0% | W2 | Approximately 8% attrition, 12–36 month contracts and installed subscription base | Harvesting can accelerate churn or preserve pricing better than assumed |
| A5 | W3 organic/acquired growth | P1 2.0%/6.0%; P5 2.0%/5.0%; P10 0%/4.0% | W3 | Informatica, Contentful, Fin and Braze transactions; Investor Day target includes M&A | Future deal prices and acquired revenue are not contracted |
| A6 | W4 organic/acquired growth | P1 −3.5%/+2.0%; P5 −5.0%/+0.5%; P10 −1.0%/0% | W4 | ServiceNow’s migration product is a concrete attack on switching costs; Salesforce warns sales downturns appear with delay | ServiceNow’s deployment claims remain promotional and controlled-availability |
| A7 | GAAP operating margin | W1 22%→27%; W2 21%→23%; W3 18%→20%; W4 14%→6% | By outcome | Five-year reported margin rose from 2.07% to 20.06%; FY2027 guidance 20.1% | Investor Day’s Rule-of-50 target is non-GAAP, not evidence for a GAAP margin |
| A8 | D&A/revenue | W1 9.5%→2.5%; W2 9.5%→3%; W3 10.5%→6%; W4 9.5%→3% | By outcome | Five-year D&A ratio fell from 12.45% to 8.74%; Q2 run rate 8.51% | Purchase-price allocation for Braze is not available |
| A9 | Capex/revenue | Mostly 1.5%; W4 fades to 1.2% | All | Five-year ratio fell from 2.71% to 1.43%; FY2027 guidance approximately 1.5% | Cloud commitments not capitalized as capex can shift economics into margin |
| A10 | Working-capital investment/revenue | 0% W1–W3; W4 2% initially, fading to 0% | By outcome | Historical ratio ranged from −4.89% to +2.81%; advance billings and seasonality make annual changes noisy | W4’s deferred-revenue unwind could be faster or slower |
| A11 | Other identified reinvestment | P1 includes $5,660 Braze plus commissions; later W1 2.0%→5.0%, W2 2.5%→5.4%, W3 7.5%→9.5%, W4 0.5%→2.1% | By outcome | TTM net commission reinvestment $816m; recurring acquisition mechanism in W3 | Includes capitalized commissions, acquired/replacement intangibles and terminal growth investment; exact allocation unavailable |
| A12 | Tax rate | 22.3% W1/W2/W4; 23.5% W3 | By outcome | FY2027 guide 22.3%; 23.5% stated tax effect on strategic gains | Jurisdiction mix, CAMT and acquisitions can change it |
| A13 | Interest on opening debt | 4.816%, 5.2%, 5.3%, 5.4%, then 5.5% | All | Q2 interest expense annualized; debt coupons and maturities in Note 8 range from 1.5% to 6.7% | Refinancing spread and future SOFR are uncertain |
| A14 | Debt share of net investment | `L = 64.4710%` every year | All | $5bn undrawn revolver, covenant compliance and current debt structure; no evidence lenders supply a different share in a non-default outcome | W4 remains an operating-impairment outcome, not restructuring/default |
| A15 | Terminal growth | W1 4.0%; W2 3.5%; W3 3.0%; W4 0.5% | By outcome | Fed long-run real GDP and inflation together imply approximately 4.04% nominal growth | Global software growth may differ from U.S. nominal GDP |
| A16 | Terminal return on new capital | W1 20%; W2 15%; W3 9%; W4 5% | By outcome | Current rough goodwill-inclusive ROIC was 12.13%; named moat analysis below | W1 and W2 require continuing excess returns |
| A17 | Diluted shares | 789.64m, constant | All | 823m August cover shares less estimated final ASR shares, plus latest 1m diluted increment | Exact final ASR settlement was not filed by the valuation date |
| A18 | Excess assets | $11,627m | All | July carrying values less minimum cash and known post-balance acquisition spending | No filed November balance; strategic investments can be volatile |

## Financing and valuation conventions

- Operating invested capital rolls as `opening capital + capex − D&A + working-capital investment + other reinvestment`.
- Debt rolls as `opening debt + L × net investment`. Maturing debt is refinanced at the stated rate path; total debt changes only with policy net borrowing or repayment.
- The remaining 35.5290% of net investment is supplied by owners. No new shares are issued.
- Dividends are not modeled. Acquisitions are not an additional cash-flow line outside the bridge: the Braze consideration and outcome-dependent recurring acquisition requirement are included in other identified reinvestment.
- Because owner cash is after interest and includes net borrowing, it is an equity cash flow. Debt is not subtracted again. Excess assets are added once.
- The zero-net-borrowing values remove the net-borrowing line from owner cash and terminal cash while holding the operating and interest schedules fixed. They are diagnostics, not fully re-levered capital structures.
- Terminal value at period 10 is `owner cash in period 11 / (r − g)`.
- Terminal reinvestment rate is `period-11 net investment / period-10 NOPAT`. Consequently, both `g / reinvestment rate` and `change in NOPAT / change in invested capital` reproduce the stated return on new capital.

## Value overview

| ID | Mechanism | Owner-cash margin P1 / P5 / P10 / terminal | Per-share value | Value with net borrowing zero |
|---|---|---:|---:|---:|
| W1 | Agentic pricing and workload adoption on the installed platform | 12.62% / 18.85% / 18.13% / 18.06% | **328.66** | 299.24 |
| W2 | Renewal and cross-sell harvest with slower organic growth | 11.55% / 15.90% / 14.36% / 14.28% | **184.17** | 166.64 |
| W3 | Reported growth sustained through recurring purchases | 9.48% / 12.24% / 11.33% / 11.28% | **152.80** | 125.49 |
| W4 | Workflow substitution erodes renewals and operating leverage | 5.34% / 3.30% / 0.12% / 0.07% | **27.44** | 29.60 |

W4’s zero-borrowing diagnostic is slightly higher because the prescribed leverage policy produces substantial debt repayment when amortization exceeds new investment. Removing both borrowing and repayments removes a net present-value cash outflow.

# W1 — Agentic Platform

Period-1 owner-cash bridge:

```text
$7,307.7 NI + $4,878.3 D&A − $770.3 capex − $0 WC
− $6,430.3 other reinvestment + $1,497.2 net borrowing
= $6,482.7 owner cash
```

### Operating schedule

| P | End date | Subscription | Services | Revenue | Growth | Organic | Acquired | Op. margin | Op. income | Interest | Tax rate | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 48,988.5 | 2,362.1 | 51,350.7 | 12.5% | 10.5% | 2.0% | 22.0% | 11,297.1 | 1,892.1 | 22.3% | 2,097.3 | 7,307.7 |
| 2 | 2028-11-14 | 55,415.1 | 2,611.2 | 58,026.3 | 13.0% | 11.5% | 1.5% | 23.0% | 13,346.0 | 2,120.8 | 22.3% | 2,503.2 | 8,722.0 |
| 3 | 2029-11-14 | 62,407.2 | 2,872.3 | 65,279.5 | 12.5% | 11.0% | 1.5% | 24.0% | 15,667.1 | 2,062.5 | 22.3% | 3,033.8 | 10,570.8 |
| 4 | 2030-11-14 | 69,969.2 | 3,143.9 | 73,113.1 | 12.0% | 10.5% | 1.5% | 25.0% | 18,278.3 | 2,010.5 | 22.3% | 3,627.7 | 12,640.1 |
| 5 | 2031-11-14 | 78,097.2 | 3,423.9 | 81,521.1 | 11.5% | 10.0% | 1.5% | 26.0% | 21,195.5 | 1,975.1 | 22.3% | 4,286.1 | 14,934.2 |
| 6 | 2032-11-14 | 86,086.3 | 3,586.9 | 89,673.2 | 10.0% | 9.0% | 1.0% | 26.5% | 23,763.4 | 1,931.8 | 22.3% | 4,868.5 | 16,963.2 |
| 7 | 2033-11-14 | 93,931.8 | 3,812.0 | 97,743.8 | 9.0% | 8.0% | 1.0% | 27.0% | 26,390.8 | 1,931.8 | 22.3% | 5,454.4 | 19,004.7 |
| 8 | 2034-11-14 | 101,186.8 | 3,887.8 | 105,074.6 | 7.5% | 6.5% | 1.0% | 27.0% | 28,370.1 | 1,966.4 | 22.3% | 5,888.0 | 20,515.7 |
| 9 | 2035-11-14 | 107,369.4 | 4,009.6 | 111,379.1 | 6.0% | 5.5% | 0.5% | 27.0% | 30,072.3 | 2,040.9 | 22.3% | 6,251.0 | 21,780.4 |
| 10 | 2036-11-14 | 113,392.2 | 4,112.7 | 117,504.9 | 5.5% | 5.0% | 0.5% | 27.0% | 31,726.3 | 2,163.4 | 22.3% | 6,592.5 | 22,970.4 |

### Owner cash, balance sheet and discounting

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Closing IC | Closing debt | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,878.3 | 770.3 | 0.0 | 6,430.3 | 2,322.2 | 1,497.2 | 6,482.7 | 68,361.2 | 40,785.2 | 1.09560 | 5,917.0 |
| 2 | 4,932.2 | 870.4 | 0.0 | 1,160.5 | −2,901.3 | −1,870.5 | 9,752.8 | 65,459.9 | 38,914.6 | 1.20034 | 8,125.0 |
| 3 | 4,896.0 | 979.2 | 0.0 | 1,305.6 | −2,611.2 | −1,683.5 | 11,498.5 | 62,848.7 | 37,231.2 | 1.31509 | 8,743.5 |
| 4 | 4,752.4 | 1,096.7 | 0.0 | 1,608.5 | −2,047.2 | −1,319.8 | 13,367.4 | 60,801.5 | 35,911.4 | 1.44081 | 9,277.7 |
| 5 | 4,483.7 | 1,222.8 | 0.0 | 2,038.0 | −1,222.8 | −788.4 | 15,368.7 | 59,578.7 | 35,123.0 | 1.57856 | 9,735.9 |
| 6 | 4,035.3 | 1,345.1 | 0.0 | 2,690.2 | 0.0 | 0.0 | 16,963.2 | 59,578.7 | 35,123.0 | 1.72947 | 9,808.3 |
| 7 | 3,909.8 | 1,466.2 | 0.0 | 3,421.0 | 977.4 | 630.2 | 18,657.4 | 60,556.2 | 35,753.2 | 1.89480 | 9,846.6 |
| 8 | 3,677.6 | 1,576.1 | 0.0 | 4,203.0 | 2,101.5 | 1,354.9 | 19,769.0 | 62,657.7 | 37,108.0 | 2.07595 | 9,522.9 |
| 9 | 3,341.4 | 1,670.7 | 0.0 | 5,123.4 | 3,452.8 | 2,226.0 | 20,553.7 | 66,110.4 | 39,334.0 | 2.27441 | 9,036.9 |
| 10 | 2,937.6 | 1,762.6 | 0.0 | 5,875.2 | 4,700.2 | 3,030.3 | 21,300.5 | 70,810.6 | 42,364.3 | 2.49184 | 8,548.1 |

Terminal year: revenue `$122,205.1`; margin `27.0%`; net income `$23,827.0`; D&A `$3,055.1`; capex `$1,833.1`; WC investment `$0`; other reinvestment `$6,152.3`; net investment `$4,930.3`; net borrowing `$3,178.6`; owner cash `$22,075.3`; owner-cash margin `18.06%`. Reinvestment rate is `20.0%`; `4.0% / 20.0% = 20.0%` RONIC, also reproduced by change in NOPAT divided by change in invested capital.

```text
PV periods 1–10                    $88,562.0
Terminal value                     397,037.7
PV of terminal value               159,335.1
Plus excess assets                  11,627.0
Equity value                       259,524.1
Unfloored / reported per share        $328.66
Zero-net-borrowing per share          $299.24
```

# W2 — Installed Harvest

Period-1 owner-cash bridge:

```text
$6,552.7 NI + $4,671.0 D&A − $737.5 capex − $0 WC
− $6,397.5 other reinvestment + $1,588.6 net borrowing
= $5,677.2 owner cash
```

### Operating schedule

| P | End date | Subscription | Services | Revenue | Growth | Organic | Acquired | Op. margin | Op. income | Interest | Tax rate | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 46,857.8 | 2,310.9 | 49,168.7 | 6.5% | 4.5% | 2.0% | 21.0% | 10,325.4 | 1,892.1 | 22.3% | 1,880.6 | 6,552.7 |
| 2 | 2028-11-14 | 50,190.4 | 2,420.1 | 52,610.5 | 7.0% | 5.5% | 1.5% | 21.5% | 11,311.3 | 2,125.6 | 22.3% | 2,048.4 | 7,137.3 |
| 3 | 2029-11-14 | 53,508.8 | 2,521.4 | 56,030.2 | 6.5% | 5.0% | 1.5% | 22.0% | 12,326.6 | 2,076.6 | 22.3% | 2,285.8 | 7,964.3 |
| 4 | 2030-11-14 | 56,719.4 | 2,672.6 | 59,392.0 | 6.0% | 4.5% | 1.5% | 22.5% | 13,363.2 | 2,037.7 | 22.3% | 2,525.6 | 8,799.9 |
| 5 | 2031-11-14 | 59,901.6 | 2,757.0 | 62,658.6 | 5.5% | 4.0% | 1.5% | 23.0% | 14,411.5 | 2,018.6 | 22.3% | 2,763.6 | 9,629.3 |
| 6 | 2032-11-14 | 62,962.4 | 2,829.0 | 65,791.5 | 5.0% | 4.0% | 1.0% | 23.0% | 15,132.0 | 1,985.3 | 22.3% | 2,931.7 | 10,215.0 |
| 7 | 2033-11-14 | 66,053.6 | 2,895.9 | 68,949.5 | 4.8% | 3.8% | 1.0% | 23.0% | 15,858.4 | 1,985.3 | 22.3% | 3,093.7 | 10,779.4 |
| 8 | 2034-11-14 | 69,098.1 | 2,954.1 | 72,052.2 | 4.5% | 3.5% | 1.0% | 23.0% | 16,572.0 | 2,009.7 | 22.3% | 3,247.4 | 11,314.9 |
| 9 | 2035-11-14 | 72,075.3 | 3,003.1 | 75,078.4 | 4.2% | 3.2% | 1.0% | 23.0% | 17,268.0 | 2,060.8 | 22.3% | 3,391.2 | 11,816.0 |
| 10 | 2036-11-14 | 74,958.3 | 3,123.3 | 78,081.5 | 4.0% | 3.0% | 1.0% | 23.0% | 17,958.8 | 2,140.7 | 22.3% | 3,527.4 | 12,290.6 |

### Owner cash, balance sheet and discounting

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Closing IC | Closing debt | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,671.0 | 737.5 | 0.0 | 6,397.5 | 2,464.0 | 1,588.6 | 5,677.2 | 68,503.0 | 40,876.6 | 1.09560 | 5,181.9 |
| 2 | 4,734.9 | 789.2 | 0.0 | 1,315.3 | −2,630.5 | −1,695.9 | 8,071.9 | 65,872.5 | 39,180.7 | 1.20034 | 6,724.7 |
| 3 | 4,482.4 | 840.5 | 0.0 | 1,400.8 | −2,241.2 | −1,444.9 | 8,760.6 | 63,631.3 | 37,735.7 | 1.31509 | 6,661.6 |
| 4 | 4,157.4 | 890.9 | 0.0 | 1,663.0 | −1,603.6 | −1,033.8 | 9,369.6 | 62,027.7 | 36,701.9 | 1.44081 | 6,503.0 |
| 5 | 3,759.5 | 939.9 | 0.0 | 1,879.8 | −939.9 | −605.9 | 9,963.2 | 61,087.8 | 36,095.9 | 1.57856 | 6,311.6 |
| 6 | 3,289.6 | 986.9 | 0.0 | 2,302.7 | 0.0 | 0.0 | 10,215.0 | 61,087.8 | 36,095.9 | 1.72947 | 5,906.5 |
| 7 | 3,102.7 | 1,034.2 | 0.0 | 2,758.0 | 689.5 | 444.5 | 10,534.4 | 61,777.3 | 36,540.5 | 1.89480 | 5,559.6 |
| 8 | 2,882.1 | 1,080.8 | 0.0 | 3,242.3 | 1,441.0 | 929.1 | 10,802.9 | 63,218.4 | 37,469.5 | 2.07595 | 5,203.8 |
| 9 | 2,627.7 | 1,126.2 | 0.0 | 3,753.9 | 2,252.4 | 1,452.1 | 11,015.8 | 65,470.7 | 38,921.6 | 2.27441 | 4,843.4 |
| 10 | 2,342.4 | 1,171.2 | 0.0 | 4,216.4 | 3,045.2 | 1,963.3 | 11,208.7 | 68,515.9 | 40,884.9 | 2.49184 | 4,498.2 |

Terminal year: revenue `$80,814.4`; margin `23.0%`; net income `$12,695.1`; D&A `$2,424.4`; capex `$1,212.2`; WC investment `$0`; other reinvestment `$4,468.1`; net investment `$3,255.9`; net borrowing `$2,099.1`; owner cash `$11,538.3`; owner-cash margin `14.28%`. Reinvestment rate is `23.33%`; `3.5% / 23.33% = 15.0%` RONIC by both methods.

```text
PV periods 1–10                    $57,394.1
Terminal value                     190,401.4
PV of terminal value                76,410.0
Plus excess assets                  11,627.0
Equity value                       145,431.1
Unfloored / reported per share        $184.17
Zero-net-borrowing per share          $166.64
```

# W3 — Acquisition Treadmill

Period-1 owner-cash bridge:

```text
$5,398.2 NI + $5,220.0 D&A − $745.7 capex − $0 WC
− $6,405.7 other reinvestment + $1,245.2 net borrowing
= $4,712.0 owner cash
```

### Operating schedule

| P | End date | Subscription | Services | Revenue | Growth | Organic | Acquired | Op. margin | Op. income | Interest | Tax rate | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 47,327.9 | 2,386.3 | 49,714.2 | 8.0% | 2.0% | 6.0% | 18.0% | 8,948.6 | 1,892.1 | 23.5% | 1,658.3 | 5,398.2 |
| 2 | 2028-11-14 | 51,114.1 | 2,577.2 | 53,691.3 | 8.0% | 2.0% | 6.0% | 18.0% | 9,664.4 | 2,107.7 | 23.5% | 1,775.8 | 5,780.9 |
| 3 | 2029-11-14 | 55,203.3 | 2,783.4 | 57,986.6 | 8.0% | 2.0% | 6.0% | 18.5% | 10,727.5 | 2,120.7 | 23.5% | 2,022.6 | 6,584.2 |
| 4 | 2030-11-14 | 59,405.9 | 2,929.8 | 62,335.6 | 7.5% | 2.0% | 5.5% | 19.0% | 11,843.8 | 2,140.6 | 23.5% | 2,280.3 | 7,422.9 |
| 5 | 2031-11-14 | 63,564.3 | 3,134.9 | 66,699.1 | 7.0% | 2.0% | 5.0% | 19.5% | 13,006.3 | 2,180.2 | 23.5% | 2,544.1 | 8,282.0 |
| 6 | 2032-11-14 | 67,767.0 | 3,267.6 | 71,034.6 | 6.5% | 1.5% | 5.0% | 20.0% | 14,206.9 | 2,192.0 | 23.5% | 2,823.5 | 9,191.4 |
| 7 | 2033-11-14 | 71,833.0 | 3,463.6 | 75,296.6 | 6.0% | 1.0% | 5.0% | 20.0% | 15,059.3 | 2,229.8 | 23.5% | 3,014.9 | 9,814.6 |
| 8 | 2034-11-14 | 75,863.2 | 3,574.7 | 79,438.0 | 5.5% | 1.0% | 4.5% | 20.0% | 15,887.6 | 2,283.2 | 23.5% | 3,197.0 | 10,407.3 |
| 9 | 2035-11-14 | 79,277.1 | 3,735.6 | 83,012.7 | 4.5% | 0.5% | 4.0% | 20.0% | 16,602.5 | 2,367.7 | 23.5% | 3,345.2 | 10,889.6 |
| 10 | 2036-11-14 | 82,448.2 | 3,885.0 | 86,333.2 | 4.0% | 0.0% | 4.0% | 20.0% | 17,266.6 | 2,476.6 | 23.5% | 3,475.7 | 11,314.4 |

### Owner cash, balance sheet and discounting

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Closing IC | Closing debt | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,220.0 | 745.7 | 0.0 | 6,405.7 | 1,931.4 | 1,245.2 | 4,712.0 | 67,970.4 | 40,533.2 | 1.09560 | 4,300.8 |
| 2 | 5,637.6 | 805.4 | 0.0 | 4,026.8 | −805.4 | −519.2 | 6,067.0 | 67,165.1 | 40,014.0 | 1.20034 | 5,054.4 |
| 3 | 5,798.7 | 869.8 | 0.0 | 4,349.0 | −579.9 | −373.8 | 6,790.2 | 66,585.2 | 39,640.1 | 1.31509 | 5,163.3 |
| 4 | 5,921.9 | 935.0 | 0.0 | 4,986.9 | 0.0 | 0.0 | 7,422.9 | 66,585.2 | 39,640.1 | 1.44081 | 5,151.9 |
| 5 | 6,002.9 | 1,000.5 | 0.0 | 5,335.9 | 333.5 | 215.0 | 8,163.5 | 66,918.7 | 39,855.1 | 1.57856 | 5,171.5 |
| 6 | 6,037.9 | 1,065.5 | 0.0 | 6,037.9 | 1,065.5 | 687.0 | 8,812.8 | 67,984.2 | 40,542.1 | 1.72947 | 5,095.7 |
| 7 | 6,023.7 | 1,129.4 | 0.0 | 6,400.2 | 1,505.9 | 970.9 | 9,279.5 | 69,490.1 | 41,513.0 | 1.89480 | 4,897.4 |
| 8 | 5,957.8 | 1,191.6 | 0.0 | 7,149.4 | 2,383.1 | 1,536.4 | 9,560.6 | 71,873.3 | 43,049.4 | 2.07595 | 4,605.4 |
| 9 | 5,810.9 | 1,245.2 | 0.0 | 7,637.2 | 3,071.5 | 1,980.2 | 9,798.4 | 74,944.8 | 45,029.6 | 2.27441 | 4,308.1 |
| 10 | 5,180.0 | 1,295.0 | 0.0 | 8,201.7 | 4,316.7 | 2,783.0 | 9,780.7 | 79,261.4 | 47,812.6 | 2.49184 | 3,925.1 |

Terminal year: revenue `$88,923.2`; margin `20.0%`; net income `$11,593.5`; D&A `$5,335.4`; capex `$1,333.8`; WC investment `$0`; other reinvestment `$8,404.5`; net investment `$4,403.0`; net borrowing `$2,838.7`; owner cash `$10,029.2`; owner-cash margin `11.28%`. Reinvestment rate is `33.33%`; `3.0% / 33.33% = 9.0%` RONIC by both methods.

```text
PV periods 1–10                    $47,673.6
Terminal value                     152,884.0
PV of terminal value                61,353.8
Plus excess assets                  11,627.0
Equity value                       120,654.4
Unfloored / reported per share        $152.80
Zero-net-borrowing per share          $125.49
```

# W4 — Workflow Displacement

Period-1 owner-cash bridge:

```text
$3,561.9 NI + $4,394.6 D&A − $647.6 capex − $925.2 WC
− $5,891.3 other reinvestment + $1,978.9 net borrowing
= $2,471.4 owner cash
```

### Operating schedule

| P | End date | Subscription | Services | Revenue | Growth | Organic | Acquired | Op. margin | Op. income | Interest | Tax rate | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 43,946.4 | 2,313.0 | 46,259.4 | −1.5% | −3.5% | 2.0% | 14.0% | 6,476.3 | 1,892.1 | 22.3% | 1,022.3 | 3,561.9 |
| 2 | 2028-11-14 | 43,067.5 | 2,266.7 | 45,334.2 | −2.0% | −4.0% | 2.0% | 12.0% | 5,440.1 | 2,145.9 | 22.3% | 734.6 | 2,559.6 |
| 3 | 2029-11-14 | 41,775.5 | 2,198.7 | 43,974.2 | −3.0% | −4.0% | 1.0% | 10.0% | 4,397.4 | 2,108.1 | 22.3% | 510.5 | 1,778.8 |
| 4 | 2030-11-14 | 40,146.7 | 2,068.5 | 42,215.2 | −4.0% | −4.5% | 0.5% | 9.0% | 3,799.4 | 2,080.6 | 22.3% | 383.3 | 1,335.5 |
| 5 | 2031-11-14 | 38,380.4 | 1,935.1 | 40,315.5 | −4.5% | −5.0% | 0.5% | 8.0% | 3,225.2 | 2,063.7 | 22.3% | 259.0 | 902.5 |
| 6 | 2032-11-14 | 36,499.6 | 1,800.1 | 38,299.7 | −5.0% | −5.0% | 0.0% | 7.0% | 2,681.0 | 2,020.8 | 22.3% | 147.2 | 512.9 |
| 7 | 2033-11-14 | 34,893.7 | 1,682.5 | 36,576.2 | −4.5% | −4.5% | 0.0% | 6.0% | 2,194.6 | 1,997.7 | 22.3% | 43.9 | 152.9 |
| 8 | 2034-11-14 | 33,707.8 | 1,588.3 | 35,296.1 | −3.5% | −3.5% | 0.0% | 6.0% | 2,117.8 | 1,974.4 | 22.3% | 32.0 | 111.4 |
| 9 | 2035-11-14 | 33,033.6 | 1,556.6 | 34,590.2 | −2.0% | −2.0% | 0.0% | 6.0% | 2,075.4 | 1,960.6 | 22.3% | 25.6 | 89.2 |
| 10 | 2036-11-14 | 32,703.3 | 1,541.0 | 34,244.3 | −1.0% | −1.0% | 0.0% | 6.0% | 2,054.7 | 1,956.9 | 22.3% | 21.8 | 75.9 |

### Owner cash, balance sheet and discounting

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Closing IC | Closing debt | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,394.6 | 647.6 | 925.2 | 5,891.3 | 3,069.5 | 1,978.9 | 2,471.4 | 69,108.5 | 41,266.9 | 1.09560 | 2,255.7 |
| 2 | 4,080.1 | 634.7 | 906.7 | 226.7 | −2,312.0 | −1,490.6 | 3,381.1 | 66,796.4 | 39,776.3 | 1.20034 | 2,816.8 |
| 3 | 3,517.9 | 615.6 | 659.6 | 307.8 | −1,934.9 | −1,247.4 | 2,466.2 | 64,861.6 | 38,528.9 | 1.31509 | 1,875.3 |
| 4 | 2,955.1 | 548.8 | 422.2 | 422.2 | −1,562.0 | −1,007.0 | 1,890.5 | 63,299.6 | 37,521.9 | 1.44081 | 1,312.1 |
| 5 | 2,418.9 | 524.1 | 201.6 | 483.8 | −1,209.5 | −779.8 | 1,332.2 | 62,090.1 | 36,742.1 | 1.57856 | 844.0 |
| 6 | 1,915.0 | 497.9 | 191.5 | 574.5 | −651.1 | −419.8 | 744.3 | 61,439.0 | 36,322.4 | 1.72947 | 430.3 |
| 7 | 1,645.9 | 438.9 | 0.0 | 548.6 | −658.4 | −424.5 | 386.9 | 60,780.7 | 35,897.9 | 1.89480 | 204.2 |
| 8 | 1,411.8 | 423.6 | 0.0 | 600.0 | −388.3 | −250.3 | 249.4 | 60,392.4 | 35,647.6 | 2.07595 | 120.1 |
| 9 | 1,210.7 | 415.1 | 0.0 | 691.8 | −103.8 | −66.9 | 126.1 | 60,288.6 | 35,580.7 | 2.27441 | 55.4 |
| 10 | 1,027.3 | 410.9 | 0.0 | 719.1 | 102.7 | 66.2 | 39.4 | 60,391.4 | 35,646.9 | 2.49184 | 15.8 |

Terminal year: revenue `$34,415.5`; margin `6.0%`; net income `$81.1`; D&A `$1,032.5`; capex `$413.0`; WC investment `$0`; other reinvestment `$779.1`; net investment `$159.6`; net borrowing `$102.9`; owner cash `$24.4`; owner-cash margin `0.07%`. Reinvestment rate is `10.0%`; `0.5% / 10.0% = 5.0%` RONIC by both methods.

```text
PV periods 1–10                     $9,929.7
Terminal value                         268.8
PV of terminal value                   107.9
Plus excess assets                  11,627.0
Equity value                        21,664.6
Unfloored / reported per share         $27.44
Zero-net-borrowing per share           $29.60
```

## Terminal fade, moat support and sensitivities

Period-10 growth is within 1.5 percentage points of terminal growth in every outcome. Margins, D&A, capex, working capital and other reinvestment also reach or closely approach continuing-year ratios by period 10.

W1’s 20% terminal return exceeds both `r` and Salesforce’s rough 12.13% FY2026 goodwill-inclusive ROIC. It requires the Research-stage whole-company switching-cost and AppExchange/Trailblazer network-effect moats to remain structural beyond period 10. The economic benefit is retained demand and lower incremental selling/integration cost; erosion would come from AI-enabled migration, open interoperability and multi-homing.

W2’s 15% terminal return requires the same moats, but only enough to sustain a modest return premium while organic growth converges toward nominal economic growth. W3’s 9% and W4’s 5% are below `r` and require no continuing excess-return moat.

| ID | Base value | `r − 100 bp` | `r + 100 bp` | P8 growth and ratios held indefinitely | Result |
|---|---:|---:|---:|---:|---|
| W1 | 328.66 | 402.59 | 277.42 | 7.5% growth, 27% margin | 713.85 |
| W2 | 184.17 | 218.03 | 159.90 | 4.5% growth, 23% margin | 210.49 |
| W3 | 152.80 | 178.64 | 133.81 | 5.5% growth, 20% margin | 212.20 |
| W4 | 27.44 | 27.81 | 27.09 | −3.5% growth, 6% margin | 27.87 |

The W1 pre-fade value is not a representative fair value: a perpetual 7.5% growth rate sits only 2.06 percentage points below `r`, making the Gordon value extremely sensitive. It shows why the period-8-to-terminal fade is economically necessary.

## Limitations and unresolved model risks

- Salesforce discloses one reportable segment. Subscription/support and services are the only complete revenue disaggregation; product-level revenue is not available.
- Price, seats, workload usage, gross retention and net retention are not disclosed sufficiently to build independent price-and-volume schedules. “Organic growth” is therefore a composite judgment.
- Exact final ASR settlement shares and the November 14 balance sheet were not filed. Both diluted shares and valuation-date excess cash remain estimates.
- Braze’s closing date, purchase-price allocation, acquired cash and future amortization are unknown.
- Consideration for several smaller announced acquisitions is undisclosed. Their economics are captured within the outcome reinvestment rates, not reported as sourced transaction amounts.
- The acquisition schedules do not establish that prior purchases earned their cost of capital; Salesforce does not publish stand-alone acquired-company cash flows.
- The values are representative scenario paths, not statistical expectations or market-price targets.

The reproducing calculations and identity checks are in [03-model-dcf.ps1](<C:/Users/Dylan/projects/company-reports/CRM/CRM-20261115T041729Z-53f4/workings/03-model-dcf.ps1>) and [03-model-period1.ps1](<C:/Users/Dylan/projects/company-reports/CRM/CRM-20261115T041729Z-53f4/workings/03-model-period1.ps1>). Decimal compounding, income statements, owner-cash bridges, capital and debt rolls, terminal RONIC identities and the probability sum all passed to a `$0.000001 million` tolerance.

## Change log

No outcome or probability changed. These are initial model values, rather than revisions to an earlier valuation.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | W1 | 27% → 27% | Unmodeled → $328.66 |
| M2 | W2 | 45% → 45% | Unmodeled → $184.17 |
| M3 | W3 | 20% → 20% | Unmodeled → $152.80 |
| M4 | W4 | 8% → 8% | Unmodeled → $27.44 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Agentic Platform | 27% | $328.66 |
| W2 | Installed Harvest | 45% | $184.17 |
| W3 | Acquisition Treadmill | 20% | $152.80 |
| W4 | Workflow Displacement | 8% | $27.44 |
| **Weighted** | **Scenario value** | **100%** | **$204.37** |