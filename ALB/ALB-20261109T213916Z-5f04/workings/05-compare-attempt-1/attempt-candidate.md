# Albemarle Corporation — compare stage

No outside disagreement warrants changing the corrected model. The five outcomes, their probabilities, and their values remain unchanged; the probability-weighted scenario value remains **$77.96 per share**.

The principal disagreement is forecast economics: current public consensus implies roughly **$6.0–$6.2 billion of revenue and $1.4 billion of adjusted earnings** in P1–P2, versus about **$4.9 billion and $0.5–$0.6 billion** in O2 Core harvest. Primary evidence supports the model’s 248–250kt volume assumptions, but neither the company nor another primary source supplies the future lithium price and margin assumptions needed to resolve the disagreement. Consensus therefore does not replace the representative outcome paths.

All figures below are sourced facts, derived amounts, or identified judgments. Calculations are reproduced in `05-compare-calculations.ps1`.

## Outside-research coverage and quality

| Rank | Source type | Evidence available | Use |
|---|---|---|---|
| 1 | Primary filings, company releases, government records | SEC statements and notes; Albemarle outlook and call; Zimbabwe government policy | Controls factual questions such as shares, debt, current results, guidance, and regulation |
| 2 | Method-disclosing equity research | Morningstar’s February 2026 DCF methodology | Valuation-convention diagnostic only |
| 3 | Consensus aggregators | QDD and S&P Global data displayed by StockAnalysis | Forecast disagreement; never an input to the DCF |
| 4 | Transparent independent model/blog | MCH Analysis | Method and assumption diagnostic; several inputs are stale relative to the valuation date |
| 5 | Trade press and public summaries of sell-side actions | Post-Q3 target and rating summaries | Topic leads only; targets excluded |

The complete Deutsche Bank, UBS, Scotiabank, Morgan Stanley and Citi post-Q3 reports were inaccessible. Public summaries show November 9 target changes but do not disclose full cash-flow schedules, reinvestment, terminal assumptions, or scenario probabilities. This is a coverage gap, not a reason to infer their models from their targets.

## Consensus alignment

I use QDD’s complete FY2026–FY2028 snapshot because it provides all three fiscal years required to reconstruct P1 and P2:

| Fiscal year | Revenue | Adjusted EPS |
|---|---:|---:|
| 2026 | $6,024m | $10.83 |
| 2027 | $5,980m | $9.89 |
| 2028 | $6,206m | $10.59 |

These are aggregator estimates, not primary facts. A second current source, S&P Global through StockAnalysis, reports FY2027 revenue of **$5.93 billion** and adjusted EPS of **$8.70**, demonstrating that “consensus” varies by provider and refresh time. QDD is used solely because it exposes adjacent FY2028 data.

The rebasing is:

- P1: 52 days of FY2026 plus 313 days of FY2027.
- P2: 52 days of FY2027 plus 314 days of leap-year FY2028.
- Adjusted net income equivalent: re-based adjusted EPS × **137.136849 million** model shares.
- This is not GAAP consensus net income; it is the earnings numerator implied by adjusted EPS on the run’s share count.

Thus:

- P1 revenue: `(6,024 × 52 + 5,980 × 313) / 365 = $5,986.268m`.
- P1 EPS: `(10.83 × 52 + 9.89 × 313) / 365 = $10.0239`.
- P1 adjusted earnings equivalent: `$10.0239 × 137.136849m = $1,374.649m`.
- P2 revenue: `(5,980 × 52 + 6,206 × 314) / 366 = $6,173.891m`.
- P2 EPS: `(9.89 × 52 + 10.59 × 314) / 366 = $10.4905`.
- P2 adjusted earnings equivalent: `$10.4905 × 137.136849m = $1,438.640m`.

## What explains the consensus gap

The highest-probability outcome, O2 Core harvest, uses 248kt in P1 and 250kt in P2. This agrees with management’s **240–260kt 2027 volume guide**. Therefore, the consensus revenue gap does not reveal a missing volume forecast. It principally reflects higher outside price/realization assumptions.

Management’s primary evidence is two-sided:

- It expects Q4 2026 Energy Storage revenue and margins to decline sequentially if lower current prices persist, with higher-cost spodumene moving through inventory.
- It also describes physical lithium demand and 2027 order books as strong.
- It provides no 2027 lithium-price or revenue guide.

That evidence supports retaining price uncertainty but does not establish either the consensus or model price path as fact.

The net-income split uses:

1. **Basis:** P1 consensus adjusted EPS applies the if-converted method, adding back preferred dividends while including conversion shares. O2 deducts the two remaining preferred dividends, **$83.367 million**, while retaining the policy’s constant diluted share count.
2. **Scale:** consensus-minus-O2 revenue multiplied by O2’s own net margin.
3. **Margin:** the exact residual.

