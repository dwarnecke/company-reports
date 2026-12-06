# TSLA — Compare

## Conclusion

No outside discrepancy warrants a model correction. The probabilities and outcome values remain unchanged, and the probability-weighted scenario value remains **$47.73 per share**.

The outside work differs principally because it assigns substantially more value to FSD, Robotaxi and Optimus, or blends market multiples and price targets into “fair value.” Current primary evidence confirms that those businesses and investments exist, but does not establish the adoption, unit economics, reinvestment or terminal returns needed to replace the modeled paths.

The later-dated consensus is materially above both the probability-weighted model and the highest-probability outcome, primarily through implied margins rather than revenue. Because consensus supplies only three annual income-statement lines and no reinvestment or terminal assumptions, adopting it would not produce a complete owner-cash-flow valuation.

All calculations were performed in [05-compare-consensus.ps1](</C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261111T225602Z-2387/workings/05-compare-consensus.ps1>), SHA-256 `54953DD78A5DFA5358626DA644963FCF1FB93FDB41D7E7BD8E518D548ADF8ECE`.

## Basis and source quality

The comparison starts with the refute-stage model as corrected:

- **Valuation date:** November 11, 2026.
- **Cash-flow basis:** policy owner cash flow, including SBC in net income and removing income on separately valued excess assets.
- **Horizon:** ten annual periods.
- **Discount rate:** 9.39% common equity hurdle.
- **Diluted shares:** 3,541 million, held constant.
- **Excess assets:** $39,043 million.
- **Probability-weighted value:** $47.7281 per share.

Sources, ranked by usefulness:

1. **Primary:** Tesla’s SEC filings, quarterly update and investor-relations consensus. These settle reported figures, shares, financing and what management actually disclosed. Tesla’s consensus page is primary evidence only that Tesla compiled the displayed outside estimates—not that the forecasts will occur.
2. **Named fundamental analyst research:** Morningstar. It identifies its analyst, uses a DCF methodology and states the thesis behind its value, but does not publish the numerical forecast or valuation conventions needed for replication.
3. **Institutional data aggregator:** Simply Wall St’s S&P Global consensus. It provides 2026–2028 revenue and earnings and the contributor counts, but not component forecasts or reinvestment.
4. **Systematic aggregator:** QDD Research. Useful for identifying a share-count disagreement, but its “shares outstanding” field is not an economically diluted denominator.
5. **Blog/quantitative blend:** Fair Price Index. Its method is explicit, but 50% of its value comes from peer multiples and analyst targets rather than its DCF.

Direct post-Q3 sell-side models were not publicly accessible. This is a coverage gap: individual analyst revenue, margin, capex and terminal schedules could not be reconstructed. Ratings, price targets and Tesla’s market quote were excluded.

### Source register

All sources were retrieved November 11, 2026, between 18:13 and 18:21 CST.

