Constants — `r = 0.0515 + 0.0441 = 0.0956` without intermediate rounding: 5.15% U.S. Treasury nominal 10-year par yield observed November 13, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/13/26 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus 4.41% November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 15, 2026; diluted shares **190.684646m**; excess assets **$1,692.552m**; `L = $10,037.360m debt / $37,485.555m invested capital = 26.77660768%`; schedules are USD millions except per-share amounts, dates and rates. Sources retrieved November 15, 2026, approximately 09:50–10:02 CST.

# Synopsys model-stage DCF

The reproducible decimal-arithmetic workbook is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SNPS/SNPS-20261115T151639Z-010e/workings/03-model-dcf.ps1:1). It verifies `0.1 + 0.2 = 0.3`, all owner-cash identities, segment totals, balance-sheet roll-forwards and the 1.000000000 probability sum.

Labels: **S** is sourced fact, **D** is derived, and **J** is judgment. Every schedule figure is D from the stated S and J inputs.

## Prominent baseline correction

Research’s **$2,107.669m** excess-assets figure combined July 31 cash with an October ASR-adjusted share count. That is not valuation-date consistent. The corrected estimate is:

| Excess-assets bridge | Amount | Classification |
|---|---:|---|
| July 31 excess cash and investments above the $1.5bn operating minimum | 2,107.669 | D/J |
| Estimated Q4 FY2026 FCF: 2,600 guide − (2,298.603 nine-month CFO − 156.089 nine-month capex) | 457.486 | D from approximate guidance |
| November 1–15 FY2027 FCF accrual: 3,100 × 15/365 | 127.397 | D/J; even timing assumed |
| October 5 ASR cash payment | (1,000.000) | S |
| **Valuation-date excess assets** | **1,692.552** | **D/J** |

Synopsys’s October 5 Form 8-K reports the $1bn ASR, while its exhibit reports an initial delivery of approximately 1.735m shares. [Synopsys, October 5, 2026 Form 8-K, Item 8.01 and Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/883241/000119312526413359/d830308d8k.htm). The approximate FCF guides make the correction more valuation-date consistent but not a reported cash balance. A $127.397m error in the 15-day accrual changes value by about $0.67 per share.

Outcome definitions and probabilities are unchanged. This stage supplies their first per-share values, so there is no outcome-value change log.

## Method and timing

Period 1 ends November 15, 2027. It contains 77 remaining days of FY2027 Q1, all of Q2–Q4, and 15 days of FY2028 Q1. Mechanically, each forecast period is 350/365 of one fiscal year plus 15/365 of the following year. Cash is received at each period end; no half-year convention is used.

Normalized net income:

- excludes discrete restructuring and acquisition/divestiture charges;
- retains SBC as an expense;
- retains acquired-intangible amortization in operating income;
- adds D&A back only in the owner-cash bridge;
- excludes income on separately valued excess assets.

Owner cash is:

`normalized NI attributable to common + D&A − capex − WC investment − other identified reinvestment + net borrowing`

Aggregate operating invested capital rolls as:

`closing IC = opening IC + capex − D&A + WC investment + other reinvestment`

Debt rolls as:

`closing debt = opening debt + L × net investment`

Terminal value at period 10 is `period-11 owner cash / (r − g)`. Shares remain fixed; no buyback accretion, acquisition expenditure or dividend is separately forecast.

## Evidence anchors

The July 2026 10-Q reports Q3 revenue of $2,476.822m, operating income of $357.491m, Q3 restructuring of $2.164m, acquisition/divestiture expense of $22.850m, nine-month D&A of $1,362.021m, six-month D&A of $907.177m, nine-month capex of $156.089m and six-month capex of $89.518m. It also reports the segment reconciliation, debt, amortization schedule and 20.2% Q3 tax rate. [Synopsys, July 31, 2026 Form 10-Q, statements pp. 1–7; Notes 6, 10, 11, 17 and 19](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm).

