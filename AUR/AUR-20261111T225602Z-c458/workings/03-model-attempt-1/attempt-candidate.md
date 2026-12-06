# Aurora Innovation, Inc. (NASDAQ: AUR) — Stage 03: Model

**Constants — `r = 9.3000% [D] = 4.8900%` U.S. Treasury nominal ten-year par yield (November 10, 2026) `[F]` + `4.4100%` Damodaran U.S. implied ERP, trailing-twelve-month adjusted-payout method (November 1, 2026) `[F]`; valuation date November 11, 2026; diluted shares `2,211.447857m [D]`; excess assets `$619.8696m [D/J]`; `L = $0 debt / $1,079m invested capital = 0.0000% [D]`; schedules are USD millions except per-mile prices, percentages and per-share values.** Treasury source: [Daily Treasury Par Yield Curve Rates, November 10 row and methodology](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). ERP source: [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026.”

A source recheck corrected the preliminary hurdle: Damodaran’s official page reports **4.41% for November 1** and identifies **4.20% as the previous month**. The final model therefore uses **9.30%, not 9.09%**.

The probability-weighted scenario value is **$0.4625 per diluted share [D]**. Only O1 clears the common-equity floor. In O2–O5, discounted owner funding exceeds excess assets and terminal proceeds; their unfloored values are negative and their reported values are therefore zero. This is a scenario value, not a statistical expectation or a market-price comparison.

Notation: `[F]` sourced fact, `[D]` derived amount, `[J]` judgment.

## Timing, opening balances and accounting

Period 1 is November 12, 2026 through November 11, 2027; each subsequent period ends one year later. Cash is received or spent at period-end.

The latest balance sheet is September 30, 2026. Because only post-valuation cash flows may be valued:

- September 30 unrestricted cash and investments: `$141 + $893 = $1,034m [F/D]`.
- Less minimum operating cash: `$300m [J]`.
- September 30 excess assets: `$734m [D]`.
- Estimated October 1–November 11 cash use: `$250m Q4 guidance × 42/92 = $114.1304m [D]`.
- Valuation-date excess assets: `$734 − $114.1304 = $619.8696m [D]`.

The Q4 cash-use guidance is used because the company has not disclosed daily post-quarter cash flows. It is prorated evenly, including both operating and investing cash use. The September operating balances remain the roll-forward starting point because no daily expense/capex split is available; this timing limitation is less important than avoiding the inclusion of pre-valuation cash as a future receipt.

Opening invested capital is:

`$300 operating cash − $69 NWC + $189 net PPE + $659 other operating assets net = $1,079m [D]`.

The `$659m` balance nets restricted cash, lease right-of-use assets, intangibles and other operating assets against operating-lease, derivative and other operating liabilities. Operating leases remain operating liabilities, not funded debt. Aurora had no funded debt; consequently `L = 0%`, interest expense and net borrowing are zero in every outcome. The zero-borrowing valuation therefore exactly equals each base valuation.

Net income excludes interest income on excess assets and excludes derivative gains/losses, impairments and other historical one-offs. D&A remains embedded in cost of revenue/R&D/SG&A and is added back only in the owner-cash bridge. SBC remains an expense and is never added back.

The bridge in every operating period is:

`net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing = owner cash flow`.

## Period-1 comparison

The annualized Q3 run rate is `[D]`:

- Revenue: `$3 × 4 = $12m`.
- Gross margin: `($3 − $8 cost of revenue) / $3 = −166.67%`.
- Capex: `(9M $92 − 6M $56) × 4 = $144m`.
- D&A: `(9M $18 − 6M $12) × 4 = $24m`.
- Tax: zero.

The period-1 management revenue comparator is:

`$3m implied Q4 revenue × 50/92 remaining days + $200m FY2027 target floor × 315/365 = $174.2332m [D]`.

Management also targets positive 2027 gross profit, gross-margin breakeven run rate in 1H27 and `$185m` of 2027 capex. The initial 200 TaaS trucks were fully contracted and the approximately 500-truck TaaS fleet was nearly allocated, but no dollar contract value was disclosed. The two 500-truck DaaS commitments were still non-binding MOUs. [S3, S5, S6]

| Outcome | Metric | Period-1 model | Guidance/target | Q3 annualized run rate | Contract/topic evidence |
|---|---|---:|---|---:|---|
| O1 | Revenue | $174.2 | $174.2 time-weighted comparator | $12.0 | Contracted/allocated TaaS; DaaS MOUs non-binding |
| O1 | Gross margin | 5.0% | Positive 2027 GP; breakeven run rate in 1H27 | −166.7% | Requires scale and lower hardware/support cost |
| O1 | Capex | $180 | $185 FY2027 | $144 | Industrialization remains on plan |
| O1 | D&A | $30 | No guidance | $24 | Larger deployed fleet |
| O1 | Tax | $0 | No guidance | $0 | Loss and NOL position |
| O2 | Revenue | $122.6 | $174.2 comparator | $12.0 | Multi-stack share/pricing pressure |
| O2 | Gross margin | −5.0% | Positive 2027 GP target | −166.7% | Target missed in this outcome |
| O2 | Capex | $150 | $185 FY2027 | $144 | Slower deployment than management plan |
| O2 | D&A | $28 | No guidance | $24 | Moderate fleet expansion |
| O2 | Tax | $0 | No guidance | $0 | Loss and NOL position |
| O3 | Revenue | $66.3 | $174.2 comparator | $12.0 | Endpoint/corridor limits prevent broad ramp |
| O3 | Gross margin | −20.0% | Positive 2027 GP target | −166.7% | Target missed |
| O3 | Capex | $100 | $185 FY2027 | $144 | Deployment curtailed |
| O3 | D&A | $25 | No guidance | $24 | Near current run rate |
| O3 | Tax | $0 | No guidance | $0 | Loss |
| O4 | Revenue | $80.3 | $174.2 comparator before an event | $12.0 | Safety/cyber/regulatory event interrupts ramp |
| O4 | Gross margin | −10.0% | Positive 2027 GP target | −166.7% | Event response and underutilization |
| O4 | Capex | $130 | $185 FY2027 | $144 | Initial build followed by suspension |
| O4 | D&A | $25 | No guidance | $24 | Near current run rate |
| O4 | Tax | $0 | No guidance | $0 | Loss |
| O5 | Revenue | $53.5 | $174.2 comparator | $12.0 | Contract conversion and financing fail |
| O5 | Gross margin | −30.0% | Positive 2027 GP target | −166.7% | Target missed |
| O5 | Capex | $100 | $185 FY2027 | $144 | Spending cut before restructuring |
| O5 | D&A | $25 | No guidance | $24 | Near current run rate |
| O5 | Tax | $0 | No guidance | $0 | Loss |

Every revenue forecast is more than 10% above the Q3 annualized run rate because Q3 contained only the beginning of the contracted fleet ramp. O1 matches the time-weighted management target; O2–O5 are respectively 30%, 62%, 54% and 69% below it because their defining mechanisms prevent management’s deployment plan.

O2–O5 capex differs by more than 10% from the `$185m` target because those paths deploy fewer trucks or suspend spending. O1’s `$180m` is within 3% of the target. D&A exceeds the Q3 run rate in O1–O2 because deployed hardware grows; it remains near the run rate in O3–O5.

## Assumption register

| Assumption | Definition, units and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| TaaS unit revenue | Average revenue truck-equivalents × annual miles × price. Normal path uses 200,000 miles and `$2.00/mile`, or `$0.400m` per full-utilization truck-year. | O1–O5 | Management Investor Day unit economics `[F]`; fuel and utilization mix create uncertainty. [S6, slides 40–41] |
| DaaS unit revenue | Average customer-owned truck-equivalents × miles × Aurora fee. O1 begins at 250,000 miles and `$0.85`, then price fades to `$0.71`; O2 fades from `$0.85` to `$0.49`; O3 uses `$0.55` after period 1; O4/O5 use impaired utilization and `$0.50–$0.65`. | As stated | Management’s reference is approximately 250,000 miles and at least `$0.85/mile`; all later price erosion is `[J]` reflecting multi-stack bargaining and the absence of a structural moat. [S6] |
| Average truck-equivalents | O1 DaaS: `67, 3,500, 9,000, 20,000, 28,000, 35,000, 40,000, 43,000, 44,500, 45,000`; O2: `12, 1,500, 3,500, 6,000, 8,000, 9,500, 10,500, 11,000, 11,250, 11,500`; O3: `11, 300, 600, 1,000, 1,500, 2,000, 2,300, 2,500, 2,600, 2,650`. O4 and O5 are shown in their schedules. | All | `[J]` central paths sized to management’s >1,000 year-end-2027 and >30,000 2030 targets, contracted TaaS demand, non-binding DaaS MOUs and each outcome’s mechanism. Average equivalents are below end-of-year installed counts during ramps. [S5, S6] |
| Gross margin | Exact annual values appear in the schedules. O1 reaches 58% in 2030 before fading to 20%; O2 peaks at 42%; O3 reaches 20% only by period 10; O4 carries disruption losses; O5 remains gross-loss-making before restructuring. | All | `[J]` anchored to TTM −285.7%, Q3 −166.7%, management’s 2027 positive-GP and 2030 60% targets, and the research-stage moat classification. [S3, S6] |
| R&D and SG&A | Exact annual absolute amounts in the schedules. O1 2030 R&D/SG&A are `$700m/$400m`; O2 scales down to `$300m/$150m` at its first profitable point; O3 requires severe reductions; O4 SG&A includes response, legal, recall and reauthorization expense; O5 winds down. | All | `[J]` anchored to the latest expense base and management’s 2030 R&D/revenue and SG&A/revenue targets. There is no demonstrated history at commercial scale. [S3, S6] |
| D&A and capex | Exact annual amounts in the owner-cash schedules. Period-1 capex is `$180m/$150m/$100m/$130m/$100m` for O1–O5. | All | `[J]` anchored to `$100m` TTM capex, `$31m` TTM D&A, the `$144m` Q3 annualized capex rate and management’s `$185m` 2027 target. [S3–S6] |
| Working capital | Investment equals 1% of the annual change in revenue; opening NWC is `−$69m`. | O1–O4 and pre-event O5 | `[J]`. Historical ratios are unusable because revenue was negligible and the 2025 working-capital release included a large RSU-settled bonus. Sensitivity is small relative to R&D and capex. |
| Other reinvestment | Zero. | All | No identified loan book, deposit funding, warehouse facility or required acquisition. Hardware, support and industrialization spending is included in COGS, R&D or capex. `[J]` |
| SBC | O1: `210,210,205,200,190,180,170,160,150,140`; O2: `210,200,185,170,155,145,135,125,115,105`; O3: `190,170,150,130,110,90,75,60,50,40`; O4: `190,150,100,80,60,50,45,40,35,30`; O5: `180,100,0…`. | All | `[J]` anchored to `$208m` TTM SBC. SBC is embedded in expenses and never added back. |
| Tax | 21% federal rate; opening federal NOL `$2.688bn`; post-2017 NOL can offset only 80% of taxable income. Future book losses are not automatically treated as tax NOLs. Terminal tax is normalized at 21%. | All | Filing facts `[F]`; Section 382 and tax/book R&D differences make utilization uncertain. No value is assigned to state NOLs or unrecognized tax assets. [S7, Note 14] |
| Financing | `L=0%`; interest and net borrowing zero. Owner shortfalls are funded at `r` with no share-count change. | All | Aurora had no funded debt and disclosed reliance on additional capital and the ATM. No lending commitment supports debt financing in any outcome. [S3, Note 2 and Item 5] |
| Operating balance sheet | Operating cash `$300m`; NWC rolls with modeled investment; PPE rolls by capex less D&A; other operating assets net stay `$659m`; debt stays zero. | O1–O4; O5 until restructuring | Opening figures are `[D/J]` from S3. `$300m` is the research-stage minimum operating-liquidity judgment. |
| Terminal growth | O1 and O2 `0.25%`; O3 `0%`; none for O4/O5. | As stated | `[J]`. No structural moat was found. Year-10 revenue growth is within 1.2 percentage points of terminal growth in each going concern. |
| Shares | `2,020.447857m` Class A/B outstanding + `109m` RSUs + `77m` options + `5m` earnout shares = `2,211.447857m`. Held constant. | All | Latest filing cover and equity footnotes `[F/D]`; no buyback accretion and no issuance dilution despite assumed owner funding, as required. [S3] |
| O5 recovery | Restructuring at the end of period 2; common recovery `$0 [J]`. Operating balances are extinguished at that point. | O5 | No filing provides a liquidation appraisal. Cash is consumed by pre-event losses and the remaining specialized assets face supplier, wind-down and senior-liability claims. Missing evidence is a third-party liquidation valuation; it could raise recovery above zero. |

## O1 — DaaS Flywheel, probability 28%

O1 reaches approximately 20,000 average DaaS trucks and `$4.04bn` revenue in the period ending November 2030. Owner cash is `$1,186.7m`, a **29.37% margin**, at that point. Gross owner funding peaks at `$1,864.7m`; after valuation-date excess assets, the modeled external bridge is approximately `$1,244.8m`.

High margins end after 2030 because AUMOVIO’s limited exclusivity expires no later than March 31, 2031 and research found no structural moat supporting perpetual excess returns. Pricing, gross margin and returns therefore fade despite continuing truck growth.

| T | End | Avg TaaS | Avg DaaS | TaaS rev. | DaaS rev. | GM | Gross profit | R&D | SG&A | Op. income/pretax | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 400 | 67 | 160.0 | 14.2 | 5% | 8.7 | 780.0 | 180.0 | −951.3 | 0.0 | −951.3 |
| 2 | 2028-11-11 | 500 | 3,500 | 200.0 | 743.8 | 25% | 235.9 | 760.0 | 220.0 | −744.1 | 0.0 | −744.1 |
| 3 | 2029-11-11 | 500 | 9,000 | 200.0 | 1,912.5 | 48% | 1,014.0 | 720.0 | 280.0 | 14.0 | 0.6 | 13.4 |
| 4 | 2030-11-11 | 500 | 20,000 | 200.0 | 3,840.0 | 58% | 2,343.2 | 700.0 | 400.0 | 1,243.2 | 52.2 | 1,191.0 |
| 5 | 2031-11-11 | 500 | 28,000 | 200.0 | 5,488.0 | 55% | 3,128.4 | 720.0 | 480.0 | 1,928.4 | 81.0 | 1,847.4 |
| 6 | 2032-11-11 | 500 | 35,000 | 200.0 | 6,688.5 | 50% | 3,444.3 | 750.0 | 500.0 | 2,194.3 | 431.5 | 1,762.8 |
| 7 | 2033-11-11 | 500 | 40,000 | 200.0 | 7,448.0 | 40% | 3,059.2 | 820.0 | 550.0 | 1,689.2 | 354.7 | 1,334.5 |
| 8 | 2034-11-11 | 500 | 43,000 | 200.0 | 7,795.9 | 30% | 2,398.8 | 850.0 | 600.0 | 948.8 | 199.2 | 749.5 |
| 9 | 2035-11-11 | 500 | 44,500 | 200.0 | 7,849.8 | 23% | 1,851.5 | 850.0 | 640.0 | 361.5 | 75.9 | 285.5 |
| 10 | 2036-11-11 | 500 | 45,000 | 200.0 | 7,827.8 | 20% | 1,605.6 | 840.0 | 650.0 | 115.6 | 24.3 | 91.3 |

| T | Net income | D&A | Capex | WC invest. | Other | Net borrowing | Owner cash | Op. cash | NWC | Net PPE | Invested capital | Debt | Cum. owner funding | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −951.3 | 30.0 | 180.0 | 1.7 | 0 | 0 | −1,103.0 | 300 | −67.3 | 339 | 1,230.7 | 0 | 1,103.0 | −1,009.1 |
| 2 | −744.1 | 40.0 | 50.0 | 7.7 | 0 | 0 | −761.8 | 300 | −59.6 | 349 | 1,248.4 | 0 | 1,864.7 | −637.6 |
| 3 | 13.4 | 45.0 | 35.0 | 11.7 | 0 | 0 | 11.7 | 300 | −47.9 | 339 | 1,250.1 | 0 | 1,864.7 | 9.0 |
| 4 | 1,191.0 | 50.0 | 35.0 | 19.3 | 0 | 0 | 1,186.7 | 300 | −28.7 | 324 | 1,254.3 | 0 | 1,864.7 | 831.5 |
| 5 | 1,847.4 | 50.0 | 40.0 | 16.5 | 0 | 0 | 1,840.9 | 300 | −12.2 | 314 | 1,260.8 | 0 | 1,864.7 | 1,180.1 |
| 6 | 1,762.8 | 55.0 | 50.0 | 12.0 | 0 | 0 | 1,755.8 | 300 | −0.2 | 309 | 1,267.8 | 0 | 1,864.7 | 1,029.8 |
| 7 | 1,334.5 | 60.0 | 60.0 | 7.6 | 0 | 0 | 1,326.9 | 300 | 7.4 | 309 | 1,275.4 | 0 | 1,864.7 | 712.0 |
| 8 | 749.5 | 65.0 | 70.0 | 3.5 | 0 | 0 | 741.0 | 300 | 10.9 | 314 | 1,283.9 | 0 | 1,864.7 | 363.8 |
| 9 | 285.5 | 70.0 | 75.0 | 0.5 | 0 | 0 | 280.0 | 300 | 11.4 | 319 | 1,289.4 | 0 | 1,864.7 | 125.8 |
| 10 | 91.3 | 75.0 | 80.0 | −0.2 | 0 | 0 | 86.5 | 300 | 11.2 | 324 | 1,294.2 | 0 | 1,864.7 | 35.5 |

SBC memo, periods 1–10: `$210, 210, 205, 200, 190, 180, 170, 160, 150, 140m`.

Terminal year: revenue `$8,047.8m`; growth `0.25%`; gross margin `20%`; R&D `$842.1m`; SG&A `$651.6m`; operating income `$115.8m`; tax `$24.3m`; net income `$91.5m`; D&A `$75.2m`; capex `$80.2m`; WC investment `$0.2m`; owner cash `$86.3m`; net investment `$5.2m`. Terminal reinvestment rate is `5.70%`, implying `g/reinvestment = 4.39%`; balance-sheet ROIC is `7.04%`. Both are below `r = 9.30%`, so no beyond-period-10 moat is required.

Valuation:

- PV explicit owner cash: `$2,640.8m`.
- Terminal value at period 10: `$953.6m`; PV `$391.9m`.
- Excess assets: `$619.9m`.
- Equity value: `$3,652.6m`.
- Per share: **$1.6517**.
- Per share with net borrowing zero: **$1.6517**.

## O2 — Shared Platform, probability 24%

O2 reaches `$1.221bn` revenue and 42% gross margin in period 5, but four years of heavy funding precede profitability. Owner cash at that representative point is `$55.8m`, a **4.57% margin**. Gross owner funding peaks at `$2,824.6m`; after excess assets, the external bridge is approximately `$2,204.7m`.

| T | End | Avg TaaS | Avg DaaS | TaaS rev. | DaaS rev. | GM | Gross profit | R&D | SG&A | Op. income/pretax | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 300 | 12 | 120.0 | 2.6 | −5% | −6.1 | 750.0 | 160.0 | −916.1 | 0.0 | −916.1 |
| 2 | 2028-11-11 | 500 | 1,500 | 200.0 | 224.3 | 10% | 42.4 | 700.0 | 170.0 | −827.6 | 0.0 | −827.6 |
| 3 | 2029-11-11 | 500 | 3,500 | 200.0 | 499.1 | 25% | 174.8 | 600.0 | 180.0 | −605.2 | 0.0 | −605.2 |
| 4 | 2030-11-11 | 500 | 6,000 | 200.0 | 792.0 | 35% | 347.2 | 450.0 | 170.0 | −272.8 | 0.0 | −272.8 |
| 5 | 2031-11-11 | 500 | 8,000 | 200.0 | 1,020.8 | 42% | 512.7 | 300.0 | 150.0 | 62.7 | 2.6 | 60.1 |
| 6 | 2032-11-11 | 500 | 9,500 | 200.0 | 1,170.4 | 40% | 548.2 | 280.0 | 140.0 | 128.2 | 5.4 | 122.8 |
| 7 | 2033-11-11 | 500 | 10,500 | 200.0 | 1,247.4 | 35% | 506.6 | 250.0 | 130.0 | 126.6 | 5.3 | 121.3 |
| 8 | 2034-11-11 | 500 | 11,000 | 200.0 | 1,258.4 | 30% | 437.5 | 220.0 | 120.0 | 97.5 | 4.1 | 93.4 |
| 9 | 2035-11-11 | 500 | 11,250 | 200.0 | 1,237.5 | 25% | 359.4 | 200.0 | 110.0 | 49.4 | 2.1 | 47.3 |
| 10 | 2036-11-11 | 500 | 11,500 | 200.0 | 1,239.7 | 22% | 316.7 | 180.0 | 100.0 | 36.7 | 1.5 | 35.2 |

| T | Net income | D&A | Capex | WC invest. | Other | Net borrowing | Owner cash | Op. cash | NWC | Net PPE | Invested capital | Debt | Cum. owner funding | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −916.1 | 28 | 150 | 1.2 | 0 | 0 | −1,039.3 | 300 | −67.8 | 311 | 1,202.2 | 0 | 1,039.3 | −950.9 |
| 2 | −827.6 | 32 | 80 | 3.0 | 0 | 0 | −878.6 | 300 | −64.8 | 359 | 1,253.2 | 0 | 1,917.9 | −735.4 |
| 3 | −605.2 | 32 | 50 | 2.7 | 0 | 0 | −626.0 | 300 | −62.1 | 377 | 1,273.9 | 0 | 2,543.8 | −479.4 |
| 4 | −272.8 | 30 | 35 | 2.9 | 0 | 0 | −280.7 | 300 | −59.2 | 382 | 1,281.9 | 0 | 2,824.6 | −196.7 |
| 5 | 60.1 | 28 | 30 | 2.3 | 0 | 0 | 55.8 | 300 | −56.9 | 384 | 1,286.1 | 0 | 2,824.6 | 35.8 |
| 6 | 122.8 | 25 | 28 | 1.5 | 0 | 0 | 118.3 | 300 | −55.4 | 387 | 1,290.6 | 0 | 2,824.6 | 69.4 |
| 7 | 121.3 | 23 | 25 | 0.8 | 0 | 0 | 118.5 | 300 | −54.6 | 389 | 1,293.4 | 0 | 2,824.6 | 63.6 |
| 8 | 93.4 | 21 | 23 | 0.1 | 0 | 0 | 91.3 | 300 | −54.5 | 391 | 1,295.5 | 0 | 2,824.6 | 44.8 |
| 9 | 47.3 | 20 | 22 | −0.2 | 0 | 0 | 45.5 | 300 | −54.7 | 393 | 1,297.3 | 0 | 2,824.6 | 20.4 |
| 10 | 35.2 | 19 | 21 | 0.0 | 0 | 0 | 33.2 | 300 | −54.7 | 395 | 1,299.3 | 0 | 2,824.6 | 13.6 |

SBC memo: `$210, 200, 185, 170, 155, 145, 135, 125, 115, 105m`.

Terminal year: revenue `$1,443.3m`; growth `0.25%`; gross margin `22%`; operating income `$36.8m`; net income `$29.1m`; D&A `$19.0m`; capex `$21.1m`; owner cash `$27.1m`. Reinvestment rate is `7.02%`; implied RONIC `3.56%`; balance-sheet ROIC `2.24%`, both below `r`.

Valuation:

- PV explicit owner cash: `−$2,114.7m`.
- Terminal value: `$298.9m`; PV `$122.8m`.
- Excess assets: `$619.9m`.
- Unfloored equity: `−$1,372.0m`, or `−$0.6204/share`.
- Reported equity after floor: **$0; $0.0000/share**.
- Net-borrowing-zero value: **$0.0000/share**.

## O3 — Corridor Niche, probability 28%

The technology remains functional but reaches only `$310m` revenue in 2030 and requires deep expense cuts. At that point owner cash is `−$351.4m`, a **−113.37% margin**. Gross funding peaks at `$3,021.0m`; after excess assets, approximately `$2,401.2m` of external owner funding is required.

| T | End | Avg TaaS | Avg DaaS | TaaS rev. | DaaS rev. | GM | Gross profit | R&D | SG&A | Op. income/pretax | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 160 | 11 | 64.0 | 2.3 | −20% | −13.3 | 700 | 150 | −863.3 | 0 | −863.3 |
| 2 | 2028-11-11 | 400 | 300 | 160.0 | 33.0 | 0% | 0.0 | 550 | 130 | −680.0 | 0 | −680.0 |
| 3 | 2029-11-11 | 500 | 600 | 200.0 | 66.0 | 5% | 13.3 | 400 | 100 | −486.7 | 0 | −486.7 |
| 4 | 2030-11-11 | 500 | 1,000 | 200.0 | 110.0 | 10% | 31.0 | 300 | 80 | −349.0 | 0 | −349.0 |
| 5 | 2031-11-11 | 500 | 1,500 | 200.0 | 165.0 | 15% | 54.8 | 220 | 60 | −225.3 | 0 | −225.3 |
| 6 | 2032-11-11 | 500 | 2,000 | 200.0 | 220.0 | 18% | 75.6 | 170 | 50 | −144.4 | 0 | −144.4 |
| 7 | 2033-11-11 | 500 | 2,300 | 200.0 | 253.0 | 18% | 81.5 | 130 | 40 | −88.5 | 0 | −88.5 |
| 8 | 2034-11-11 | 500 | 2,500 | 200.0 | 275.0 | 18% | 85.5 | 105 | 35 | −54.5 | 0 | −54.5 |
| 9 | 2035-11-11 | 500 | 2,600 | 200.0 | 286.0 | 19% | 92.3 | 85 | 30 | −22.7 | 0 | −22.7 |
| 10 | 2036-11-11 | 500 | 2,650 | 200.0 | 291.5 | 20% | 98.3 | 70 | 25 | 3.3 | 0.1 | 3.2 |

| T | Net income | D&A | Capex | WC invest. | Other | Net borrowing | Owner cash | Op. cash | NWC | Net PPE | Invested capital | Debt | Cum. owner funding | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −863.3 | 25 | 100 | 0.6 | 0 | 0 | −938.9 | 300 | −68.4 | 264 | 1,154.6 | 0 | 938.9 | −859.0 |
| 2 | −680.0 | 30 | 50 | 1.3 | 0 | 0 | −701.3 | 300 | −67.1 | 284 | 1,175.9 | 0 | 1,640.1 | −587.0 |
| 3 | −486.7 | 30 | 35 | 0.7 | 0 | 0 | −492.4 | 300 | −66.4 | 289 | 1,181.6 | 0 | 2,132.6 | −377.1 |
| 4 | −349.0 | 28 | 30 | 0.4 | 0 | 0 | −351.4 | 300 | −66.0 | 291 | 1,184.0 | 0 | 2,484.0 | −246.2 |
| 5 | −225.3 | 25 | 25 | 0.6 | 0 | 0 | −225.8 | 300 | −65.4 | 291 | 1,184.6 | 0 | 2,709.8 | −144.8 |
| 6 | −144.4 | 22 | 22 | 0.6 | 0 | 0 | −145.0 | 300 | −64.9 | 291 | 1,185.1 | 0 | 2,854.7 | −85.0 |
| 7 | −88.5 | 20 | 20 | 0.3 | 0 | 0 | −88.8 | 300 | −64.5 | 291 | 1,185.5 | 0 | 2,943.5 | −47.6 |
| 8 | −54.5 | 18 | 18 | 0.2 | 0 | 0 | −54.7 | 300 | −64.3 | 291 | 1,185.7 | 0 | 2,998.3 | −26.9 |
| 9 | −22.7 | 17 | 17 | 0.1 | 0 | 0 | −22.8 | 300 | −64.2 | 291 | 1,185.8 | 0 | 3,021.0 | −10.2 |
| 10 | 3.2 | 16 | 16 | 0.1 | 0 | 0 | 3.1 | 300 | −64.2 | 291 | 1,185.8 | 0 | 3,021.0 | 1.3 |

SBC memo: `$190, 170, 150, 130, 110, 90, 75, 60, 50, 40m`.

Terminal year: revenue `$491.5m`; zero growth; gross margin `20%`; operating income `$3.3m`; net income and owner cash `$2.6m`; D&A and capex `$16m`; terminal value `$28.0m`, PV `$11.5m`. With zero growth and reinvestment, `g/reinvestment` is not meaningful; balance-sheet ROIC is only `0.22%`.

Valuation:

- PV explicit owner cash: `−$2,382.6m`.
- PV terminal: `$11.5m`.
- Excess assets: `$619.9m`.
- Unfloored equity: `−$1,751.2m`, or `−$0.7919/share`.
- Reported value: **$0.0000/share**.
- Net-borrowing-zero value: **$0.0000/share**.

## O4 — Safety Reset, probability 10%

This schedule represents a severe incident or systemic defect followed by repeated attempts to reauthorize and restart service. SG&A includes event response, legal, recall, insurance and reauthorization costs. Revenue never supports the remaining fixed R&D base, and no common terminal value is supported. Gross owner funding reaches `$3,855.7m`, `$3,235.9m` above valuation-date excess assets.

| T | End | Avg TaaS | Avg DaaS | TaaS rev. | DaaS rev. | GM | Gross profit | R&D | SG&A | Op. income/net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 190 | 20 | 76.0 | 4.3 | −10% | −8.0 | 750 | 200 | −958.0 |
| 2 | 2028-11-11 | 90 | 35 | 32.4 | 4.1 | −100% | −36.5 | 500 | 350 | −886.5 |
| 3 | 2029-11-11 | 25 | 20 | 5.0 | 1.0 | −200% | −12.0 | 250 | 200 | −462.0 |
| 4 | 2030-11-11 | 50 | 45 | 10.0 | 2.3 | −100% | −12.3 | 180 | 150 | −342.3 |
| 5 | 2031-11-11 | 130 | 110 | 39.0 | 8.3 | −30% | −14.2 | 160 | 100 | −274.2 |
| 6 | 2032-11-11 | 250 | 250 | 90.0 | 22.5 | 0% | 0.0 | 150 | 80 | −230.0 |
| 7 | 2033-11-11 | 400 | 550 | 160.0 | 55.0 | 10% | 21.5 | 140 | 70 | −188.5 |
| 8 | 2034-11-11 | 500 | 950 | 200.0 | 95.0 | 15% | 44.3 | 130 | 65 | −150.8 |
| 9 | 2035-11-11 | 500 | 1,400 | 200.0 | 140.0 | 18% | 61.2 | 120 | 60 | −118.8 |
| 10 | 2036-11-11 | 500 | 1,800 | 200.0 | 180.0 | 20% | 76.0 | 100 | 50 | −74.0 |

Taxes and interest are zero throughout.

| T | Net income | D&A | Capex | WC invest. | Other | Net borrowing | Owner cash | Op. cash | NWC | Net PPE | Invested capital | Debt | Cum. owner funding | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −958.0 | 25 | 130 | 0.7 | 0 | 0 | −1,063.8 | 300 | −68.3 | 294 | 1,184.7 | 0 | 1,063.8 | −973.2 |
| 2 | −886.5 | 25 | 40 | −0.4 | 0 | 0 | −901.1 | 300 | −68.7 | 309 | 1,199.3 | 0 | 1,964.8 | −754.2 |
| 3 | −462.0 | 20 | 10 | −0.3 | 0 | 0 | −451.7 | 300 | −69.0 | 299 | 1,189.0 | 0 | 2,416.5 | −345.9 |
| 4 | −342.3 | 18 | 10 | 0.1 | 0 | 0 | −334.3 | 300 | −68.9 | 291 | 1,181.1 | 0 | 2,750.8 | −234.2 |
| 5 | −274.2 | 16 | 15 | 0.4 | 0 | 0 | −273.5 | 300 | −68.6 | 290 | 1,180.4 | 0 | 3,024.3 | −175.3 |
| 6 | −230.0 | 15 | 20 | 0.7 | 0 | 0 | −235.7 | 300 | −67.9 | 295 | 1,186.1 | 0 | 3,260.0 | −138.2 |
| 7 | −188.5 | 15 | 25 | 1.0 | 0 | 0 | −199.5 | 300 | −66.9 | 305 | 1,197.1 | 0 | 3,459.5 | −107.1 |
| 8 | −150.8 | 16 | 30 | 0.8 | 0 | 0 | −165.6 | 300 | −66.1 | 319 | 1,211.9 | 0 | 3,625.1 | −81.3 |
| 9 | −118.8 | 18 | 35 | 0.5 | 0 | 0 | −136.3 | 300 | −65.7 | 336 | 1,229.3 | 0 | 3,761.3 | −61.2 |
| 10 | −74.0 | 20 | 40 | 0.4 | 0 | 0 | −94.4 | 300 | −65.3 | 356 | 1,249.7 | 0 | 3,855.7 | −38.8 |

SBC memo: `$190, 150, 100, 80, 60, 50, 45, 40, 35, 30m`.

Valuation:

- PV explicit owner cash: `−$2,909.6m`.
- Terminal/common residual: `$0 [J]`.
- Excess assets: `$619.9m`.
- Unfloored equity: `−$2,289.7m`, or `−$1.0354/share`.
- Reported value: **$0.0000/share**.
- Net-borrowing-zero value: **$0.0000/share**.

## O5 — Funding Failure, probability 10%

O5 is valued on its financing-failure mechanism. It includes two pre-restructuring operating periods, then a `$0` common recovery. At the end of period 2, all operating balances are extinguished; no synthetic working-capital release or post-event statements are counted.

| T | End | Avg TaaS | Avg DaaS | TaaS rev. | DaaS rev. | GM | Gross profit | R&D | SG&A | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 130 | 7 | 52.0 | 1.5 | −30% | −16.0 | 650 | 150 | −816.0 |
| 2 | 2028-11-11 | 190 | 35 | 76.0 | 3.9 | −20% | −16.0 | 350 | 180 | −546.0 |
| 3–10 | 2029–2036 | 0 | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |

| T | Net income | D&A | Capex | WC invest. | Net borrowing | Owner cash/recovery | Op. cash | NWC | Net PPE | Invested capital | Debt | Cum. owner funding | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −816.0 | 25 | 100 | 0.5 | 0 | −891.5 | 300 | −68.5 | 264 | 1,154.5 | 0 | 891.5 | −815.7 |
| 2 | −546.0 | 20 | 30 | 0.3 | 0 | −556.2, including $0 recovery | 0 | 0 | 0 | 0 | 0 | 1,447.7 | −465.6 |
| 3–10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1,447.7 | 0 |

SBC memo: `$180m, $100m`, then zero.

Valuation:

- PV pre-event owner cash: `−$1,281.3m`.
- Common recovery and terminal value: `$0 [J]`.
- Excess assets: `$619.9m`.
- Unfloored equity: `−$661.4m`, or `−$0.2991/share`.
- Reported value: **$0.0000/share**.
- Net-borrowing-zero value: **$0.0000/share**.

## Terminal-return and sensitivity checks

| Outcome | Terminal growth | Terminal revenue | GM | D&A | Capex | WC investment | Owner cash | Reinvestment rate | `g/reinvestment` | Balance-sheet return | Comparison with `r` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| O1 | 0.25% | $8,047.8 | 20% | $75.2 | $80.2 | $0.2 | $86.3 | 5.70% | 4.39% | 7.04% | Both below 9.30% |
| O2 | 0.25% | $1,443.3 | 22% | $19.0 | $21.1 | $0.0 | $27.1 | 7.02% | 3.56% | 2.24% | Both below 9.30% |
| O3 | 0% | $491.5 | 20% | $16.0 | $16.0 | $0.0 | $2.6 | 0% | NM at zero growth | 0.22% | Below 9.30% |
| O4 | None | — | — | — | — | — | — | — | — | — | No supported terminal |
| O5 | None | — | — | — | — | — | — | — | — | — | Liquidation/restructuring |

The model does not use a terminal return above `r`. This is consistent with research’s finding that no structural moat was demonstrated. O1’s outcome-dependent industrialization position supports high interim economics, but its time-boxed AUMOVIO protection does not support terminal excess returns.

Rate and pre-fade sensitivities show unfloored values; parenthetical values are the reported values after the zero floor.

| Outcome | `r = 8.30%` | `r = 9.30%` | `r = 10.30%` | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $1.7894 | $1.6517 | $1.5301 | $6.6101, holding 2030 ratios |
| O2 | −$0.6197 ($0) | −$0.6204 ($0) | −$0.6182 ($0) | −$0.5809 ($0), holding period-5 ratios |
| O3 | −$0.8161 ($0) | −$0.7919 ($0) | −$0.7684 ($0) | NM—no excess-return phase |
| O4 | −$1.0715 ($0) | −$1.0354 ($0) | −$1.0011 ($0) | NM |
| O5 | −$0.3064 ($0) | −$0.2991 ($0) | −$0.2919 ($0) | NM |

The O1 pre-fade sensitivity is deliberately not the base case: holding its 58% gross margin and 2030 expense ratios indefinitely would require a durable moat that the research stage did not find.

## Sources and reproducibility

All web sources were retrieved November 11, 2026; filing retrievals occurred between 16:58 and 17:34 CST and rate sources between 17:25 and 17:31 CST.

- **S1 — U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Locator: table headings “10 Yr,” November 10, 2026 row showing 4.89%, and “Treasury Par Yield Curve Rates” methodology. Retrieved 17:25 CST.
- **S2 — Aswath Damodaran/NYU Stern, [Damodaran Online—Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).** Locator: “Implied ERP on November 1, 2026 = 4.41% (Trailing 12 month, with adjusted payout)” and previous-month 4.20% line. Retrieved 17:31 CST.
- **S3 — SEC/Aurora Innovation, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), accession 0001828108-26-000094.** Locators: cover; balance sheet and statements of operations/cash flows, pp. 6–9; Note 2, pp. 10–11; equity and award Notes 8–10; MD&A pp. 18–21; ATM, Item 5. Retrieved 17:00 and reread 17:20 CST.
- **S4 — SEC/Aurora Innovation, [Form 10-Q for June 30, 2026](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000077/aur-20260630.htm), accession 0001828108-26-000077.** Locator: six-month cash-flow statement showing `$12m` D&A and `$56m` capex, used with S3 to derive Q3 amounts. Retrieved 17:34 CST.
- **S5 — Aurora/SEC, [Third Quarter 2026 Shareholder Letter](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm), Exhibit 99.1.** Locators: demand and contract status pp. 2–3; endpoints pp. 4–5; industrialization pp. 7–10; guidance pp. 11–12; cautionary statement p. 13. Retrieved 17:01 and reread 17:20 CST.
- **S6 — Aurora/SEC, [2026 Analyst & Investor Day presentation](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm), Exhibit 99.2.** Locators: TCO slide 22; industrialization slides 28–33; TaaS/DaaS unit economics and 2027–2030 financial targets, slides 40–45. Retrieved 17:10 CST.
- **S7 — SEC/Aurora Innovation, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).** Locators: Note 14, Income Taxes—federal/state NOLs, 80% limitation, valuation allowance and Section 382; financing and product-liability risk factors. Retrieved 16:58 and reread 17:20 CST.

The complete decimal-arithmetic model and its printed output are preserved in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261111T225602Z-c458/workings/03-model-dcf.ps1) and [03-model-dcf-output.txt](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261111T225602Z-c458/workings/03-model-dcf-output.txt). The script passed checks for the rate, probability sum, every owner-cash bridge, every operating-balance-sheet identity and the zero-borrowing cross-check.

No outcome or probability changed from the Weigh stage.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | DaaS Flywheel | 0.28 | $1.6517 |
| O2 | Shared Platform | 0.24 | $0.0000 |
| O3 | Corridor Niche | 0.28 | $0.0000 |
| O4 | Safety Reset | 0.10 | $0.0000 |
| O5 | Funding Failure | 0.10 | $0.0000 |