- **Tesla/SEC, Form 10-Q for September 30, 2026:** statements of operations pp. 5–6; EPS Note 1 p. 12; equity awards pp. 20–23; capex and liquidity pp. 32 and 38; SpaceX committee p. 41. [Filing](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm)
- **Tesla, Q3 2026 Update:** financial summary p. 4; manufacturing, Optimus, batteries and compute pp. 6–7; FSD and Robotaxi p. 8; outlook p. 9. [Update](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm)
- **Tesla Investor Relations, “Q3 2026 Earnings Consensus,” October 19, 2026:** P&L and cash-flow tables. [Consensus](https://ir.tesla.com/press-release/earnings-consensus-third-quarter-2026)
- **Simply Wall St, “Tesla Future Growth,” updated November 9, 2026:** “Earnings and Revenue Growth Forecasts” table; data attributed to S&P Global Market Intelligence. [Forecast page](https://simplywall.st/stocks/us/automobiles/nasdaq-tsla/tesla/future)
- **Morningstar, “Tesla: Unsere Einschätzung der Aktie nach den Quartalszahlen,” October 22, 2026:** fair-value, FSD, capex, Robotaxi and Optimus sections. [Analyst summary](https://global.morningstar.com/de/aktien/tesla-unsere-einschtzung-der-aktie-nach-den-quartalszahlen)
- **Morningstar, “Approach to Rating Stocks”:** DCF, discount-rate and fair-value methodology, pp. 1–2. [Methodology](https://00707.rsif1234.eas.morningstar.com/docs/methodology/equitiesresearchmethodology.pdf)
- **QDD Research, “Tesla Inc TSLA,” November 10, 2026:** key data and estimates tables. [Report](https://www.qddresearch.com/us/tsla/)
- **Fair Price Index, “Tesla Fair Value Report,” October 22, 2026:** valuation sections and working-capital argument. [Report](https://www.fairpriceindex.com/stock/TSLA/reports/2026-10-22)
- **Fair Price Index, “How We Calculate Fair Price”:** 50% DCF, 30% relative valuation and 20% analyst-target methodology; ten-year DCF. [Methodology](https://www.fairpriceindex.com/methodology/valuation-model)

## Comparison findings

### Consensus

Simply Wall St/S&P Global reports the following sourced annual forecasts:

| Fiscal year | Revenue | Common earnings |
|---|---:|---:|
| 2026 | $107,865m | $3,410m |
| 2027 | $122,407m | $5,178m |
| 2028 | $146,146m | $7,911m |

“Earnings” is treated as GAAP common net income because the page’s historical series reconciles, subject to rounding, to Tesla’s reported common income. That interpretation is an inference.

The valuation periods were derived by daily calendar-year proration:

- Period 1 = `2026 × 50/365 + 2027 × 315/365`.
- Period 2 = `2027 × 50/365 + 2028 × 316/366`.
- EPS uses this run’s 3,541 million diluted shares, not the outside provider’s share count.

Tesla’s October 19 company-compiled 2026 consensus—$107,130 million revenue, $3,221 million common income and 3,594 million mean diluted shares—was a pre-Q3 cross-check. The November 9 S&P figures were used because they are later and include 2027–2028. Neither set is a primary forecast fact.

### Net-income gap

The highest-probability outcome is O5, Energy engine, at 25%.

For each period:

- `Net-income gap = consensus net income − O5 net income`.
- `Scale = (consensus revenue − O5 revenue) × O5 net margin`.
- The consensus source does not disclose forecast interest income, SpaceX/bitcoin marks or other basis items. Let `B` be that unobservable basis difference.
- `Margin residual = gap − scale − B`.

Tesla reported $1,301 million of interest income, an $863 million SpaceX unrealized gain and a $46 million digital-asset unrealized loss in 9M26. The model removes income on separately valued excess assets, while the consensus series appears to retain GAAP income. Because no 2027–2028 component forecast is available, `B` cannot be estimated without inventing inputs. [Tesla Q3 10-Q, pp. 5, 9 and 34](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm)

Thus the scale portions are computable, but the apparent “margin” residual includes any unknown basis difference.

### Shares

QDD reports 3,953 million shares outstanding, versus the model’s 3,541 million diluted count. These are not equivalent measures.

Tesla reports:

- 3,953 million issued and outstanding at September 30;
- 3,240 million weighted-average basic shares in Q3;
- 301 million dilutive stock awards;
- 3,541 million weighted-average diluted shares;
- restricted shares are excluded until earned;
- 423.744 million shares under the 2025 CEO award remain milestone-dependent and carry a $334.09-per-share vesting offset.

These are sourced facts from the Q3 10-Q, Note 1 and Note 9. The inference is that the 3,953 million headline includes restricted shares that are not presently an economically equivalent diluted claim. Therefore 3,541 million remains the better like-for-like diluted denominator under this run’s constant-share convention.

Mechanically dividing the existing equity values by 3,953 million would reduce the weighted value by $4.97 per share, but that diagnostic incorrectly treats all restricted shares as fully earned with no offset.

### Outside fair values

Morningstar raised its fair value to **$475** from $450, attributing the increase to higher FSD adoption and lower near- and medium-term capex. It also expects Robotaxi expansion and eventual external Optimus sales. Primary evidence confirms increasing FSD subscriptions, nearly two million reported unsupervised Robotaxi miles, Cybercab deployment and an early Optimus production ramp. It does not disclose paid-mile contribution economics, external Optimus orders, product margins or the capital needed to reach Morningstar’s path. Morningstar also does not disclose the Tesla-specific discount rate, horizon, share count or terminal assumptions in its public summary. The difference therefore cannot be adopted or bridged numerically.

Fair Price Index reports **$261.30**, but this is only 50% DCF; 30% comes from peer multiples and 20% from analyst targets. Its observation that Q3 operating cash flow benefited from $3.99 billion of accounts-payable/accrual growth and $1.26 billion of deferred-revenue growth is confirmed by Tesla’s cash-flow statement. Its conclusion that all $5.2 billion should be stripped out as temporary is not established. The model already uses the complete TTM working-capital bridge, including the $4.154 billion TTM working-capital cash source, then forecasts working capital explicitly.

## Required tables

### Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **Morningstar, named fundamental analyst research:** $475 DCF fair value versus this run’s $47.73. Morningstar attributes its increase to higher FSD adoption and lower near-/medium-term capex. Tesla’s Q3 Update confirms rising FSD adoption, Cybercab deployment, Robotaxi miles and early Optimus production, but provides no unit economics supporting Morningstar’s magnitude. Recommendation: retain these mechanisms inside O2/O3/O4 rather than substitute the outside value. | Partly confirmed | No | Not computable for any outcome or weighted value: the outside forecast, discount rate, horizon, terminal return and diluted denominator are undisclosed. |
| C2 | Outside discrepancy | **S&P Global consensus via Simply Wall St, data aggregator:** re-based period-1 revenue/net income are $120.415bn/$4.936bn and period 2 $142.949bn/$7.540bn, materially above both the weighted model and O5. The difference is predominantly an implied-margin/basis difference. Recommendation: retain as a diagnostic because future estimates are not primary evidence and do not include reinvestment or terminal schedules. | Unresolved | No | Not computable: two years of revenue and earnings do not determine owner cash flow or terminal value for any outcome. |
| C3 | Outside discrepancy | **QDD Research, systematic aggregator:** reports 3.953bn shares outstanding versus the model’s 3.541bn diluted denominator. Tesla’s Note 1 reports 3.541bn diluted shares after 301m stock awards and says restricted awards are excluded until earned; Note 9 describes 423.744m milestone-dependent shares and the $334.09 offset. Recommendation: reject the headline outstanding count as a diluted valuation denominator. | Rejected | No | Mechanical estimate if substituted: O1 −$3.13; O2 −$10.22; O3 −$7.36; O4 −$4.90; O5 −$3.32; O6 −$1.05; O7 $0.00; weighted −$4.97. |
| C4 | Outside discrepancy | **Simply Wall St news aggregation:** states Cybertruck production will end by mid-2027. No Tesla filing or announcement confirms that claim; the Q3 Update still listed more than 125,000 units of installed Cybertruck capacity in production. Recommendation: keep possible discontinuation as a condition inside O4/O6, not as a fact or separate outcome. | Unresolved | No | O4/O6 and weighted effect not computable: product-specific revenue, margin, write-down and capacity-redeployment economics are undisclosed. |
| C5 | Outside discrepancy | **Fair Price Index, blog/quant blend:** $261.30 “fair value,” consisting of 50% DCF, 30% peer multiples and 20% analyst targets. Its working-capital cash-source observation is confirmed, but its assumption that the full Q3 payable/deferred-revenue increase should be removed is not. The model already includes the reported working-capital source and forecasts normalization. Recommendation: reject the market-derived blend and make no new working-capital adjustment. | Partly confirmed | No | Confirmed working-capital point: O1–O7 and weighted **$0.00 estimate**, because already included. The outside blended-value effect is not computable from its undisclosed components. |

### Consensus

USD millions except EPS. All figures after annual source inputs are derived.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1: ending Nov. 11, 2027 | S&P consensus, re-based | $120,414.9 | $4,935.8 | $1.3939 |
| 1: ending Nov. 11, 2027 | Probability-weighted model | $108,629.6 | $1,090.6 | $0.3080 |
| 1: ending Nov. 11, 2027 | O5 Energy engine | $109,110.0 | $1,771.9 | $0.5004 |
| 2: ending Nov. 11, 2028 | S&P consensus, re-based | $142,948.8 | $7,539.6 | $2.1292 |
| 2: ending Nov. 11, 2028 | Probability-weighted model | $115,941.2 | $2,505.2 | $0.7075 |
| 2: ending Nov. 11, 2028 | O5 Energy engine | $116,025.0 | $3,053.0 | $0.8622 |

### Gaps

Positive amounts mean consensus exceeds O5. USD millions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | $3,163.9 | `B1`, not computable because consensus component income is undisclosed | $183.6 | `$2,980.3 − B1` |
| 2 | $4,486.6 | `B2`, not computable because consensus component income is undisclosed | $708.5 | `$3,778.1 − B2` |

The scale calculation uses O5 net margins of 1.623948% and 2.631331%. The “margin” column is an algebraic residual and must not be read as a pure operating-margin forecast while `B1` and `B2` remain unknown.

### Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Robotaxi paid-mile economics and fleet capital | O2; funding condition in O7 | **Already weighed.** Tesla disclosed Cybercab deployment and nearly two million cumulative unsupervised miles, but not revenue, utilization, insurance or contribution margin. | Already defines O2; no new change. |
| FSD adoption, pricing, approvals and safety | O2/O4/O6 | **Already weighed.** Q3 reported record subscription additions and additional EU approvals, while FSD remains supervised and regulatory/safety matters remain open. | Higher verified retention and contribution margin would raise O2/O4; adverse orders or weak retention would favor O6. |
| Customer-owned Robotaxi participation | O2 | **Already weighed.** Management discussed a future geofenced customer-fleet mechanism, but no signed economics were disclosed. | Would reduce Tesla-owned fleet reinvestment in O2; no present change. |
| Optimus commercialization | O3 | **Already weighed.** Tesla says production-quality units are in early ramp; capacity, customer contracts, unit costs and prices remain undisclosed. | Already defines O3; no new change. |
| Energy storage and data-center demand | O5/O6 | **Already weighed.** Tesla has installed factories and customer prepayments, but backlog profitability, cancellation risk and competitive price pressure remain unresolved. | Already defines O5 and conditions O6. |
| Capex, Austin fab/Terafab and battery constraint | O1–O7 | **Already weighed.** The 10-Q guides to more than $20bn of 2026 capex and says additional funding may be needed; the Update says battery availability limits the ramp. | Already represented in reinvestment and funding paths. |
| SpaceX relationship or combination | O1 | **Already weighed.** A disinterested committee exists, but the filing says there is no assurance of a transaction and provides no exchange terms. | Already defines O1; no fair-exchange correction is possible. |
| Vehicle demand, regulatory credits and Chinese competition | O4/O6 | **Already weighed.** 9M26 regulatory-credit revenue fell 56%, including a $475m contractual return; demand and pricing remain outcome conditions. | Stronger durable demand favors O4; continued price/margin pressure favors O6. |
| Cybertruck discontinuation | O4/O6 | **Under-argued outside claim.** News aggregation says it will end, while the latest company material still reports production capacity. | If confirmed, changes product mix, write-downs and Cybercab capacity; effect presently uncomputable. |
| CEO award expense and contingent dilution | O1–O7 | **Missing from the earlier outside-topic table, although identified in Research’s open questions.** The award contains 423.744m milestone-dependent shares; $9.74bn of probable and $105.82bn–$120.37bn of currently improbable SBC remained unrecognized. | Future probability changes affect GAAP NI; the run’s mandated constant-share convention prevents speculative share-path changes. |
| Working-capital reversal | O1–O7 | **Already investigated, but newly emphasized by FPI.** The cash source is real; its permanence is not established. | Already included in the TTM bridge and forecast normalization; no new effect. |
| Semi and other vehicle introductions | O4/O6 | **Previously folded into vehicle outcomes.** Tesla reports Semi volume production, but no product revenue or margin. | Changes mix inside O4/O6, not a distinct causal outcome. |
| New material partnership or distribution agreement | None added | **Absent.** No primary filing or Tesla announcement through the valuation date disclosed a new material agreement beyond the already-modeled SpaceX dealings and financing facilities. | No outcome change. |

### Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $475 DCF | Discount rate | — | Tesla-specific rate not disclosed. |
| Morningstar $475 DCF | Explicit horizon | — | Horizon and annual cash-flow schedule not disclosed. |
| Morningstar $475 DCF | Terminal return/moat life | — | “Narrow moat” is stated, but duration, terminal growth, reinvestment and RONIC are not. |
| Morningstar $475 DCF | Diluted share count | — | Valuation denominator not disclosed publicly. |
| FPI $261.30 blend | Ten-year explicit horizon | **$0.00** | Same ten-year horizon as this run. |
| FPI $261.30 blend | WACC instead of 9.39% equity hurdle | — | FPI’s Tesla WACC is undisclosed; policy also requires the common equity hurdle. |
| FPI $261.30 blend | Terminal assumptions | — | Terminal growth, reinvestment and return are undisclosed. |
| FPI $261.30 blend | Working-capital normalization | **$0.00 estimate** | The supported cash-source fact is already in the model; FPI’s full reversal assumption is unsupported. |
| FPI $261.30 blend | 30% peer multiples and 20% analyst targets | Not applied | Outside price targets and market-relative values are prohibited DCF inputs; component values are also undisclosed. |
| FPI $261.30 blend | Share count | — | Denominator not disclosed. |

## Change log

No outside discrepancy was adopted. Probabilities and per-share values are unchanged.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None | — | No change | No change |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | SpaceX combination | 15% | **$30.04** |
| O2 | Autonomy network | 23% | **$98.03** |
| O3 | Robot labor | 5% | **$70.64** |
| O4 | Vehicle revival | 17% | **$46.97** |
| O5 | Energy engine | 25% | **$31.81** |
| O6 | Commodity squeeze | 12% | **$10.05** |
| O7 | Funding rupture | 3% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$47.73** |