The P1 residual also contains unseparated adjusted-versus-GAAP conventions and any difference in nonoperating income. Consensus disclosure does not identify those amounts, so they cannot be separately computed.

## Outside fair-value diagnostics

### Morningstar

Morningstar’s February 19 analysis reported **$200 per share**, a ten-year explicit forecast, approximately **10% WACC**, and an **11.5× midcycle EBITDA** terminal value. It also assumed long-run lithium pricing near $20,000 per tonne. A current Morningstar list displays **$190**, but the refreshed detailed method was inaccessible.

Changing one convention at a time in this run gives:

- `r` from 9.06% to 10.00%: **$69.61**, effect **−$8.35**.
- Gordon terminal value to 11.5× P11 EBITDA less terminal debt: **$105.77**, effect **+$27.81**.
- Explicit horizon: both use ten years, effect **$0.00**.

These changes do not reconcile to Morningstar’s value because the remaining difference is in its undisclosed cash-flow path—especially lithium prices, margins and reinvestment—not merely its valuation convention. Its “narrow moat” classification does not state a numerical moat-expiry year that can be substituted into this model.

### MCH Analysis

MCH reports a **$118 DCF**, **$126 blended fair value**, and **$139 scenario value**. Its DCF uses five explicit years, 10.5% WACC and a 10× final-year FCF terminal multiple.

Its page explicitly says the underlying scenario inputs were set in June 2026 and were not re-estimated before publication. Its factual inputs are consequently not aligned with November 9:

- 119 million diluted shares versus this run’s primary-evidence count of **137.136849 million**.
- $1.679 billion net debt based on older balances versus September gross debt of **$1,881.352 million** and cash of **$1,845.999 million**.
- Approximately $5.5 billion TTM revenue versus the filed September TTM result of **$6,153.172 million**.

One-at-a-time diagnostics are:

- `r` from 9.06% to 10.50%: **$65.96**, effect **−$12.01**.
- Gordon terminal to 10× P10 pre-borrowing owner cash: **$64.61**, effect **−$13.35**.
- Shares from 137.136849 million to 119 million: **$89.85**, effect **+$11.88**.

The five-year horizon cannot be changed independently without simultaneously selecting a P5 terminal cash flow. More importantly, MCH forecasts approximately **$7 billion of FY+5 revenue and $2 billion of FCF**. This run’s probability-weighted P5 revenue is **$5,101.783 million** and pre-borrowing owner cash is **$648.500 million**. The valuation disagreement is therefore driven mainly by operating assumptions, not by the terminal convention.

## Outcome and partition review

No outside source establishes a missing mutually exclusive business mechanism.

The partition remains:

1. O5 Financial restructuring.
2. O4 Portfolio transaction.
3. O1 Resource expansion.
4. O3 Conversion retreat.
5. O2 Core harvest as the residual.

Zimbabwe’s January 2027 restriction on lithium-concentrate exports was missing from the Weigh outside-topic table. Government records support the restriction, while the company cautions that plant readiness, permits, waivers and implementation remain uncertain. This can affect global marginal supply and lithium prices, but it does not change Albemarle’s operating mechanism. It is therefore added as a cross-cutting condition in O1–O3 and O5, not as an outcome. Probabilities and values do not change.

## Source register

All sources were retrieved **November 9, 2026 at approximately 16:47 CT**.

