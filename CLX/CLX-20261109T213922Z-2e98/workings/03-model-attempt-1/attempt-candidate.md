r = **9.27% = 4.86%** U.S. Treasury nominal 10-year par yield (November 6, 2026) + **4.41%** Damodaran implied U.S. ERP, trailing 12-month adjusted payout (November 1, 2026), using exact decimals `0.0486 + 0.0441 = 0.0927`; valuation date **November 9, 2026**; diluted shares **121.555396 million**; excess assets **$34 million**; common financing share **L = $5,158 debt / $5,245 invested capital = 98.341277%**; schedules are USD millions except shares, per-share values, dates and ratios. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Damodaran, Implied Equity Risk Premium update, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Clorox Q1 FY2027 Form 10-Q, cover, Note 6 and balance sheet](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm). Retrieved or rechecked November 9, 2026, 16:18 CST.

# The Clorox Company — Model stage

## Result and model inconsistency

The probability-weighted scenario value is **$71.29 per share**:

| ID | Probability | Per-share value | Weighted contribution |
|---|---:|---:|---:|
| HYG | 23% | $110.413740 | $25.395160 |
| RES | 45% | $79.883844 | $35.947730 |
| GOJ | 15% | $51.357460 | $7.703619 |
| ERO | 15% | $14.939478 | $2.240922 |
| FIN | 2% | $0.000000 | $0.000000 |
| **Total** | **100%** |  | **$71.287431** |

**Prominent partition finding:** HYG’s central operating path satisfies its growth, synergy, margin, impairment and P5/P10 leverage conditions, but its P3 net leverage is **2.86×**, above the required **2.50×**. Under the ordered partition, that representative path would therefore enter residual RES rather than HYG.

I did not force debt repayment to eliminate this conflict. The policy permits departure from common `L` only when evidence shows what lenders would provide. Management’s approximately 2.5× deleveraging aspiration is not a lender restriction. HYG’s outcome and 23% probability remain unchanged as required, but this inconsistency is a model-stage finding for later refute/review.

No market quote, consensus estimate, analyst price target or reverse DCF entered the assumptions.

## Model mechanics

Owner cash in every operating outcome is:

```text
Net income attributable to common
+ D&A
- capex
- working-capital investment
- other identified reinvestment
+ net borrowing
= owner cash
```

SBC remains inside EBIT and net income and is not added back. Acquisitions, dividends and repurchases are not separate forecast items. Negative owner cash is an owner-funded shortfall valued at `r`, with no change in shares.

Opening invested capital and operating balances are:

```text
Invested capital = $5,158 debt + $121 total equity including NCI
                 - $34 excess cash
                 = $5,245

NWC             $58
PP&E          1,482
Intangibles   1,581
Goodwill      1,944
Other NOA       180
Total         5,245
```

Cash does not accumulate in the operating balance sheet: owner cash is distributed or funded at `r`. Reported cash of $184 is held constant solely for net-leverage testing; $150 is the operating minimum and $34 is added once as an excess asset. No interest income is forecast.

The latest balance sheet is September 30, 2026, forty days before the valuation date. Cash generated or spent during that unreported stub is not treated as a future receipt and is not separately valued. The September 30 debt, cash and operating balances are valuation-date proxies; this is a limitation because no November 9 balance sheet exists.

Period 1 contains only future activity from November 10, 2026 through November 9, 2027: approximately the remainder of Q2 FY2027, Q3–Q4 FY2027, Q1 FY2028 and the beginning of Q2 FY2028. The TTM is only the starting run rate; none of its cash flow is valued again.

The calculations, including a successful decimal test, are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/CLX/CLX-20261109T213922Z-2e98/workings/03-model-dcf.ps1).

## Period 1 checks

FY2027 revenue guidance converts to `$6,720 × 1.13–1.14 = $7,593.6–$7,660.8`, midpoint **$7,627.2**. Q1 annualized revenue is `$1,905 × 4 = $7,620`. The raw Q1 tax rate was 16.4%, but it included a legal-entity-reorganization benefit; the normalized run-rate comparison uses management’s approximately 23% full-year rate.

| Line | Company guidance | Latest-quarter annualized run rate, excluding identified one-offs | HYG | RES | GOJ | ERO | FIN | Other P1 target/contract |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| Revenue | $7,593.6–$7,660.8 | $7,620.0 | $7,702.4 | $7,569.4 | $7,487.7 | $7,406.8 | $7,026.9 | None beyond FY2027 guidance |
| Gross margin | About 41.5% | 40.4% | 41.8% | 41.5% | 40.8% | 39.8% | 38.0% | None |
| Capex | Not guided | $152.0 | $231.1 | $227.1 | $202.2 | $185.2 | $154.6 | None |
| D&A | Not guided | $296.0 | $300.4 | $295.2 | $299.5 | $281.5 | $267.0 | None |
| Tax rate | About 23% | 23% normalized; 16.4% reported | 23% | 23% | 23% | 23% | 23% | None |
| GOJO conditions | At least $50 run-rate synergies; approximately 2.5× net leverage by end-calendar 2027 | Not applicable | $20 / 3.40× | $20 / 3.54× | $10 / 3.72× | $20 / 4.16× | $0 / 5.37× | Management targets, not signed customer receipts |