Management’s FY2027 guide is $11.1–$11.2bn revenue, 20.7% reported GAAP operating margin, $1.540–$1.550bn acquired amortization, $0.960–$0.980bn SBC, $50–$100m restructuring, 18% non-GAAP tax, approximately $500m capex and approximately $3.1bn FCF. Its FY2026–30 objectives are approximately 15% company growth, at least 13% EDA growth, at least 10% S&A growth and at least 17% Design IP growth. [Synopsys, “2026 Investor Day,” FY2027 targets and GAAP reconciliation tables](https://news.synopsys.com/2026-09-30-Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day).

### Historical ratios

| Fiscal year | Operating margin | D&A/revenue | Capex/revenue | Narrow WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | 17.48% | 4.84% | 2.23% | −8.01% | 8.21% |
| 2022 | 22.87% | 4.49% | 2.69% | −0.79% | 9.03% |
| 2023 | 23.94% | 3.67% | 3.50% | 6.61% | 9.65% |
| 2024 | 22.13% | 4.55% | 2.25% | 6.02% | 10.74% |
| 2025 | 12.97% | 9.36% | 2.40% | −1.30% | 12.66% |
| TTM July 2026 | 11.43% | 19.23% | 2.02% | −2.02% | 10.09% |

These are D from Synopsys’s [FY2025 Form 10-K, statements and Notes 6–8, 13 and 18](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm), the [FY2022 Form 10-K, statements and restructuring note](https://www.sec.gov/Archives/edgar/data/883241/000088324122000017/snps-20221031.htm), and the latest 10-Q. FY2021–22 include the divested Software Integrity business; FY2023 onward uses the later continuing-operations presentation.

## Assumption register

### Outcome-specific operating assumptions

Percent sequences are periods 1–10 unless identified as fiscal segment-growth sequences.

| Definition | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| FY2027 starting segment revenue: EDA / S&A / other DA / IP | O1: 5,720 / 3,200 / 100 / 2,180; O2: 5,680 / 3,200 / 100 / 2,170; O3: 5,680 / 3,170 / 100 / 2,150; O4: 5,600 / 3,050 / 100 / 2,050; O5: 5,450 / 2,980 / 100 / 1,920 | Respective | J decomposition of $11.1–$11.2bn guidance. Synopsys reports Design Automation and Design IP, not separate EDA/S&A P&Ls. |
| EDA growth, FY2028–37 | O1: 14/14/13/11/9/7.5/6/5/4/3.5%; O2: 10/9/8/7/6/5/4.5/4/3.5/3.2%; O3: 9/8/8/7/6/5/4.5/4/3.5/3%; O4: 6/6/5/5/4.5/4/3.5/3/2.8/2.5%; O5: −2/−1/0/1/1.5/2/2/2/2/2% | Respective | J, bounded by management’s 13%+ objective and the weigh-stage mechanisms. |
| S&A growth, FY2028–37 | O1: 12/12/11/10/8/7/5.5/4.5/3.8/3.5%; O2: 8/8/7/6/5/4.5/4/3.5/3.2/3.2%; O3: 8/7/7/6/5/4.5/4/3.5/3/3%; O4: 1/2/2/3/3/3/2.8/2.5/2.5/2.5%; O5: 4/4/3/3/2.5/2.5/2/2/2/2% | Respective | J, against management’s 10%+ objective; O4 directly represents failed integration returns. |
| IP growth, FY2028–37 | O1: 18/18/17/15/12/10/8/6/4.5/3.5%; O2: 18/18/17/15/12/10/8/6/4/3.2%; O3: 10/9/8/8/7/6/5/4/3.2/3%; O4: 5/5/4/4/3.5/3/3/2.5/2.5/2.5%; O5: 0/0/1/1/1.5/2/2/2/2/2% | Respective | J. O2 is supported by the $1bn-plus multi-year Amazon licence-plus-royalty agreement but no annual allocation is disclosed. [Synopsys/Amazon announcement, highlights and agreement description](https://investor.synopsys.com/news/news-details/2026/Synopsys-and-Amazon-Announce-Strategic-Multi-year-IP-Agreement-for-Custom-Silicon-Collaboration-Also-Extends-to-Cloud-and-AI-Powered-Engineering/default.aspx). |
| Normalized GAAP operating margin | O1: 22/24.5/27/29/30.5/31.5/32/32.2/32/32%; O2: 21.6/23.5/25.5/27/28.2/29/29.6/30/30/30%; O3: 21.4/22.5/24/25/25.8/26.3/26.5/26.5/26.3/26%; O4: 17/17/18/18.5/19/19.2/19.2/19/19/19%; O5: 12/11/10/9/9/9.5/10/10/10/10% | Respective | J. Includes SBC and amortization; excludes discrete restructuring. |
| D&A | P1 $1,754.672m. Thereafter O1–O3 ratios: 13/11.2/9.5/8/6.5/5.2/4.3/3.5/3%; O4: 13/11/9/7/5.5/4.5/3.7/3/2.5%; O5: 13/10/7.5/5.5/4/3/2.5/2.2/2% | As stated | P1 D equals $1,545m guided acquired amortization plus $209.672m annualized Q3 non-acquired D&A. Later fade is J based on the filing’s $1,542.106m FY2027, $1,383.126m FY2028, $1,380.166m FY2029 and $1,374.666m FY2030 acquired-amortization schedule. |
| Capex | P1 O1 $505m; O2–O4 $500m; O5 $400m. P10 ratios: O1 3.5%, O2 3.3%, O3 3.0%, O4 2.8%, O5 3.0% | Respective | FY2027 guide is $500m versus historical 2.2%–3.5% of revenue. Later ratios fade toward history; O5 cuts spending initially but must restore maintenance investment. |
| WC investment | 10% of incremental revenue for O1/O4/O5; 12% for O2/O3 | As stated | J from volatile historical cash sources and uses. It does not perpetuate the TTM cash release. Revenue decline produces a release. |
| Other reinvestment | 0.5% of revenue O1–O4; 1.0% O5 | As stated | J proxy for net capitalized contract costs and other operating assets. O5 requires more remediation/retooling. |
| Tax | O1–O4: 18/18.5/19/19.5/20% then 20%; O5: 15/15/16/17/18% then 18% | As stated | FY2027 18% management target and 20.2% Q3 GAAP rate. O5’s lower early rate is J reflecting lower taxable income and credits. |
| Terminal growth | O1 3.5%; O2 3.2%; O3 3.0%; O4 2.5%; O5 2.0% | Respective | J. Period-10 segment growth is within approximately two points of each `g`. |

### Common financing and balance-sheet assumptions

| Assumption | Value | Evidence and uncertainty |
|---|---:|---|
| Opening operating assets | 44,023.079 | D from receivables, inventory, other current operating assets, PP&E, ROU assets, goodwill, intangibles and other long-term operating assets |
| Opening operating liabilities | 6,537.524 | D from payables/accruals, lease liabilities, deferred revenue and other long-term operating liabilities |
| Opening invested capital | 37,485.555 | D |
| Opening debt | 10,037.360 | S |
| `L` | 26.77660768% | D; held for all outcomes |
| Senior-note weighted effective rate | 5.2203% | D from the filing’s note principals and effective rates |
| Modeled debt-rate path | 5.30%, 5.40%, 5.50%, then 5.60% | J; includes other borrowing/hedge-cost amortization and sustainable refinancing |
| Diluted shares | 190.684646m | D/J: 191.636646m August 24 cover shares − 1.735m ASR delivery + 0.783m latest-quarter common-equivalent dilution |
| Minimum operating cash | 1,500 | J, unchanged from research |
| Excess-asset income | Zero | Required because excess assets are separately valued |

The filing reports fixed senior-note effective rates from 4.84% to 5.80%, $10,037.360m total debt, no outstanding term loan, and covenant compliance. [Synopsys July 2026 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm). No outcome contains primary evidence that lenders would change the financing share; O5 expressly assumes continued financing access rather than default. Therefore `L` remains common.

## Period 1 comparison

The normalized guidance margin is 21.4% D: 20.7% reported GAAP margin plus the guided 0.7% restructuring charge. Latest-quarter normalized margin is 15.443% D: `(357.491 + 2.164 + 22.850) / 2,476.822`. SBC and amortization remain expensed.

| ID | Line | Outcome | Guidance/derived guidance | Q3 annualized run rate excluding discrete one-offs | Management target or signed contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 11,264.940 | 11,150 | 9,907.288 | $1bn-plus Amazon agreement is multi-year; no P1 allocation |
| O1 | Normalized operating margin | 22.0% | 21.4%; 20.7% reported | 15.443% | 44.0% non-GAAP is not comparable |
| O1 | Capex | 505.000 | 500 | 266.284 | 500 |
| O1 | D&A | 1,754.672 | 1,754.672 D | 1,819.376 | Acquired amortization midpoint 1,545 |
| O1 | Tax | 18.0% | 18.0% non-GAAP | 20.2% | 18.0% |
| O2 | Revenue | 11,200.038 | 11,150 | 9,907.288 | Amazon amount is not annual revenue |
| O2 | Normalized operating margin | 21.6% | 21.4% | 15.443% | 44.0% non-GAAP is not comparable |
| O2 | Capex | 500.000 | 500 | 266.284 | 500 |
| O2 | D&A | 1,754.672 | 1,754.672 D | 1,819.376 | Acquired amortization midpoint 1,545 |
| O2 | Tax | 18.0% | 18.0% | 20.2% | 18.0% |
| O3 | Revenue | 11,140.389 | 11,150 | 9,907.288 | No separately quantified P1 contract |
| O3 | Normalized operating margin | 21.4% | 21.4% | 15.443% | 44.0% non-GAAP is not comparable |
| O3 | Capex | 500.000 | 500 | 266.284 | 500 |
| O3 | D&A | 1,754.672 | 1,754.672 D | 1,819.376 | Acquired amortization midpoint 1,545 |
| O3 | Tax | 18.0% | 18.0% | 20.2% | 18.0% |
| O4 | Revenue | 10,819.397 | 11,150 | 9,907.288 | No separately quantified P1 contract |
| O4 | Normalized operating margin | 17.0% | 21.4% | 15.443% | 44.0% non-GAAP is not comparable |
| O4 | Capex | 500.000 | 500 | 266.284 | 500 |
| O4 | D&A | 1,754.672 | 1,754.672 D | 1,819.376 | Acquired amortization midpoint 1,545 |
| O4 | Tax | 18.0% | 18.0% | 20.2% | 18.0% |
| O5 | Revenue | 10,450.419 | 11,150 | 9,907.288 | No separately quantified P1 contract |
| O5 | Normalized operating margin | 12.0% | 21.4% | 15.443% | 44.0% non-GAAP is not comparable |
| O5 | Capex | 400.000 | 500 | 266.284 | 500 |
| O5 | D&A | 1,754.672 | 1,754.672 D | 1,819.376 | Acquired amortization midpoint 1,545 |
| O5 | Tax | 15.0% | 18.0% | 20.2% | 18.0% |

Period-1 deviations requiring explanation:

- O1–O3 revenue is 12%–14% above the Q3 annualized rate because management’s FY2027 midpoint itself is 12.5% above that rate, and the model includes 15 days of the following fiscal year.
- O4 and O5 revenue are 3.0% and 6.3% below guidance because their mechanisms begin with integration disruption or commercial-tool erosion.
- O1–O3 normalized margins are substantially above the Q3 rate because FY2027 guidance already embeds restructuring savings and a full combined-company year. O1’s 22.0% is 2.8% above the normalized 21.4% guide, reflecting the outcome’s early cross-sell and utilization mechanism.
- O4’s 17% margin permits some cost savings but with integration friction; O5’s 12% reflects pricing and consumption pressure.
- Capex is far above Q3’s annualized rate because management specifically guides to $500m. O5 uses $400m because its mechanism includes investment cuts; this is 20% below the target and later reverses toward maintenance needs.
- O1–O4 use management’s 18% tax target. O5 uses 15% initially because lower taxable profit and credits become more influential; this is a J rather than company guidance.
- Cash generated or spent from July 31 through the valuation date is included in the corrected excess-assets bridge and excluded from forecast receipts, preventing double counting.

# Outcome schedules

## O1 — Converged platform

Integrated EDA, simulation and agentic workflows become a paid layer, with Design IP also participating. Value is **$352.87 per share**, or **$351.24** with net borrowing set to zero.

| P | End | EDA | S&A | Other DA | DA revenue | IP revenue | Total | Op margin | Op income | Interest | Pretax | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 5,752.91 | 3,215.78 | 100.12 | 9,068.81 | 2,196.13 | 11,264.94 | 22.0% | 2,478.29 | 531.98 | 1,946.31 | 350.34 | 1,595.97 |
| 2 | 2028-11-15 | 6,558.32 | 3,601.67 | 103.13 | 10,263.12 | 2,591.43 | 12,854.55 | 24.5% | 3,149.36 | 527.00 | 2,622.36 | 485.14 | 2,137.22 |
| 3 | 2029-11-15 | 7,473.43 | 4,032.23 | 106.22 | 11,611.87 | 3,056.64 | 14,668.51 | 27.0% | 3,960.50 | 523.96 | 3,436.54 | 652.94 | 2,783.60 |
| 4 | 2030-11-15 | 8,438.07 | 4,473.94 | 109.41 | 13,021.41 | 3,573.35 | 16,594.76 | 29.0% | 4,812.48 | 522.13 | 4,290.35 | 836.62 | 3,453.73 |
| 5 | 2031-11-15 | 9,358.59 | 4,917.31 | 112.69 | 14,388.59 | 4,104.31 | 18,492.90 | 30.5% | 5,640.33 | 512.82 | 5,127.51 | 1,025.50 | 4,102.01 |
| 6 | 2032-11-15 | 10,194.60 | 5,308.51 | 116.07 | 15,619.18 | 4,593.07 | 20,212.26 | 31.5% | 6,366.86 | 505.69 | 5,861.17 | 1,172.23 | 4,688.94 |
| 7 | 2033-11-15 | 10,952.46 | 5,676.62 | 119.55 | 16,748.63 | 5,048.24 | 21,796.88 | 32.0% | 6,975.00 | 501.60 | 6,473.40 | 1,294.68 | 5,178.72 |
| 8 | 2034-11-15 | 11,604.85 | 5,986.38 | 123.14 | 17,714.36 | 5,447.64 | 23,162.00 | 32.2% | 7,458.16 | 500.71 | 6,957.46 | 1,391.49 | 5,565.97 |
| 9 | 2035-11-15 | 12,180.09 | 6,253.97 | 126.83 | 18,560.89 | 5,770.95 | 24,331.84 | 32.0% | 7,786.19 | 502.06 | 7,284.13 | 1,456.83 | 5,827.30 |
| 10 | 2036-11-15 | 12,664.70 | 6,490.82 | 130.64 | 19,286.16 | 6,028.16 | 25,314.32 | 32.0% | 8,100.58 | 505.64 | 7,594.95 | 1,518.99 | 6,075.96 |

| P | NI | D&A | Capex | WC inv. | Other inv. | Net inv. | Net borrowing | Owner cash | DF | PV | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,595.97 | 1,754.67 | 505.00 | 154.99 | 56.32 | −1,038.35 | −278.04 | 2,356.29 | 1.096 | 2,150.68 | 36,447.20 | 9,759.32 |
| 2 | 2,137.22 | 1,671.09 | 578.45 | 158.96 | 64.27 | −869.40 | −232.80 | 2,773.83 | 1.200 | 2,310.87 | 35,577.80 | 9,526.53 |
| 3 | 2,783.60 | 1,642.87 | 630.75 | 181.40 | 73.34 | −757.39 | −202.80 | 3,338.18 | 1.315 | 2,538.36 | 34,820.41 | 9,323.72 |
| 4 | 3,453.73 | 1,576.50 | 680.39 | 192.63 | 82.97 | −620.52 | −166.15 | 3,908.10 | 1.441 | 2,712.42 | 34,199.89 | 9,157.57 |
| 5 | 4,102.01 | 1,479.43 | 721.22 | 189.81 | 92.46 | −475.93 | −127.44 | 4,450.50 | 1.579 | 2,819.35 | 33,723.96 | 9,030.13 |
| 6 | 4,688.94 | 1,313.80 | 768.07 | 171.94 | 101.06 | −272.73 | −73.03 | 4,888.64 | 1.729 | 2,826.68 | 33,451.23 | 8,957.10 |
| 7 | 5,178.72 | 1,133.44 | 806.48 | 158.46 | 108.98 | −59.51 | −15.93 | 5,222.29 | 1.895 | 2,756.11 | 33,391.72 | 8,941.17 |
| 8 | 5,565.97 | 995.97 | 833.83 | 136.51 | 115.81 | 90.19 | 24.15 | 5,499.93 | 2.076 | 2,649.36 | 33,481.91 | 8,965.32 |
| 9 | 5,827.30 | 851.61 | 851.61 | 116.98 | 121.66 | 238.64 | 63.90 | 5,652.56 | 2.274 | 2,485.29 | 33,720.55 | 9,029.22 |
| 10 | 6,075.96 | 759.43 | 886.00 | 98.25 | 126.57 | 351.39 | 94.09 | 5,818.66 | 2.492 | 2,335.08 | 34,071.94 | 9,123.31 |

Terminal year: revenue $26,200.32m, 32.0% operating margin, $786.01m D&A, $917.01m capex, $88.60m WC investment, $131.00m other reinvestment, $350.60m net investment, $93.88m net borrowing and $6,041.83m owner cash.

## O2 — IP royalty engine

Application-optimized IP becomes repeatable beyond Amazon; broad platform convergence does not. Value is **$273.94 per share**, or **$273.42** with net borrowing zero.

| P | End | EDA | S&A | Other DA | DA revenue | IP revenue | Total | Op margin | Op income | Interest | Pretax | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 5,703.34 | 3,210.52 | 100.12 | 9,013.99 | 2,186.05 | 11,200.04 | 21.6% | 2,419.21 | 531.98 | 1,887.23 | 339.70 | 1,547.53 |
| 2 | 2028-11-15 | 6,271.11 | 3,467.36 | 103.13 | 9,841.60 | 2,579.54 | 12,421.14 | 23.5% | 2,918.97 | 527.26 | 2,391.71 | 442.47 | 1,949.24 |
| 3 | 2029-11-15 | 6,832.71 | 3,743.22 | 106.22 | 10,682.15 | 3,042.62 | 13,724.77 | 25.5% | 3,499.82 | 524.18 | 2,975.63 | 565.37 | 2,410.26 |
| 4 | 2030-11-15 | 7,376.30 | 4,003.60 | 109.41 | 11,489.31 | 3,556.96 | 15,046.27 | 27.0% | 4,062.49 | 522.48 | 3,540.02 | 690.30 | 2,849.71 |
| 5 | 2031-11-15 | 7,889.41 | 4,242.08 | 112.69 | 12,244.18 | 4,085.49 | 16,329.67 | 28.2% | 4,604.97 | 513.35 | 4,091.62 | 818.32 | 3,273.29 |
| 6 | 2032-11-15 | 8,359.35 | 4,453.27 | 116.07 | 12,928.69 | 4,572.00 | 17,500.69 | 29.0% | 5,075.20 | 506.35 | 4,568.85 | 913.77 | 3,655.08 |
| 7 | 2033-11-15 | 8,775.52 | 4,652.71 | 119.55 | 13,547.78 | 5,025.09 | 18,572.87 | 29.6% | 5,497.57 | 501.90 | 4,995.67 | 999.13 | 3,996.53 |
| 8 | 2034-11-15 | 9,168.53 | 4,837.83 | 123.14 | 14,129.50 | 5,422.65 | 19,552.15 | 30.0% | 5,865.64 | 500.21 | 5,365.43 | 1,073.09 | 4,292.35 |
| 9 | 2035-11-15 | 9,533.32 | 5,006.53 | 126.83 | 14,666.68 | 5,743.29 | 20,409.98 | 30.0% | 6,122.99 | 500.51 | 5,622.49 | 1,124.50 | 4,497.99 |
| 10 | 2036-11-15 | 9,865.77 | 5,166.74 | 130.64 | 15,163.15 | 5,971.07 | 21,134.22 | 30.0% | 6,340.26 | 502.97 | 5,837.30 | 1,167.46 | 4,669.84 |

| P | NI | D&A | Capex | WC inv. | Other inv. | Net inv. | Net borrowing | Owner cash | DF | PV | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,547.53 | 1,754.67 | 500.00 | 178.20 | 56.00 | −1,020.47 | −273.25 | 2,294.75 | 1.096 | 2,094.51 | 36,465.09 | 9,764.11 |
| 2 | 1,949.24 | 1,614.75 | 534.11 | 146.53 | 62.11 | −872.00 | −233.49 | 2,587.75 | 1.200 | 2,155.85 | 35,593.09 | 9,530.62 |
| 3 | 2,410.26 | 1,537.17 | 562.72 | 156.44 | 68.62 | −749.40 | −200.66 | 2,959.00 | 1.315 | 2,250.03 | 34,843.69 | 9,329.96 |
| 4 | 2,849.71 | 1,429.40 | 586.80 | 158.58 | 75.23 | −608.78 | −163.01 | 3,295.48 | 1.441 | 2,287.23 | 34,234.91 | 9,166.95 |
| 5 | 3,273.29 | 1,306.37 | 604.20 | 154.01 | 81.65 | −466.52 | −124.92 | 3,614.90 | 1.579 | 2,290.00 | 33,768.39 | 9,042.03 |
| 6 | 3,655.08 | 1,137.54 | 612.52 | 140.52 | 87.50 | −296.99 | −79.53 | 3,872.55 | 1.729 | 2,239.16 | 33,471.39 | 8,962.50 |
| 7 | 3,996.53 | 965.79 | 631.48 | 128.66 | 92.86 | −112.79 | −30.20 | 4,079.12 | 1.895 | 2,152.79 | 33,358.61 | 8,932.30 |
| 8 | 4,292.35 | 840.74 | 645.22 | 117.51 | 97.76 | 19.75 | 5.29 | 4,277.88 | 2.076 | 2,060.69 | 33,378.36 | 8,937.59 |
| 9 | 4,497.99 | 714.35 | 673.53 | 102.94 | 102.05 | 164.17 | 43.96 | 4,377.78 | 2.274 | 1,924.80 | 33,542.53 | 8,981.55 |
| 10 | 4,669.84 | 634.03 | 697.43 | 86.91 | 105.67 | 255.98 | 68.54 | 4,482.40 | 2.492 | 1,798.83 | 33,798.51 | 9,050.10 |

Terminal year: revenue $21,810.51m, 30.0% margin, $654.32m D&A, $719.75m capex, $81.16m WC investment, $109.05m other reinvestment, $255.64m net investment, $68.45m net borrowing and $4,641.89m owner cash.

## O3 — Durable franchise

Core EDA qualification and renewal economics persist, while Ansys is adequate but not transformative. Value is **$215.98 per share**, or **$216.50** with net borrowing zero.

| P | End | EDA | S&A | Other DA | DA revenue | IP revenue | Total | Op margin | Op income | Interest | Pretax | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 5,701.01 | 3,180.42 | 100.12 | 8,981.55 | 2,158.84 | 11,140.39 | 21.4% | 2,384.04 | 531.98 | 1,852.06 | 333.37 | 1,518.69 |
| 2 | 2028-11-15 | 6,211.55 | 3,433.45 | 103.13 | 9,748.13 | 2,373.75 | 12,121.88 | 22.5% | 2,727.42 | 527.15 | 2,200.27 | 407.05 | 1,793.22 |
| 3 | 2029-11-15 | 6,708.48 | 3,673.79 | 106.22 | 10,488.49 | 2,586.33 | 13,074.82 | 24.0% | 3,137.96 | 523.48 | 2,614.48 | 496.75 | 2,117.73 |
| 4 | 2030-11-15 | 7,242.19 | 3,929.34 | 109.41 | 11,280.94 | 2,793.23 | 14,074.17 | 25.0% | 3,518.54 | 521.18 | 2,997.36 | 584.49 | 2,412.88 |
| 5 | 2031-11-15 | 7,745.97 | 4,163.40 | 112.69 | 12,022.05 | 3,015.45 | 15,037.51 | 25.8% | 3,879.68 | 511.58 | 3,368.09 | 673.62 | 2,694.48 |
| 6 | 2032-11-15 | 8,207.36 | 4,370.67 | 116.07 | 12,694.10 | 3,225.21 | 15,919.31 | 26.3% | 4,186.78 | 504.07 | 3,682.71 | 736.54 | 2,946.17 |
| 7 | 2033-11-15 | 8,615.96 | 4,566.41 | 119.55 | 13,301.93 | 3,417.32 | 16,719.25 | 26.5% | 4,430.60 | 498.97 | 3,931.63 | 786.33 | 3,145.30 |
| 8 | 2034-11-15 | 9,001.83 | 4,748.10 | 123.14 | 13,873.07 | 3,586.72 | 17,459.79 | 26.5% | 4,626.84 | 496.40 | 4,130.44 | 826.09 | 3,304.35 |
| 9 | 2035-11-15 | 9,359.98 | 4,913.27 | 126.83 | 14,400.09 | 3,728.96 | 18,129.05 | 26.3% | 4,767.94 | 495.64 | 4,272.30 | 854.46 | 3,417.84 |
| 10 | 2036-11-15 | 9,685.60 | 5,060.67 | 130.64 | 14,876.90 | 3,847.97 | 18,724.88 | 26.0% | 4,868.47 | 496.85 | 4,371.62 | 874.32 | 3,497.30 |

| P | NI | D&A | Capex | WC inv. | Other inv. | Net inv. | Net borrowing | Owner cash | DF | PV | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,518.69 | 1,754.67 | 500.00 | 171.05 | 55.70 | −1,027.92 | −275.24 | 2,271.37 | 1.096 | 2,073.18 | 36,457.63 | 9,762.12 |
| 2 | 1,793.22 | 1,575.84 | 484.88 | 117.78 | 60.61 | −912.58 | −244.36 | 2,461.44 | 1.200 | 2,050.62 | 35,545.05 | 9,517.76 |
| 3 | 2,117.73 | 1,464.38 | 496.84 | 114.35 | 65.37 | −787.81 | −210.95 | 2,694.59 | 1.315 | 2,048.97 | 34,757.24 | 9,306.81 |
| 4 | 2,412.88 | 1,337.05 | 506.67 | 119.92 | 70.37 | −640.08 | −171.39 | 2,881.57 | 1.441 | 1,999.96 | 34,117.16 | 9,135.42 |
| 5 | 2,694.48 | 1,203.00 | 511.28 | 115.60 | 75.19 | −500.94 | −134.13 | 3,061.28 | 1.579 | 1,939.29 | 33,616.22 | 9,001.28 |
| 6 | 2,946.17 | 1,034.76 | 509.42 | 105.82 | 79.60 | −339.92 | −91.02 | 3,195.07 | 1.729 | 1,847.43 | 33,276.30 | 8,910.26 |
| 7 | 3,145.30 | 869.40 | 518.30 | 95.99 | 83.60 | −171.52 | −45.93 | 3,270.89 | 1.895 | 1,726.24 | 33,104.78 | 8,864.34 |
| 8 | 3,304.35 | 750.77 | 523.79 | 88.86 | 87.30 | −50.81 | −13.61 | 3,341.56 | 2.076 | 1,609.66 | 33,053.97 | 8,850.73 |
| 9 | 3,417.84 | 634.52 | 543.87 | 80.31 | 90.65 | 80.31 | 21.50 | 3,359.03 | 2.274 | 1,476.88 | 33,134.28 | 8,872.24 |
| 10 | 3,497.30 | 561.75 | 561.75 | 71.50 | 93.62 | 165.12 | 44.21 | 3,376.39 | 2.492 | 1,354.98 | 33,299.40 | 8,916.45 |

Terminal year: revenue $19,286.63m, 26.0% margin, $578.60m D&A and capex, $67.41m WC investment, $96.43m other reinvestment, $163.84m net investment, $43.87m net borrowing and $3,492.19m owner cash.

## O4 — Integration overreach

Core EDA remains necessary, but Ansys cross-sell and acquired returns disappoint. Value is **$122.99 per share**, or **$123.68** with net borrowing zero.

| P | End | EDA | S&A | Other DA | DA revenue | IP revenue | Total | Op margin | Op income | Interest | Pretax | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 5,613.81 | 3,051.25 | 100.12 | 8,765.18 | 2,054.21 | 10,819.40 | 17.0% | 1,839.30 | 531.98 | 1,307.32 | 235.32 | 1,072.00 |
| 2 | 2028-11-15 | 5,950.64 | 3,083.03 | 103.13 | 9,136.80 | 2,156.92 | 11,293.72 | 17.0% | 1,919.93 | 526.25 | 1,393.68 | 257.83 | 1,135.85 |
| 3 | 2029-11-15 | 6,305.09 | 3,144.69 | 106.22 | 9,556.00 | 2,263.84 | 11,819.84 | 18.0% | 2,127.57 | 522.23 | 1,605.34 | 305.02 | 1,300.33 |
| 4 | 2030-11-15 | 6,620.34 | 3,208.90 | 109.41 | 9,938.65 | 2,354.39 | 12,293.05 | 18.5% | 2,274.21 | 520.11 | 1,754.11 | 342.05 | 1,412.06 |
| 5 | 2031-11-15 | 6,949.94 | 3,305.17 | 112.69 | 10,367.80 | 2,448.07 | 12,815.86 | 19.0% | 2,435.01 | 511.05 | 1,923.97 | 384.79 | 1,539.17 |
| 6 | 2032-11-15 | 7,261.19 | 3,404.33 | 116.07 | 10,781.59 | 2,533.23 | 13,314.82 | 19.2% | 2,556.45 | 505.10 | 2,051.34 | 410.27 | 1,641.07 |
| 7 | 2033-11-15 | 7,550.09 | 3,506.17 | 119.55 | 11,175.81 | 2,609.23 | 13,785.04 | 19.2% | 2,646.73 | 501.66 | 2,145.07 | 429.01 | 1,716.05 |
| 8 | 2034-11-15 | 7,812.74 | 3,603.90 | 123.14 | 11,539.78 | 2,686.95 | 14,226.73 | 19.0% | 2,703.08 | 499.88 | 2,203.19 | 440.64 | 1,762.56 |
| 9 | 2035-11-15 | 8,046.46 | 3,693.99 | 126.83 | 11,867.29 | 2,754.13 | 14,621.42 | 19.0% | 2,778.07 | 499.69 | 2,278.38 | 455.68 | 1,822.70 |
| 10 | 2036-11-15 | 8,270.75 | 3,786.34 | 130.64 | 12,187.73 | 2,822.98 | 15,010.71 | 19.0% | 2,852.03 | 500.94 | 2,351.09 | 470.22 | 1,880.87 |

| P | NI | D&A | Capex | WC inv. | Other inv. | Net inv. | Net borrowing | Owner cash | DF | PV | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,072.00 | 1,754.67 | 500.00 | 110.44 | 54.10 | −1,090.14 | −291.90 | 1,870.23 | 1.096 | 1,707.04 | 36,395.42 | 9,745.46 |
| 2 | 1,135.85 | 1,468.18 | 429.16 | 47.43 | 56.47 | −935.12 | −250.39 | 1,820.57 | 1.200 | 1,516.72 | 35,460.30 | 9,495.06 |
| 3 | 1,300.33 | 1,300.18 | 413.69 | 52.61 | 59.10 | −774.78 | −207.46 | 1,867.65 | 1.315 | 1,420.16 | 34,685.52 | 9,287.61 |
| 4 | 1,412.06 | 1,106.37 | 393.38 | 47.32 | 61.47 | −604.21 | −161.79 | 1,854.48 | 1.441 | 1,287.11 | 34,081.31 | 9,125.82 |
| 5 | 1,539.17 | 897.11 | 384.48 | 52.28 | 64.08 | −396.27 | −106.11 | 1,829.34 | 1.579 | 1,158.87 | 33,685.04 | 9,019.71 |
| 6 | 1,641.07 | 732.32 | 386.13 | 49.90 | 66.57 | −229.72 | −61.51 | 1,809.28 | 1.729 | 1,046.15 | 33,455.32 | 8,958.20 |
| 7 | 1,716.05 | 620.33 | 385.98 | 47.02 | 68.93 | −118.40 | −31.70 | 1,802.75 | 1.895 | 951.42 | 33,336.92 | 8,926.50 |
| 8 | 1,762.56 | 526.39 | 398.35 | 44.17 | 71.13 | −12.74 | −3.41 | 1,771.88 | 2.076 | 853.53 | 33,324.19 | 8,923.09 |
| 9 | 1,822.70 | 438.64 | 409.40 | 39.47 | 73.11 | 83.33 | 22.31 | 1,761.68 | 2.274 | 774.57 | 33,407.52 | 8,945.40 |
| 10 | 1,880.87 | 375.27 | 420.30 | 38.93 | 75.05 | 159.01 | 42.58 | 1,764.44 | 2.492 | 708.09 | 33,566.53 | 8,987.98 |

Terminal year: revenue $15,385.97m, 19.0% margin, $384.65m D&A, $430.81m capex, $37.53m WC investment, $76.93m other reinvestment, $160.61m net investment, $43.01m net borrowing and $1,818.40m owner cash.

## O5 — Toolchain commoditization

Agents, open tools and rival stacks erode commercial EDA price or consumption, but Synopsys continues refinancing rather than defaults. Value is **$45.32 per share**, or **$44.98** with net borrowing zero.

| P | End | EDA | S&A | Other DA | DA revenue | IP revenue | Total | Op margin | Op income | Interest | Pretax | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 5,445.52 | 2,984.90 | 100.00 | 8,530.42 | 1,920.00 | 10,450.42 | 12.0% | 1,254.05 | 531.98 | 722.07 | 108.31 | 613.76 |
| 2 | 2028-11-15 | 5,338.81 | 3,104.29 | 100.00 | 8,543.10 | 1,920.00 | 10,463.10 | 11.0% | 1,150.94 | 525.00 | 625.94 | 93.89 | 532.05 |
| 3 | 2029-11-15 | 5,287.59 | 3,227.14 | 100.00 | 8,614.73 | 1,920.79 | 10,535.52 | 10.0% | 1,053.55 | 520.88 | 532.68 | 85.23 | 447.45 |
| 4 | 2030-11-15 | 5,289.76 | 3,323.96 | 100.00 | 8,713.72 | 1,940.00 | 10,653.72 | 9.0% | 958.83 | 520.50 | 438.33 | 74.52 | 363.81 |
| 5 | 2031-11-15 | 5,343.76 | 3,422.97 | 100.00 | 8,866.73 | 1,959.80 | 10,826.53 | 9.0% | 974.39 | 514.29 | 460.10 | 82.82 | 377.28 |
| 6 | 2032-11-15 | 5,425.03 | 3,508.55 | 100.00 | 9,033.57 | 1,989.60 | 11,023.18 | 9.5% | 1,047.20 | 510.98 | 536.22 | 96.52 | 439.70 |
| 7 | 2033-11-15 | 5,533.53 | 3,595.52 | 100.00 | 9,229.05 | 2,029.40 | 11,258.45 | 10.0% | 1,125.84 | 509.95 | 615.89 | 110.86 | 505.03 |
| 8 | 2034-11-15 | 5,644.20 | 3,667.43 | 100.00 | 9,411.63 | 2,069.98 | 11,481.62 | 10.0% | 1,148.16 | 510.64 | 637.52 | 114.75 | 522.77 |
| 9 | 2035-11-15 | 5,757.08 | 3,740.78 | 100.00 | 9,597.86 | 2,111.38 | 11,709.25 | 10.0% | 1,170.92 | 512.35 | 658.57 | 118.54 | 540.03 |
| 10 | 2036-11-15 | 5,872.22 | 3,815.60 | 100.00 | 9,787.82 | 2,153.61 | 11,941.43 | 10.0% | 1,194.14 | 514.98 | 679.17 | 122.25 | 556.92 |

| P | NI | D&A | Capex | WC inv. | Other inv. | Net inv. | Net borrowing | Owner cash | DF | PV | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 613.76 | 1,754.67 | 400.00 | 73.54 | 104.50 | −1,176.63 | −315.06 | 1,475.33 | 1.096 | 1,346.59 | 36,308.93 | 9,722.30 |
| 2 | 532.05 | 1,360.20 | 313.89 | 1.27 | 104.63 | −940.41 | −251.81 | 1,220.65 | 1.200 | 1,016.92 | 35,368.52 | 9,470.49 |
| 3 | 447.45 | 1,053.55 | 284.46 | 7.24 | 105.36 | −656.50 | −175.79 | 928.16 | 1.315 | 705.77 | 34,712.02 | 9,294.70 |
| 4 | 363.81 | 799.03 | 266.34 | 11.82 | 106.54 | −414.33 | −110.94 | 667.20 | 1.441 | 463.07 | 34,297.69 | 9,183.76 |
| 5 | 377.28 | 595.46 | 249.01 | 17.28 | 108.27 | −220.90 | −59.15 | 539.03 | 1.579 | 341.47 | 34,076.79 | 9,124.61 |
| 6 | 439.70 | 440.93 | 242.51 | 19.66 | 110.23 | −68.52 | −18.35 | 489.88 | 1.729 | 283.25 | 34,008.27 | 9,106.26 |
| 7 | 505.03 | 337.75 | 247.69 | 23.53 | 112.58 | 46.04 | 12.33 | 471.32 | 1.895 | 248.74 | 34,054.31 | 9,118.59 |
| 8 | 522.77 | 287.04 | 264.08 | 22.32 | 114.82 | 114.17 | 30.57 | 439.17 | 2.076 | 211.55 | 34,168.48 | 9,149.16 |
| 9 | 540.03 | 257.60 | 292.73 | 22.76 | 117.09 | 174.98 | 46.85 | 411.90 | 2.274 | 181.10 | 34,343.47 | 9,196.02 |
| 10 | 556.92 | 238.83 | 358.24 | 23.22 | 119.41 | 262.05 | 70.17 | 365.04 | 2.492 | 146.49 | 34,605.51 | 9,266.18 |

Terminal year: revenue $12,180.26m, 10.0% margin, $243.61m D&A, $365.41m capex, $23.88m WC investment, $121.80m other reinvestment, $267.49m net investment, $71.62m net borrowing and $377.41m owner cash.

## Valuation and sensitivities

| ID | Explicit-period PV | Terminal value at P10 | PV of terminal value | Excess assets | Unfloored equity | Per-share value | Net borrowing = 0 | `r − 100bp` | `r + 100bp` | P5 ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 25,584.22 | 99,700.23 | 40,010.68 | 1,692.55 | 67,287.45 | **352.87** | 351.24 | 425.55 | 300.93 | 396.97 |
| O2 | 21,253.90 | 72,985.70 | 29,289.88 | 1,692.55 | 52,236.33 | **273.94** | 273.42 | 325.76 | 236.27 | 289.53 |
| O3 | 18,127.21 | 53,234.61 | 21,363.57 | 1,692.55 | 41,183.33 | **215.98** | 216.50 | 253.43 | 188.42 | 227.99 |
| O4 | 11,423.65 | 25,756.36 | 10,336.28 | 1,692.55 | 23,452.48 | **122.99** | 123.68 | 140.66 | 109.65 | 125.80 |
| O5 | 4,944.97 | 4,992.26 | 2,003.44 | 1,692.55 | 8,640.96 | **45.32** | 44.98 | 48.93 | 42.48 | 42.97 |
| Probability-weighted | — | — | — | — | — | **224.33** | **224.19** | **265.34** | **194.47** | **240.69** |

No equity floor binds. “P5 ratios held” keeps period-5 segment growth, normalized operating margin and capex ratio through periods 6–10; D&A continues its filing-supported amortization fade and terminal growth remains the outcome’s stated `g`.

## Terminal returns and moat support

Terminal reinvestment rate is net investment divided by after-tax operating income. `RONIC g/RI` is `g / reinvestment rate`; balance-sheet RONIC is the increase in after-tax operating income divided by the terminal-year increase in invested capital.

| ID | Terminal revenue | Margin | D&A | Capex | WC | Other reinvestment | Reinvestment rate | RONIC `g/RI` | Balance-sheet RONIC | `r` | Support |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| O1 | 26,200.32 | 32.0% | 786.01 | 917.01 | 88.60 | 131.00 | 5.2% | 67.0% | 64.7% | 9.56% | Structural Design Automation switching costs and efficient-scale advanced-node validation; whole-company protected IP |
| O2 | 21,810.51 | 30.0% | 654.32 | 719.75 | 81.16 | 109.05 | 4.9% | 65.5% | 63.5% | Whole-company protected IP; no Design IP switching-cost moat assumed |
| O3 | 19,286.63 | 26.0% | 578.60 | 578.60 | 67.41 | 96.43 | 4.1% | 73.5% | 71.3% | Structural Design Automation switching costs and efficient scale; protected IP |
| O4 | 15,385.97 | 19.0% | 384.65 | 430.81 | 37.53 | 76.93 | 6.9% | 36.4% | 35.5% | Only the surviving core Design Automation moats carry excess returns |
| O5 | 12,180.26 | 10.0% | 243.61 | 365.41 | 23.88 | 121.80 | 26.8% | 7.5% | 7.3% | No excess-return moat; RONIC is below `r` |

The very high accounting RONIC in O1–O4 is partly structural to the statements: R&D is expensed in operating income rather than capitalized, while only capex, working capital and identified operating-asset investment enter the roll-forward. Subtracting R&D again would double-count it. The model nevertheless permits terminal returns above `r` only where the research-stage structural moats remain active. O5 has no such support and its return is below `r`.

The relevant moat end conditions remain patent expiry or challenge, design-around, trade-secret leakage, open-source or AI reduction of migration and validation costs, customer-developed substitutes, regulatory interoperability requirements and a scaled rival achieving comparable foundry qualification.

## Limitations and unresolved model risks

- FY2026 results were not published by the valuation date. The Q4 cash adjustment relies on approximate guidance, not a reported balance.
- The EDA/S&A split is a J because current segment reporting combines them within Design Automation.
- Amazon discloses a $1bn-plus multi-year licence-plus-royalty agreement but no annual revenue, margin, engineering-cost or royalty schedule. No unsupported contract amount is added to period 1.
- Final January 2027 ASR settlement and intervening employee issuances were unknown. Shares are held at 190.684646m with no subsequent buyback accretion.
- The $1.5bn operating-cash minimum and even accrual of November FCF are J.
- Working-capital history is unusually volatile. The model uses a share of incremental revenue instead of extrapolating the TTM cash release.
- Capitalized contract-cost additions are not separately disclosed. Other reinvestment is therefore a labeled J.
- O4 and O5 could produce impairments. Discrete impairments are excluded from normalized earnings; lower continuing margins and faster D&A runoff capture their operating consequences.
- No market quote, analyst price target, consensus estimate or reverse DCF influenced any outcome, probability or assumption.

## Source register

All sources were retrieved November 15, 2026, approximately 09:50–10:02 CST.

- U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates,” November 13, 2026 row, 10 Yr column and methodology note. [Source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 implied ERP, trailing-12-month adjusted-payout measure. [Source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Synopsys, Inc., Form 10-Q for July 31, 2026: cover; consolidated statements pp. 1–7; Notes 6, 10, 11, 17 and 19; MD&A. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm).
- Synopsys, Inc., “Synopsys Details Growth Strategy and Long-term Financial Model at 2026 Investor Day,” FY2027 target and reconciliation tables and FY2026–30 objectives. [Company release](https://news.synopsys.com/2026-09-30-Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day).
- Synopsys, Inc., October 5, 2026 Form 8-K, Item 8.01 and Exhibit 99.1, $1bn ASR and initial delivery. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000119312526413359/d830308d8k.htm).
- Synopsys and Amazon, “Strategic, Multi-year IP Agreement for Custom Silicon,” news highlights and agreement description. [Company announcement](https://investor.synopsys.com/news/news-details/2026/Synopsys-and-Amazon-Announce-Strategic-Multi-year-IP-Agreement-for-Custom-Silicon-Collaboration-Also-Extends-to-Cloud-and-AI-Powered-Engineering/default.aspx).
- Synopsys and OpenAI, “GPT-Synopsys,” multi-year agreement, revenue-sharing arrangement and early customer engagements. [Company announcement](https://investor.synopsys.com/news/news-details/2026/OpenAI-and-Synopsys-Announce-GPT-Synopsys-Frontier-Intelligence-to-Revolutionize-Chip-Design/default.aspx).
- Synopsys, Inc., FY2025 Form 10-K, consolidated statements, operating history, acquisition accounting and debt notes. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm).
- Synopsys, Inc., FY2022 Form 10-K, consolidated statements and comparative operating history. [SEC filing](https://www.sec.gov/Archives/edgar/data/883241/000088324122000017/snps-20221031.htm).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged platform | 20% | **$352.87** |
| O2 | IP royalty engine | 18% | **$273.94** |
| O3 | Durable franchise | 37% | **$215.98** |
| O4 | Integration overreach | 17% | **$122.99** |
| O5 | Toolchain commoditization | 8% | **$45.32** |
| **Probability-weighted scenario value** |  | **100%** | **$224.33** |