- **SEC**, [Albemarle Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm), cover; consolidated balance sheets and income statements; Notes 8, 9 and 13; segment reconciliation. Primary source.
- **Albemarle**, [Third Quarter 2026 Results](https://www.albemarle.com/us/en/news/albemarle-reports-third-quarter-2026-results), “2026 Outlook Considerations,” segment tables, adjusted-EPS reconciliation and capital deployment. Primary source.
- **Albemarle/Quartr**, [Q3 2026 earnings-call transcript](https://stockanalysis.com/stocks/alb/transcripts/726142-q3-2026/), prepared remarks and Q&A by Barclays, Deutsche Bank, Scotiabank, Morgan Stanley, BMO, RBC and Vertical Research. Company statements are primary evidence; analyst questions are outside-topic leads.
- **QDD Research**, [Albemarle stock report](https://www.qddresearch.com/us/alb/), “Estimates and valuation,” FY2026–FY2028 rows and estimate-revision table. Data aggregator.
- **StockAnalysis/S&P Global**, [Albemarle forecast](https://stockanalysis.com/stocks/alb/forecast/), “Latest Forecasts” and “Financial Forecast,” updated November 9, 2026. Data aggregator.
- **Morningstar**, [After Earnings, Is Albemarle Stock a Buy, a Sell, or Fairly Valued?](https://www.morningstar.com/stocks/after-earnings-is-albemarle-stock-buy-sell-or-fairly-valued-7), February 19, 2026, “Fair Value Estimate for Albemarle.” Independent analyst research.
- **Morningstar**, [Undervalued Basic Materials Stocks](https://www.morningstar.com/best-investments/undervalued-basic-materials-stocks), current ALB fair-value row. Detailed current methodology inaccessible.
- **MCH Analysis**, [Albemarle Corp research](https://www.mchanalysis.com/research/alb-research-2026.html), §§3 and 8, DCF line items, assumption register, inputs, source log and model-date disclosure. Independent model/blog.
- **Zimbabwe Ministry of Mines and Mining Development**, [Press Statement on Ban of Export of Raw Minerals and Lithium Concentrate](https://www.mines.gov.zw/wp-content/uploads/2026/02/PRESS-STATEMENT-ON-EXPORTS-1.pdf), complete statement. Government primary source.
- **Zimbabwe Broadcasting Corporation**, [June 10, 2025 post-Cabinet briefing](https://www.zbcnews.co.zw/full-sixteenth-post-cabinet-press-briefing-june-10-2025/), lithium-subsector section specifying January 2027. State publication of the government briefing.
- **SEC**, [Greenbushes 2025 Technical Report Summary](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex961greenbushes2025trs.htm), §3 land tenure. Primary filing exhibit.
- **IGO**, [Greenbushes CY25 Resources and Reserves](https://www.igo.com.au/site/pdf/d540636a-0924-4769-8efa-8616529286d2/Greenbushes-CY25-Resources-and-Reserves.pdf), tenement table and renewal statement. Primary partner document.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | QDD consensus, a data aggregator, implies P1/P2 revenue of $5,986m/$6,174m and adjusted earnings of $1,375m/$1,439m, materially above the weighted model and O2. Primary management evidence supports O2’s volume but gives no 2027 price or revenue forecast. | Unresolved | No | Cannot compute by outcome or weighted value: consensus provides no owner-cash, reinvestment, financing, terminal or partition path |
| C2 | Outside discrepancy | Morningstar’s February research, an independent analyst source, values ALB at $200 using about 10% WACC, ten years and 11.5× midcycle EBITDA. Its operating schedules are inaccessible. | Unresolved | No | Rate diagnostic: O1 −$14.87; O2 −$7.36; O3 −$2.08; O4 −$6.30; O5 $0; weighted −$8.35. Terminal diagnostic: O1 +$30.69; O2 +$29.10; O3 +$24.64; O4 +$24.50; O5 $0; weighted +$27.81. Neither is an applied effect |
| C3 | Outside discrepancy | MCH, a transparent independent model/blog, uses a stale 119m share count and older net-debt and TTM inputs. The Q3 filing supports this run’s 137.136849m diluted count and current balances. | Rejected | No | If only the erroneous 119m denominator were used: O1 +$18.65; O2 +$11.36; O3 +$3.97; O4 +$10.94; O5 $0; weighted +$11.88, exact diagnostic. Other differences cannot be isolated |
| C4 | Outside discrepancy | Public post-Q3 sell-side summaries cite a lower lithium outlook. The company confirms lower sequential Q4 pricing and margins, but the model already starts below Q3’s realized price and includes inventory-cost pressure. | Rejected as a new model finding | No | O1–O5 and weighted value **$0.00**, exact |
| C5 | Outside discrepancy | The prior topic inventory omitted Zimbabwe’s January 2027 concentrate-export restriction, supported by government records and raised in RBC’s call Q&A. It affects marginal supply and prices but is not an Albemarle-specific mechanism. | Confirmed | Yes, topic mapping only | O1–O5 central values and weighted value **$0.00**; tail effect cannot be quantified from primary evidence |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-09 | Consensus, adjusted and re-based | $5,986.268m | $1,374.649m | $10.0239 |
| P1 ending 2027-11-09 | Probability-weighted model | $4,888.184m | $509.958m | $3.7186 |
| P1 ending 2027-11-09 | O2 Core harvest | $4,928.000m | $536.751m | $3.9140 |
| P2 ending 2028-11-09 | Consensus, adjusted and re-based | $6,173.891m | $1,438.640m | $10.4905 |
| P2 ending 2028-11-09 | Probability-weighted model | $4,736.583m | $492.094m | $3.5883 |
| P2 ending 2028-11-09 | O2 Core harvest | $4,888.500m | $560.069m | $4.0840 |

## Gaps

Positive values are consensus adjusted earnings minus O2 common net income.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | $837.897m | $83.367m preferred-dividend/if-converted difference | $115.265m | $639.265m residual |
| P2 | $878.571m | $0.000m | $147.266m | $731.305m residual |

Each row adds exactly to the stated gap. Separate consensus amounts for excess-cash income, nonoperating items and future adjustments are not disclosed; those differences remain inside the margin residual.

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Physical demand versus futures/spot weakness | O1–O3, O5 | Weighed; company reports strong physical demand but lower Q4 prices | Conditions price and margin paths; not a separate outcome |
| 2027 volume and CGP3 | All operating outcomes | Weighed; 240–260kt guide and CGP3 at nameplate | Already represented by 248kt in O1/O2/O4 and lower downside paths |
| Contract expiry, pricing lag and increasing China spot mix | O1–O3, O5 | Weighed | Changes volatility and realization, not mechanism |
| Wodgina and Greenbushes brownfields | O1, otherwise O2 | Weighed; scope and capital not agreed | O1 only after the partition’s commercial and positive-cash tests |
| Chile DLE | O1, otherwise O2/O3 | Weighed; feasibility and permitting, no FID | No change |
| Kings Mountain and Antofalla | O1, otherwise O2 | Weighed; longer-dated and not fully funded | No change |
| Competitor additions and CATL restart | O1–O3 | Weighed; restart information remains opaque | Conditions global price and project returns |
| Zimbabwe concentrate-export restriction | O1–O3, O5 | **Missing previously; now confirmed** by government records | Added as a cross-cutting supply/price condition; no central value change |
| Stationary-storage demand and inventories | O1–O3 | Under-argued previously; company cites 25% multi-year CAGR and 2027 project pipeline | Supports demand uncertainty but provides no Albemarle revenue forecast |
| Specialties productivity versus temporary price/mix | O1–O4 | Weighed; company cannot apportion the uplift | Margin uncertainty retained |
| Middle East logistics and input costs | O1–O4 | Weighed inside Specialties; $70–$90m unmitigated 2026 escalation | Conditions margins; no separate outcome |
| Brominated-flame-retardant restrictions | All | Weighed | Cross-cutting regulatory condition |
| Sustaining capex versus D&A | O1–O3 | Weighed; management expects only a modest 2027 increase | Model’s terminal capex fade retained |
| Kemerton and Western conversion economics | O3/O5 | Weighed | Existing closures are baseline; additional retreat triggers O3 |
| CEO transition | O1/O2/O4 | Weighed | No announced strategy change |
| Additional portfolio sales | O4 | Weighed; no core sale announced | Existing O4 test retained |
| Buybacks if growth projects remain deferred | O1/O2 | Raised in BMO Q&A; management said buybacks remain an option | No share-count effect under the policy’s constant-share convention |
| Preferred conversion and Ketjen non-repeat | All operating outcomes | Modeled; management highlighted both in the 2027 bridge | No change |
| Greenbushes tenement renewal | O1–O3, O5 | Added and corrected in Refute | Time-boxed current moat; renewal remains contingent |
| Liquidity and default | O5 | Weighed; current liquidity and low leverage oppose near-term distress | O5 remains a low-probability separate outcome |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar February 2026 $200 fair value | `r` 9.06% → approximately 10.00% | **−$8.35** weighted; diagnostic only | — |
| Morningstar February 2026 $200 fair value | Gordon terminal → 11.5× P11 EBITDA less debt | **+$27.81** weighted; diagnostic only | — |
| Morningstar February 2026 $200 fair value | Ten-year explicit horizon | **$0.00** | Same horizon |
| Morningstar current $190 listing | Current operating path, moat life and share count | — | Detailed refreshed report inaccessible |
| MCH $118 DCF | `r` 9.06% → 10.50% | **−$12.01** weighted; diagnostic only | — |
| MCH $118 DCF | Gordon terminal → 10× P10 pre-borrowing owner cash | **−$13.35** weighted; diagnostic only | — |
| MCH $118 DCF | 137.136849m shares → 119m | **+$11.88** weighted; rejected factual convention | — |
| MCH $118 DCF | Ten-year → five-year explicit horizon | — | Cannot change independently without imposing MCH’s P5 cash-flow path and terminal together |
| MCH $118 DCF | Approximately 7% incremental ROIC | — | Cannot substitute one ROIC across the five outcome-specific balance sheets |
| MCH $118 DCF | EV less reported net debt | — | Not directly comparable with owner cash after interest and outcome-specific net borrowing |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Resource expansion | 29% | **$122.39** |
| O2 | Core harvest | 43% | **$74.51** |
| O3 | Conversion retreat | 18% | **$26.05** |
| O4 | Portfolio transaction | 8% | **$71.81** |
| O5 | Financial restructuring | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$77.96** |

## Change log

C5 changes the topic inventory but not an outcome, probability, representative path or value.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C5 | O1 | 29% → 29% | $122.39 → $122.39 |
| C5 | O2 | 43% → 43% | $74.51 → $74.51 |
| C5 | O3 | 18% → 18% | $26.05 → $26.05 |
| C5 | O4 | 8% → 8% | $71.81 → $71.81 |
| C5 | O5 | 2% → 2% | $0.00 → $0.00 |