Source: [Clorox Q1 FY2027 results, “ERP Transition Impact” and “Fiscal Year 2027 Outlook”](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Reports-Q1-Fiscal-Year-2027-Results-Updates-Outlook/default.aspx); [Q1 FY2027 Form 10-Q, statements pp.3–6 and MD&A pp.20–24](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm); [GOJO acquisition presentation, p.3](https://s204.q4cdn.com/178752512/files/doc_presentations/2026/01/Clorox-Investor-Deck-1-22-2026.pdf). Retrieved/rechecked November 9, 2026, 16:03–16:18 CST.

Required deviation explanations:

- ERO revenue is **2.89% below** guidance midpoint and FIN is **7.87% below**. ERO assumes that litter weakness, retailer pressure and category-share losses become the outcome mechanism during P1. FIN assumes a coincident operating/refinancing deterioration. Both are complete alternative outcomes, not attempts to predict FY2027 guidance.
- HYG, RES, GOJ and ERO capex are respectively 52.0%, 49.4%, 33.0% and 21.8% above the annualized Q1 cash outlay. The quarterly run rate is only 1.99% of sales, while FY2022–FY2026 annual capex was 2.99%–3.53% of revenue. The forecasts use 2.5%–3.0% in P1, rather than treating one quarter’s spending cadence as permanent.
- All revenue forecasts remain within 10% of the latest-quarter run rate. D&A is also within 10%; FIN is 9.79% below it.

## Assumption register

| ID | Definition and units | Values and outcomes | Primary evidence | Uncertainty |
|---|---|---|---|---|
| A1 | Starting segment revenue, $m | H&W 3,050; Household 1,848; Lifestyle 1,161; International 1,141 | FY2026 plus Q1 FY2027 less Q1 FY2026; [FY2026 statements, Note 22](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Q1 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm) | Segment total is $7,200 versus $7,196 consolidated TTM because of a $4 prior-period corporate reconciliation |
| A2 | Segment growth | Annual values appear in each schedule | Current guidance, ERP-lap disclosure, category commentary, GOJO contribution and the outcome mechanisms | Professional Products is not separately reported, so its test series is modeled alongside H&W |
| A3 | Gross/EBIT margins | HYG fades to 44.0%/17.5%; RES 42.1%/15.5%; GOJ 39.4%/12.8%; ERO 34.0%/6.7% | FY2022–FY2026 margins, Q1 guidance, Household weakness, GOJO mix and management’s approximately 18% historical EBIT objective | Margin paths are judgments, not company guidance beyond FY2027 |
| A4 | D&A and capex | Outcome-specific annual ratios; terminal 3.2%/3.8% HYG, 3.1%/3.7% RES, 3.2%/3.6% GOJ, 3.0%/3.2% ERO | Five-year D&A 3.08%–3.68%; capex 2.99%–3.53%; [FY2026 and FY2023 cash-flow statements](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) | GOJO’s stand-alone maintenance capex is undisclosed |
| A5 | Operating NWC | Ending NWC equals outcome ratio × revenue; investment is change from prior balance | Five-year investment was volatile because of ERP and shipment timing | Ratios are judgments; reported operating NWC is unusually small |
| A6 | Other reinvestment | 0.1%–0.8% of sales depending on outcome and period | Glad IP payment establishes that non-capex reinvestment can be material; GOJO integration and packaging compliance require continuing investment | No company line-item guidance exists |
| A7 | Tax and NCI | Tax 23%; NCI 0.15% of revenue when pretax income is positive | FY2027 tax guidance and consolidated-attributable-income presentation | NCI percentage is a simplifying judgment |
| A8 | SBC | 0.7% of revenue, included in EBIT | TTM SBC $47 / revenue $7,196 = 0.65%; five-year range 0.71%–1.14% | No addback; forecast does not separately issue shares |
| A9 | Interest | HYG 4.1%→5.5%; RES 4.3%→5.8%; GOJ 5.0%→6.8%; ERO 5.5%→7.5%; FIN 7%→12% | Existing notes range 1.8%–5.25%, commercial paper is material, and FY2028–FY2031 maturities require refinancing; [FY2026 Note 13](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Q1 Note 6](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm) | Outcome spreads are judgments; no market quote enters |
| A10 | Financing share | `L=98.341277%` in every solvent period and terminal year | Latest debt and invested capital | High because post-GOJO book equity is small; management deleveraging targets do not override it |
| A11 | Asset roll-forward | 65% of D&A assigned to PP&E depreciation, 35% to intangible amortization | PP&E and acquired intangible balances are both material | Allocation is a judgment; it affects balance-sheet presentation, not owner cash |
| A12 | Impairments | GOJ $900 cumulative in P3; ERO $200 in P4; FIN $800 P2 and $1,700 P3 | GOJO purchase allocation and Clorox’s prior VMS impairment history | Noncash, excluded from EBIT paths to prevent double-counting normalized operating economics; used in balance sheet and partition tests |
| A13 | Terminal growth | HYG 2.5%; RES 2.0%; GOJ 1.5%; ERO 0.5% | Mature-category economics and the demonstrated outcome mechanisms | Judgments; all P10 growth rates are within about two points of terminal growth |
| A14 | Terminal returns | HYG 25.20%; RES 20.41%; GOJ 12.24%; ERO 6.79% implied RONC | Research classified established brand trust as structural; installed-base and patent benefits are only outcome-dependent | Only structural brand trust supports terminal excess returns. Separate patent or integration premiums are faded by P10 |
| A15 | Shares/excess assets | 121.555396m constant; $34 excess cash once | Q1 cover and Note 7; reported cash less $150 operating minimum | No buyback accretion; unreported balance-sheet stub remains a limitation |

## Partition tests

Ordered assignment remains FIN → GOJ → ERO → HYG → RES.

Test abbreviations used below:

- `S`: share loss or category-growth gap at or below negative one point.
- `M`: gross margin below 40% and Household margin below 10%.
- `C`: operating owner cash, with net borrowing excluded, below 6% of revenue.
- `E`: at least two of S/M/C, making the period a Core Erosion Year.
- `Syn`: modeled GOJO run-rate synergies; HYG requires at least $50 by P5.
- `Pro3`: trailing three-year Professional Products/ProCare organic CAGR; HYG requires at least 3% at P5 and P10.
- `Imp`: cumulative GOJO-related impairment; GOJ triggers at $500.
- `Fin`: financing-event flag.
- `Own`: the outcome-specific assignment test has become satisfied. For final-only outcomes, it remains zero until P10; HYG instead remains one only while all conditions due to date are satisfied.

# HYG — ProCare platform

H&W leads growth through GOJO retention and ProCare cross-selling; Household margins recover; EBIT reaches 18% in P5 before fading to 17.5%. The result is **$110.41 per share**, or **$102.69 with net borrowing set to zero**.

Bridge example, P1:

```text
715.2 NI + 300.4 D&A - 231.1 capex - 19.0 WC
- 23.1 other - 26.7 net borrowing = 715.7 owner cash
```

### Income and owner cash schedule

| P / end date | H&W | Household | Lifestyle | International | Revenue | GM | EBIT | Interest | Tax | Common NI | D&A | Capex | ΔWC | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 3,446.5 | 1,885.0 | 1,190.0 | 1,180.9 | 7,702.4 | 41.8% | 1,155.4 | 211.5 | 217.1 | 715.2 | 300.4 | 231.1 | 19.0 | 23.1 | (26.7) | 715.7 |
| 2 / 2028-11-09 | 3,653.3 | 1,932.1 | 1,225.7 | 1,228.2 | 8,039.3 | 42.5% | 1,286.3 | 220.6 | 245.1 | 808.5 | 305.5 | 241.2 | 19.4 | 24.1 | (20.4) | 808.8 |
| 3 / 2029-11-09 | 3,854.2 | 1,990.0 | 1,264.9 | 1,277.3 | 8,386.5 | 43.2% | 1,408.9 | 240.2 | 268.8 | 887.3 | 310.3 | 260.0 | 12.6 | 29.4 | (8.3) | 887.5 |
| 4 / 2030-11-09 | 4,046.9 | 2,049.7 | 1,305.4 | 1,325.8 | 8,727.9 | 43.8% | 1,527.4 | 255.1 | 292.6 | 966.5 | 314.2 | 279.3 | 13.2 | 34.9 | 12.9 | 966.3 |
| 5 / 2031-11-09 | 4,229.0 | 2,107.1 | 1,344.6 | 1,372.2 | 9,053.0 | 44.2% | 1,629.5 | 266.0 | 313.6 | 1,036.3 | 316.9 | 298.7 | 13.6 | 40.7 | 35.6 | 1,035.7 |
| 6 / 2032-11-09 | 4,398.2 | 2,161.9 | 1,382.2 | 1,416.2 | 9,358.5 | 44.4% | 1,703.3 | 273.0 | 329.0 | 1,087.2 | 318.2 | 318.2 | 4.6 | 46.8 | 50.5 | 1,086.4 |
| 7 / 2033-11-09 | 4,560.9 | 2,213.8 | 1,418.2 | 1,458.6 | 9,651.6 | 44.5% | 1,766.2 | 280.9 | 341.6 | 1,129.2 | 318.5 | 337.8 | 4.4 | 53.1 | 75.5 | 1,128.0 |
| 8 / 2034-11-09 | 4,716.0 | 2,262.5 | 1,452.2 | 1,499.5 | 9,930.2 | 44.5% | 1,807.3 | 290.2 | 348.9 | 1,153.2 | 322.7 | 357.5 | 4.2 | 59.6 | 96.9 | 1,151.6 |
| 9 / 2035-11-09 | 4,862.2 | 2,310.0 | 1,484.2 | 1,538.5 | 10,194.9 | 44.4% | 1,835.1 | 295.6 | 354.1 | 1,170.1 | 326.2 | 377.2 | 4.0 | 66.3 | 119.2 | 1,168.1 |
| 10 / 2036-11-09 | 4,998.3 | 2,356.2 | 1,513.8 | 1,576.9 | 10,445.4 | 44.0% | 1,827.9 | 302.1 | 350.9 | 1,159.2 | 334.3 | 396.9 | 3.8 | 73.1 | 137.2 | 1,156.9 |

Gross profit equals revenue × GM. EBIT includes all operating expenses and SBC. Common NI is after interest, tax and modeled NCI.

### Operating balance sheet

| P | NWC | PP&E | Intangibles | Goodwill | Other NOA | Invested capital | Debt | Net leverage | Operating owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 77.0 | 1,517.8 | 1,499.0 | 1,944.0 | 180.0 | 5,217.8 | 5,131.3 | 3.40× | 9.6% |
| 2 | 96.5 | 1,560.4 | 1,416.2 | 1,944.0 | 180.0 | 5,197.1 | 5,110.9 | 3.10× | 10.3% |
| 3 | 109.0 | 1,618.7 | 1,336.9 | 1,944.0 | 180.0 | 5,188.6 | 5,102.6 | 2.86× | 10.7% |
| 4 | 122.2 | 1,693.8 | 1,261.9 | 1,944.0 | 180.0 | 5,201.8 | 5,115.5 | 2.68× | 10.9% |
| 5 | 135.8 | 1,786.6 | 1,191.7 | 1,944.0 | 180.0 | 5,238.1 | 5,151.2 | 2.55× | 11.0% |
| 6 | 140.4 | 1,897.9 | 1,127.1 | 1,944.0 | 180.0 | 5,289.4 | 5,201.7 | 2.48× | 11.1% |
| 7 | 144.8 | 2,028.7 | 1,068.7 | 1,944.0 | 180.0 | 5,366.2 | 5,277.2 | 2.44× | 10.9% |
| 8 | 149.0 | 2,176.4 | 1,015.4 | 1,944.0 | 180.0 | 5,464.7 | 5,374.1 | 2.44× | 10.6% |
| 9 | 152.9 | 2,341.6 | 967.4 | 1,944.0 | 180.0 | 5,585.9 | 5,493.3 | 2.46× | 10.3% |
| 10 | 156.7 | 2,521.2 | 923.6 | 1,944.0 | 180.0 | 5,725.5 | 5,630.5 | 2.52× | 9.8% |

### Partition tests

| P | S | Category gap | GM / HH margin | C | E | Syn | Pro3 | Imp | Fin | HYG Own |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0.0% | 41.8% / 9.0% | 0 | 0 | 20 | n/a | 0 | 0 | 1 |
| 2 | 0 | 0.2% | 42.5% / 11.0% | 0 | 0 | 45 | n/a | 0 | 0 | 1 |
| 3 | 0 | 0.4% | 43.2% / 13.0% | 0 | 0 | 50 | 4.7% | 0 | 0 | **0** |
| 4 | 0 | 0.5% | 43.8% / 14.5% | 0 | 0 | 55 | 4.8% | 0 | 0 | 0 |
| 5 | 0 | 0.5% | 44.2% / 15.5% | 0 | 0 | 55 | 4.5% | 0 | 0 | 0 |
| 6 | 0 | 0.5% | 44.4% / 16.0% | 0 | 0 | 55 | 4.1% | 0 | 0 | 0 |
| 7 | 0 | 0.4% | 44.5% / 16.2% | 0 | 0 | 55 | 3.8% | 0 | 0 | 0 |
| 8 | 0 | 0.3% | 44.5% / 16.3% | 0 | 0 | 55 | 3.5% | 0 | 0 | 0 |
| 9 | 0 | 0.2% | 44.4% / 16.3% | 0 | 0 | 55 | 3.3% | 0 | 0 | 0 |
| 10 | 0 | 0.2% | 44.0% / 16.0% | 0 | 0 | 55 | 3.1% | 0 | 0 | 0 |

The P3 HYG pass becomes zero solely because leverage is 2.86× rather than no more than 2.50×.

### Terminal and valuation

| Terminal/P11 item | Value |
|---|---:|
| Revenue / growth | $10,706.5 / 2.5% |
| EBIT margin / common NI | 17.5% / $1,188.2 |
| D&A / capex | $342.6 / $406.8 |
| WC / other reinvestment | $3.9 / $74.9 |
| Net investment / net borrowing | $143.1 / $140.7 |
| Owner cash | $1,185.8 |
| Terminal value / PV | $17,515.7 / $7,218.0 |
| Terminal reinvestment rate | 9.92% |
| Implied RONC / balance-sheet incremental return | 25.20% / 24.59% |
| Terminal invested capital / overall ROIC | $5,868.6 / 25.20% |
| PV P1–P10 owner cash | $6,169.4 |
| Equity value including excess assets | $13,421.4 |
| Per share | **$110.41** |
| Net borrowing set to zero | $102.69 |
| `r - 100 bp` / `r + 100 bp` | $129.93 / $95.93 |
| P5 growth and ratios held thereafter | $133.72 |

# RES — Branded resilience

GOJO remains useful but does not become a separate growth platform. Mature brands grow modestly, gross margin settles near 42%, and EBIT peaks at 16%. Value is **$79.88 per share**, or **$74.64 without net borrowing**.

P1 bridge:

```text
663.0 + 295.2 - 227.1 - 10.1 - 15.1 - 42.2 = 663.7
```

### Income and owner cash schedule

| P / end date | H&W | Household | Lifestyle | International | Revenue | GM | EBIT | Interest | Tax | Common NI | D&A | Capex | ΔWC | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 3,355.0 | 1,866.5 | 1,178.4 | 1,169.5 | 7,569.4 | 41.5% | 1,097.6 | 221.8 | 201.4 | 663.0 | 295.2 | 227.1 | 10.1 | 15.1 | (42.2) | 663.7 |
| 2 / 2028-11-09 | 3,438.9 | 1,900.1 | 1,204.3 | 1,204.6 | 7,747.9 | 41.8% | 1,162.2 | 235.3 | 213.2 | 702.1 | 294.4 | 232.4 | 9.4 | 15.5 | (36.5) | 702.7 |
| 3 / 2029-11-09 | 3,524.8 | 1,938.1 | 1,233.2 | 1,240.7 | 7,936.9 | 42.1% | 1,222.3 | 254.0 | 222.7 | 733.7 | 293.7 | 246.0 | 1.9 | 19.8 | (25.5) | 734.1 |
| 4 / 2030-11-09 | 3,609.4 | 1,976.8 | 1,262.8 | 1,275.5 | 8,124.6 | 42.4% | 1,275.6 | 267.9 | 231.8 | 763.7 | 292.5 | 260.0 | 1.9 | 24.4 | (6.1) | 763.9 |
| 5 / 2031-11-09 | 3,692.5 | 2,014.4 | 1,290.6 | 1,308.7 | 8,306.1 | 42.6% | 1,320.7 | 277.6 | 239.9 | 790.7 | 290.7 | 274.1 | 1.8 | 29.1 | 14.0 | 790.5 |
| 6 / 2032-11-09 | 3,773.7 | 2,050.7 | 1,316.4 | 1,340.1 | 8,480.9 | 42.7% | 1,356.9 | 283.5 | 246.9 | 813.9 | 288.3 | 288.3 | 1.7 | 33.9 | 35.1 | 813.3 |
| 7 / 2033-11-09 | 3,852.9 | 2,085.5 | 1,341.4 | 1,369.5 | 8,649.5 | 42.6% | 1,375.3 | 290.5 | 249.5 | 822.3 | 285.4 | 302.7 | 1.7 | 38.9 | 56.9 | 821.3 |
| 8 / 2034-11-09 | 3,930.0 | 2,118.9 | 1,365.6 | 1,396.9 | 8,811.4 | 42.5% | 1,392.2 | 298.9 | 251.5 | 828.6 | 282.0 | 317.2 | 1.6 | 44.1 | 79.6 | 827.3 |
| 9 / 2035-11-09 | 4,004.7 | 2,150.7 | 1,388.8 | 1,423.5 | 8,967.6 | 42.3% | 1,407.9 | 303.5 | 254.0 | 836.9 | 282.5 | 327.3 | 1.6 | 46.6 | 91.5 | 835.4 |
| 10 / 2036-11-09 | 4,076.8 | 2,180.8 | 1,411.0 | 1,449.1 | 9,117.7 | 42.1% | 1,413.2 | 308.8 | 254.0 | 836.7 | 282.6 | 337.4 | 1.5 | 50.1 | 104.6 | 834.9 |

### Operating balance sheet

| P | NWC | PP&E | Intangibles | Goodwill | Other NOA | Invested capital | Debt | Net leverage | Operating owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 68.1 | 1,517.2 | 1,492.8 | 1,944.0 | 180.0 | 5,202.1 | 5,115.8 | 3.54× | 9.3% |
| 2 | 77.5 | 1,558.3 | 1,405.3 | 1,944.0 | 180.0 | 5,165.0 | 5,079.3 | 3.36× | 9.5% |
| 3 | 79.4 | 1,613.4 | 1,322.3 | 1,944.0 | 180.0 | 5,139.1 | 5,053.9 | 3.21× | 9.6% |
| 4 | 81.2 | 1,683.3 | 1,244.3 | 1,944.0 | 180.0 | 5,132.9 | 5,047.7 | 3.10× | 9.5% |
| 5 | 83.1 | 1,768.4 | 1,171.6 | 1,944.0 | 180.0 | 5,147.1 | 5,061.8 | 3.03× | 9.3% |
| 6 | 84.8 | 1,869.4 | 1,104.7 | 1,944.0 | 180.0 | 5,182.8 | 5,096.8 | 2.99× | 9.2% |
| 7 | 86.5 | 1,986.6 | 1,043.7 | 1,944.0 | 180.0 | 5,240.7 | 5,153.8 | 2.99× | 8.8% |
| 8 | 88.1 | 2,120.5 | 989.0 | 1,944.0 | 180.0 | 5,321.6 | 5,233.4 | 3.02× | 8.5% |
| 9 | 89.7 | 2,264.2 | 936.8 | 1,944.0 | 180.0 | 5,414.7 | 5,324.9 | 3.04× | 8.3% |
| 10 | 91.2 | 2,417.8 | 888.0 | 1,944.0 | 180.0 | 5,521.0 | 5,429.5 | 3.09× | 8.0% |

### Partition tests

| P | S | Gap | GM / HH margin | C | E | Syn | Pro3 | Imp | Fin | RES Own |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | (0.5%) | 41.5% / 8.0% | 0 | 0 | 20 | n/a | 0 | 0 | 0 |
| 2 | 0 | 0.0% | 41.8% / 9.5% | 0 | 0 | 45 | n/a | 0 | 0 | 0 |
| 3 | 0 | 0.1% | 42.1% / 11.0% | 0 | 0 | 50 | 2.2% | 0 | 0 | 0 |
| 4 | 0 | 0.1% | 42.4% / 12.0% | 0 | 0 | 50 | 2.2% | 0 | 0 | 0 |
| 5 | 0 | 0.1% | 42.6% / 12.5% | 0 | 0 | 50 | 2.0% | 0 | 0 | 0 |
| 6 | 0 | 0.1% | 42.7% / 13.0% | 0 | 0 | 50 | 2.0% | 0 | 0 | 0 |
| 7 | 0 | 0.0% | 42.6% / 13.0% | 0 | 0 | 50 | 2.0% | 0 | 0 | 0 |
| 8 | 0 | 0.0% | 42.5% / 13.0% | 0 | 0 | 50 | 1.9% | 0 | 0 | 0 |
| 9 | 0 | 0.0% | 42.3% / 12.8% | 0 | 0 | 50 | 1.9% | 0 | 0 | 0 |
| 10 | 0 | 0.0% | 42.1% / 12.5% | 0 | 0 | 50 | 1.8% | 0 | 0 | **1** |

RES is the residual because Pro3 never reaches HYG’s 3% threshold and no earlier downside trigger occurs.

### Terminal and valuation

| Terminal/P11 item | Value |
|---|---:|
| Revenue / growth | $9,300.0 / 2.0% |
| EBIT margin / common NI | 15.5% / $853.5 |
| D&A / capex | $288.3 / $344.1 |
| WC / other reinvestment | $1.8 / $51.2 |
| Net investment / net borrowing | $108.8 / $107.0 |
| Owner cash | $851.7 |
| Terminal value / PV | $11,715.6 / $4,827.9 |
| Reinvestment rate / implied RONC | 9.80% / 20.41% |
| Balance-sheet incremental return | 20.01% |
| Terminal invested capital / overall ROIC | $5,629.8 / 20.10% |
| PV P1–P10 owner cash | $4,848.5 |
| Equity value including excess assets | $9,710.3 |
| Per share | **$79.88** |
| Net borrowing set to zero | $74.64 |
| `r - 100 bp` / `r + 100 bp` | $92.54 / $70.28 |
| P5 growth and ratios held thereafter | $85.53 |

# GOJ — GOJO overhang

Professional Products contracts, synergies stall at $30 and $900 of cumulative GOJO impairment triggers GOJ in P3. Core brands remain broadly viable. Value is **$51.36**, or **$47.90 without net borrowing**.

P1 bridge:

```text
568.5 + 299.5 - 202.2 - (-5.6) - 7.5 - 93.9 = 570.1
```

### Income and owner cash schedule

| P / end date | H&W | Household | Lifestyle | International | Revenue | GM | EBIT | Interest | Tax | Common NI | D&A | Capex | ΔWC | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 3,294.0 | 1,857.2 | 1,172.6 | 1,163.8 | 7,487.7 | 40.8% | 1,010.8 | 257.9 | 173.2 | 568.5 | 299.5 | 202.2 | (5.6) | 7.5 | (93.9) | 570.1 |
| 2 / 2028-11-09 | 3,261.1 | 1,875.8 | 1,190.2 | 1,192.9 | 7,520.0 | 39.8% | 925.0 | 278.5 | 148.7 | 486.5 | 300.8 | 195.5 | (7.3) | 7.5 | (103.3) | 488.2 |
| 3 / 2029-11-09 | 3,195.8 | 1,898.3 | 1,211.6 | 1,222.7 | 7,528.5 | 39.2% | 865.8 | 297.7 | 130.7 | 426.2 | 293.6 | 195.7 | (7.5) | 7.5 | (96.2) | 427.8 |
| 4 / 2030-11-09 | 3,195.8 | 1,924.9 | 1,233.4 | 1,250.9 | 7,605.0 | 39.5% | 912.6 | 301.6 | 140.5 | 459.1 | 289.0 | 205.3 | 0.4 | 11.4 | (70.7) | 460.3 |
| 5 / 2031-11-09 | 3,211.8 | 1,953.8 | 1,255.6 | 1,278.4 | 7,699.6 | 39.8% | 962.5 | 306.8 | 150.8 | 493.3 | 284.9 | 215.6 | 0.5 | 15.4 | (52.5) | 494.2 |
| 6 / 2032-11-09 | 3,243.9 | 1,983.1 | 1,277.0 | 1,303.9 | 7,807.9 | 40.0% | 999.4 | 308.2 | 159.0 | 520.5 | 281.1 | 226.4 | 0.5 | 23.4 | (30.2) | 521.0 |
| 7 / 2033-11-09 | 3,282.9 | 2,012.8 | 1,298.7 | 1,328.7 | 7,923.1 | 40.0% | 1,030.0 | 310.9 | 165.4 | 541.8 | 277.3 | 237.7 | 0.6 | 31.7 | (7.2) | 541.9 |
| 8 / 2034-11-09 | 3,328.8 | 2,043.0 | 1,319.5 | 1,352.6 | 8,043.9 | 39.8% | 1,045.7 | 315.2 | 168.0 | 550.5 | 273.5 | 257.4 | 0.6 | 40.2 | 24.3 | 550.0 |
| 9 / 2035-11-09 | 3,378.8 | 2,073.7 | 1,340.6 | 1,375.6 | 8,168.6 | 39.6% | 1,053.8 | 321.5 | 168.4 | 551.6 | 269.6 | 277.7 | 0.6 | 53.1 | 60.9 | 550.5 |
| 10 / 2036-11-09 | 3,429.4 | 2,104.8 | 1,360.7 | 1,397.6 | 8,292.5 | 39.4% | 1,061.4 | 325.7 | 169.2 | 554.1 | 265.4 | 298.5 | 0.6 | 66.3 | 98.5 | 552.4 |

### Operating balance sheet

| P | NWC | PP&E | Intangibles | Goodwill | Other NOA | Invested capital | Debt | Net leverage | Operating owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 52.4 | 1,489.5 | 1,483.7 | 1,944.0 | 180.0 | 5,149.6 | 5,064.1 | 3.72× | 8.9% |
| 2 | 45.1 | 1,489.5 | 1,385.9 | 1,944.0 | 180.0 | 5,044.5 | 4,960.8 | 3.90× | 7.9% |
| 3 | 37.6 | 1,494.4 | 990.7 | 1,344.0 | 180.0 | 4,046.7 | 4,864.6 | 4.04× | 7.0% |
| 4 | 38.0 | 1,511.9 | 900.9 | 1,344.0 | 180.0 | 3,974.8 | 4,794.0 | 3.84× | 7.0% |
| 5 | 38.5 | 1,542.3 | 816.6 | 1,344.0 | 180.0 | 3,921.4 | 4,741.4 | 3.65× | 7.1% |
| 6 | 39.0 | 1,586.0 | 741.7 | 1,344.0 | 180.0 | 3,890.7 | 4,711.2 | 3.54× | 7.1% |
| 7 | 39.6 | 1,643.5 | 676.3 | 1,344.0 | 180.0 | 3,883.4 | 4,704.0 | 3.46× | 6.9% |
| 8 | 40.2 | 1,723.1 | 620.8 | 1,344.0 | 180.0 | 3,908.1 | 4,728.3 | 3.44× | 6.5% |
| 9 | 40.8 | 1,825.6 | 579.5 | 1,344.0 | 180.0 | 3,970.0 | 4,789.2 | 3.48× | 6.0% |
| 10 | 41.5 | 1,951.7 | 553.0 | 1,344.0 | 180.0 | 4,070.1 | 4,887.7 | 3.55× | 5.5% |

### Partition tests

| P | S | Gap | GM / HH margin | C | E | Syn | Pro3 | Imp | Fin | GOJ Own |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0.0% | 40.8% / 7.5% | 0 | 0 | 10 | n/a | 0 | 0 | 0 |
| 2 | 0 | 0.0% | 39.8% / 8.0% | 0 | 0 | 20 | n/a | 0 | 0 | 0 |
| 3 | 0 | 0.0% | 39.2% / 8.5% | 0 | 0 | 25 | (2.3%) | **900** | 0 | **1** |
| 4 | 0 | 0.0% | 39.5% / 9.0% | 0 | 0 | 30 | (1.7%) | 900 | 0 | 1 |
| 5 | 0 | 0.0% | 39.8% / 9.5% | 0 | 0 | 30 | (0.5%) | 900 | 0 | 1 |
| 6 | 0 | 0.0% | 40.0% / 10.0% | 0 | 0 | 30 | 0.5% | 900 | 0 | 1 |
| 7 | 0 | 0.0% | 40.0% / 10.2% | 0 | 0 | 30 | 0.9% | 900 | 0 | 1 |
| 8 | 0 | 0.0% | 39.8% / 10.3% | 0 | 0 | 30 | 1.2% | 900 | 0 | 1 |
| 9 | 0 | 0.0% | 39.6% / 10.3% | 1 | 0 | 30 | 1.4% | 900 | 0 | 1 |
| 10 | 0 | 0.0% | 39.4% / 10.2% | 1 | 0 | 30 | 1.5% | 900 | 0 | 1 |

The $900 impairment triggers GOJ before any later ERO consideration.

### Terminal and valuation

| Terminal/P11 item | Value |
|---|---:|
| Revenue / growth | $8,416.9 / 1.5% |
| EBIT margin / common NI | 12.8% / $561.0 |
| D&A / capex | $269.3 / $303.0 |
| WC / other reinvestment | $0.6 / $67.3 |
| Net investment / net borrowing | $101.6 / $99.9 |
| Owner cash | $559.3 |
| Terminal value / PV | $7,198.7 / $2,966.5 |
| Reinvestment rate / implied RONC | 12.25% / 12.24% |
| Balance-sheet incremental return | 12.06% |
| Terminal invested capital / overall ROIC | $4,171.7 / 20.38% |
| PV P1–P10 owner cash | $3,242.3 |
| Equity value including excess assets | $6,242.8 |
| Per share | **$51.36** |
| Net borrowing set to zero | $47.90 |
| `r - 100 bp` / `r + 100 bp` | $58.89 / $45.55 |
| P5 growth and ratios held thereafter | $50.69 |

# ERO — Brand erosion

Retailer power, substitution and value seeking produce persistent category underperformance. Household margins fall to 2%, operating owner cash falls below 6% from P3 and the P10 persistence test is satisfied. Value is **$14.94**, versus **$15.04 without net borrowing**; zero borrowing is slightly higher because the common financing rule adds debt as investment resumes late in the forecast.

P1 bridge:

```text
454.8 + 281.5 - 185.2 - (-21.0) - 7.4 - 108.0 = 456.7
```

### Income and owner cash schedule

| P / end date | H&W | Household | Lifestyle | International | Revenue | GM | EBIT | Interest | Tax | Common NI | D&A | Capex | ΔWC | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 3,294.0 | 1,811.0 | 1,149.4 | 1,152.4 | 7,406.8 | 39.8% | 888.8 | 283.7 | 139.2 | 454.8 | 281.5 | 185.2 | (21.0) | 7.4 | (108.0) | 456.7 |
| 2 / 2028-11-09 | 3,261.1 | 1,756.7 | 1,126.4 | 1,158.2 | 7,302.3 | 38.5% | 766.7 | 303.0 | 106.7 | 346.1 | 270.2 | 175.3 | (7.8) | 7.3 | (93.9) | 347.7 |
| 3 / 2029-11-09 | 3,212.1 | 1,704.0 | 1,103.9 | 1,158.2 | 7,178.2 | 37.5% | 681.9 | 322.1 | 82.7 | 266.3 | 258.4 | 172.3 | (7.7) | 7.2 | (85.2) | 267.7 |
| 4 / 2030-11-09 | 3,164.0 | 1,661.4 | 1,084.0 | 1,152.4 | 7,061.8 | 36.5% | 614.4 | 331.2 | 65.1 | 207.4 | 247.2 | 169.5 | (7.4) | 7.1 | (76.7) | 208.7 |
| 5 / 2031-11-09 | 3,132.3 | 1,628.2 | 1,067.7 | 1,146.6 | 6,974.9 | 35.8% | 558.0 | 335.6 | 51.2 | 160.8 | 237.1 | 174.4 | (7.1) | 7.0 | (61.9) | 161.8 |
| 6 / 2032-11-09 | 3,116.7 | 1,603.8 | 1,057.1 | 1,146.6 | 6,924.1 | 35.2% | 519.3 | 340.7 | 41.1 | 127.1 | 228.5 | 180.0 | (7.0) | 6.9 | (47.7) | 127.9 |
| 7 / 2033-11-09 | 3,116.7 | 1,587.7 | 1,051.8 | 1,148.9 | 6,905.1 | 34.8% | 497.2 | 342.0 | 35.7 | 109.1 | 221.0 | 186.4 | 0.0 | 8.3 | (25.8) | 109.6 |
| 8 / 2034-11-09 | 3,122.9 | 1,579.8 | 1,051.8 | 1,152.4 | 6,906.8 | 34.5% | 483.5 | 344.7 | 31.9 | 96.5 | 214.1 | 200.3 | 0.0 | 9.7 | (4.1) | 96.5 |
| 9 / 2035-11-09 | 3,132.3 | 1,579.8 | 1,053.9 | 1,157.0 | 6,922.9 | 34.2% | 470.8 | 349.1 | 28.0 | 83.3 | 207.7 | 214.6 | 0.0 | 11.1 | 17.7 | 83.0 |
| 10 / 2036-11-09 | 3,144.8 | 1,582.9 | 1,057.0 | 1,162.8 | 6,947.5 | 34.0% | 465.5 | 350.4 | 26.5 | 78.2 | 208.4 | 222.3 | 0.0 | 12.5 | 26.0 | 77.7 |

### Operating balance sheet

| P | NWC | PP&E | Intangibles | Goodwill | Other NOA | Invested capital | Debt | Net leverage | Operating owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 37.0 | 1,484.2 | 1,489.9 | 1,944.0 | 180.0 | 5,135.2 | 5,050.0 | 4.16× | 7.6% |
| 2 | 29.2 | 1,483.9 | 1,402.6 | 1,944.0 | 180.0 | 5,039.7 | 4,956.1 | 4.60× | 6.0% |
| 3 | 21.5 | 1,488.2 | 1,319.4 | 1,944.0 | 180.0 | 4,953.1 | 4,870.9 | 4.98× | 4.9% |
| 4 | 14.1 | 1,497.0 | 1,039.9 | 1,944.0 | 180.0 | 4,675.0 | 4,794.2 | 5.35× | 4.0% |
| 5 | 7.0 | 1,517.2 | 963.9 | 1,944.0 | 180.0 | 4,612.1 | 4,732.3 | 5.72× | 3.2% |
| 6 | 0.0 | 1,548.7 | 890.8 | 1,944.0 | 180.0 | 4,563.6 | 4,684.6 | 6.02× | 2.5% |
| 7 | 0.0 | 1,591.5 | 821.8 | 1,944.0 | 180.0 | 4,537.3 | 4,658.8 | 6.23× | 2.0% |
| 8 | 0.0 | 1,652.7 | 756.5 | 1,944.0 | 180.0 | 4,533.2 | 4,654.7 | 6.41× | 1.5% |
| 9 | 0.0 | 1,732.3 | 694.9 | 1,944.0 | 180.0 | 4,551.2 | 4,672.4 | 6.62× | 0.9% |
| 10 | 0.0 | 1,819.1 | 634.5 | 1,944.0 | 180.0 | 4,577.6 | 4,698.3 | 6.70× | 0.7% |

### Partition tests

| P | S | Gap | GM / HH margin | C | E | Syn | Pro3 | Imp | Fin | ERO Own |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | (1.2%) | 39.8% / 6.0% | 0 | 1 | 20 | n/a | 0 | 0 | 0 |
| 2 | 1 | (1.5%) | 38.5% / 5.0% | 0 | 1 | 45 | n/a | 0 | 0 | 0 |
| 3 | 1 | (1.8%) | 37.5% / 4.0% | 1 | 1 | 50 | 3.3% | 0 | 0 | 0 |
| 4 | 1 | (1.8%) | 36.5% / 3.5% | 1 | 1 | 50 | 3.4% | 200 | 0 | 0 |
| 5 | 1 | (1.6%) | 35.8% / 3.0% | 1 | 1 | 50 | 3.2% | 200 | 0 | 0 |
| 6 | 1 | (1.5%) | 35.2% / 2.5% | 1 | 1 | 50 | 3.0% | 200 | 0 | 0 |
| 7 | 1 | (1.4%) | 34.8% / 2.0% | 1 | 1 | 50 | 2.8% | 200 | 0 | 0 |
| 8 | 1 | (1.3%) | 34.5% / 2.0% | 1 | 1 | 50 | 2.5% | 200 | 0 | 0 |
| 9 | 1 | (1.2%) | 34.2% / 2.0% | 1 | 1 | 50 | 2.2% | 200 | 0 | 0 |
| 10 | 1 | (1.2%) | 34.0% / 2.0% | 1 | 1 | 50 | 2.1% | 200 | 0 | **1** |

All P6–P10 periods are Core Erosion Years and P10 is one, satisfying the final persistence test. The $200 impairment remains below GOJ’s $500 prior-order threshold.

### Terminal and valuation

| Terminal/P11 item | Value |
|---|---:|
| Revenue / growth | $6,982.3 / 0.5% |
| EBIT margin / common NI | 6.7% / $78.4 |
| D&A / capex | $209.5 / $223.4 |
| WC / other reinvestment | $0.0 / $12.6 |
| Net investment / net borrowing | $26.5 / $26.1 |
| Owner cash | $78.0 |
| Terminal value / PV | $889.1 / $366.4 |
| Reinvestment rate / implied RONC | 7.37% / 6.79% |
| Balance-sheet incremental return | 6.75% |
| Terminal invested capital / overall ROIC | $4,604.1 / 7.87% |
| PV P1–P10 owner cash | $1,415.6 |
| Equity value including excess assets | $1,816.0 |
| Per share | **$14.94** |
| Net borrowing set to zero | $15.04 |
| `r - 100 bp` / `r + 100 bp` | $16.01 / $14.06 |
| P5 growth and ratios held thereafter | $17.87 |

# FIN — Financing break

A combined sales, margin, impairment and refinancing shock raises the effective opening-debt rate to 12%, causes negative pretax income and produces a qualifying financing event at P3. Common recovery is **zero**, a judgment reflecting debt of $4,669.8 at the event against severely impaired operating assets.

P1 bridge:

```text
198.4 + 267.0 - 154.6 - (-36.9) - 0.0 - 146.9 = 200.9
```

### Pre-event schedule and post-event disposition

| P / end date | Revenue | GM | EBIT | Interest | Tax | Common NI | D&A | Capex | ΔWC | Net borrowing | Owner cash | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 7,026.9 | 38.0% | 632.4 | 361.1 | 62.4 | 198.4 | 267.0 | 154.6 | (36.9) | (146.9) | 200.9 | 5,011.1 |
| 2 / 2028-11-09 | 6,372.3 | 34.0% | 254.9 | 451.0 | 0.0 | (196.1) | 235.8 | 95.6 | (21.1) | (158.6) | (193.4) | 4,852.5 |
| 3 / 2029-11-09 | 5,309.1 | 30.0% | (106.2) | 582.3 | 0.0 | (688.5) | 185.8 | 53.1 | (53.1) | (182.7) | (685.4) | 4,669.8 |
| 4 / 2030-11-09 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4,669.8 |
| 5 / 2031-11-09 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4,669.8 |
| 6 / 2032-11-09 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4,669.8 |
| 7 / 2033-11-09 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4,669.8 |
| 8 / 2034-11-09 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4,669.8 |
| 9 / 2035-11-09 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4,669.8 |
| 10 / 2036-11-09 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 4,669.8 |

### Operating balance sheet and tests

| P | Invested capital | Net leverage | Operating owner-cash margin | Cumulative impairment | Fin | FIN Own |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 5,095.6 | 5.37× | 4.9% | 0 | 0 | 0 |
| 2 | 4,134.4 | 9.51× | (0.5%) | 800 | 0 | 0 |
| 3 | 2,248.6 | 56.33× | (9.5%) | 2,500 | **1** | **1** |
| 4 | 2,248.6 | n/m | 0.0% | 2,500 | 1 | 1 |
| 5 | 2,248.6 | n/m | 0.0% | 2,500 | 1 | 1 |
| 6 | 2,248.6 | n/m | 0.0% | 2,500 | 1 | 1 |
| 7 | 2,248.6 | n/m | 0.0% | 2,500 | 1 | 1 |
| 8 | 2,248.6 | n/m | 0.0% | 2,500 | 1 | 1 |
| 9 | 2,248.6 | n/m | 0.0% | 2,500 | 1 | 1 |
| 10 | 2,248.6 | n/m | 0.0% | 2,500 | 1 | 1 |

The pre-event owner shortfalls are included as negative receipts. P4–P10 operations and terminal value are zero; no separate sale proceeds are assumed.

| Valuation item | Value |
|---|---:|
| PV pre-event owner cash | $(503.5) |
| Common recovery / terminal value | $0.0 |
| Excess assets before distress consumption | $34.0 |
| Unfloored equity value | **$(469.5)** |
| Unfloored per share | **$(3.86)** |
| Reported value after common-equity floor | **$0.00** |
| Zero-borrow / rate sensitivities | $0.00 |

## Terminal-value comparison

Terminal value uses `P11 owner cash / (r − g)` and is discounted ten periods. The terminal borrowing share equals the P10 financing share.

| ID | P10 growth | Terminal growth | Terminal EBIT margin | Implied RONC | RONC versus 9.27% hurdle | PV terminal / total equity |
|---|---:|---:|---:|---:|---|---:|
| HYG | 2.5% | 2.5% | 17.5% | 25.20% | Above; supported only by structural brand trust after outcome-dependent ProCare benefits fade | 55.0% |
| RES | 1.7% | 2.0% | 15.5% | 20.41% | Above; structural brand trust and retained demand | 49.7% |
| GOJ | 1.5% | 1.5% | 12.8% | 12.24% | Modestly above; surviving core brand trust, not failed GOJO economics | 47.5% |
| ERO | 0.4% | 0.5% | 6.7% | 6.79% | Below hurdle; no excess-return moat assumed | 20.2% |
| FIN | n/a | n/a | n/a | n/a | No going-concern terminal value | 0% |

## Source register

Unless a different time is stated, company sources were retrieved or rechecked November 9, 2026 at 16:03 CST; rate sources were rechecked at 16:18 CST.

| Publisher and source | Precise locator |
|---|---|
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | 2026 table, 11/06/2026 row, 10-year column |
| Aswath Damodaran, [Implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 ERP update, trailing 12-month adjusted payout |
| SEC/Clorox, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630.htm) | Items 1, 1A, 7, 8 and 9A |
| SEC/Clorox, [FY2026 audited statements](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) | Statements pp.27–31; Notes 2, 13 and 22; five-year margin, capex, D&A and debt history |
| SEC/Clorox, [Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm) | Cover; statements pp.3–6; Notes 6, 7 and 11; MD&A pp.20–24 |
| Clorox, [Q1 FY2027 results and outlook](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Reports-Q1-Fiscal-Year-2027-Results-Updates-Outlook/default.aspx) | Q1 results, ERP Transition Impact, FY2027 Outlook and non-GAAP reconciliations |
| Clorox, [GOJO acquisition presentation](https://s204.q4cdn.com/178752512/files/doc_presentations/2026/01/Clorox-Investor-Deck-1-22-2026.pdf) | pp.3–9: price, leverage objective, synergies, installed base and patents |
| Clorox, [Official launch of Clorox Purell ProCare](https://investors.thecloroxcompany.com/news/news-details/2026/The-Clorox-Company-Announces-the-Official-Launch-of-Clorox-Purell-ProCare/default.aspx) | Unified commercial organization, product offering and distributor network |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — First model valuation; HYG central path misses its P3 leverage partition test under required common `L` | HYG | 23% → 23% | Not previously modeled → **$110.41** |
| M2 — First model valuation of mature branded-resilience path | RES | 45% → 45% | Not previously modeled → **$79.88** |
| M3 — First model valuation with $900 GOJO impairment trigger | GOJ | 15% → 15% | Not previously modeled → **$51.36** |
| M4 — First model valuation with persistent Core Erosion Years | ERO | 15% → 15% | Not previously modeled → **$14.94** |
| M5 — P3 financing event produces negative unfloored common value; zero floor binds | FIN | 2% → 2% | Not previously modeled → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| HYG | ProCare platform | 23% | **$110.41** |
| RES | Branded resilience | 45% | **$79.88** |
| GOJ | GOJO overhang | 15% | **$51.36** |
| ERO | Brand erosion | 15% | **$14.94** |
| FIN | Financing break | 2% | **$0.00** |