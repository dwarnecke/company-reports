# Walmart Inc. (Nasdaq: WMT) — compare stage

Outside research identifies a more optimistic near-term margin path than the model’s most likely outcome, but no primary evidence establishes that path. No discrepancy warrants changing an outcome, probability, assumption or value. The corrected probability-weighted fair value therefore remains **$36.57 per share**.

All amounts are USD millions except per-share figures. The valuation date is November 24, 2026. All sources were retrieved November 24, 2026. The calculation record is [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261125T035125Z-1e61/workings/05-compare-consensus-bridge.ps1); it uses `[decimal]` arithmetic, begins with a successful `2 + 2 = 4` check and reuses the corrected model engine.

## Source quality and alignment

Sources were ranked as follows:

1. **Primary evidence:** Walmart’s filings and furnished earnings release, Treasury rates and company-hosted management commentary. These decide factual disputes.
2. **Institutional fundamental research:** Morningstar’s analyst valuation and moat classification. The current public source supplies its conclusion but not the detailed assumptions needed to reproduce its latest value.
3. **Consensus aggregators:** MarketScreener’s analyst-estimate tables, supplemented by Twelve Data. These aggregate outside forecasts but do not disclose each analyst’s accounting adjustments.
4. **Transparent independent research:** MCH Analysis, which publishes forecast schedules and valuation inputs but relies partly on stale third-party financial data and house estimates.
5. **Proprietary blended models:** Fair Price Index, which combines DCF, peer multiples and consensus.
6. **Automated valuation summaries:** GuruFocus’s formulaic EPS and FCF models.
7. **Targets, blogs and AI summaries:** methods are usually missing; these were not used.

The principal sources are:

- **P1 — Walmart Inc., [Q3 FY2027 earnings release](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm):** guidance p. 5; income and share counts p. 8; balance sheet p. 9; cash flow p. 10; ROI pp. 17–18.
- **P2 — Walmart Inc., [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm):** financial statements pp. 52–57.
- **P3 — Walmart Inc., [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm):** cover and pp. 3–10. The cover reports 7,933,746,241 basic shares outstanding on August 26, 2026.
- **O1 — MarketScreener, [Walmart financial forecasts](https://www.marketscreener.com/quote/stock/WALMART-INC-4841/finances/):** projected annual and quarterly income-statement tables, cash-flow forecasts and per-share data.
- **O2 — Morningstar, [Q4 2026 North America Market Outlook](https://arc2.morningstar.com.au/Document/Preview/291853):** p. 41, Walmart fair value, moat and uncertainty as of September 30, 2026.
- **O3 — MCH Analysis, [Walmart research](https://www.mchanalysis.com/research/wmt-research-2026.html):** DCF appendix, assumption register and provenance, analysis as of November 3, 2026.
- **O4 — Fair Price Index, [Walmart fair-value report](https://www.fairpriceindex.com/stock/WMT/reports/2026-11-19):** model composition and cash-flow discussion, November 19, 2026.
- **O5 — GuruFocus, [“Is WMT Overvalued? DCF Says Worth $37”](https://www.gurufocus.com/news/9214635/is-wmt-overvalued-dcf-says-worth-37):** model parameters and calculation summary, November 23, 2026.

## Primary-fact settlement

Before comparing forecasts, the outside data were checked against Walmart’s filings.

| Item | Primary-source amount | Outside issue | Settlement |
|---|---:|---|---|
| TTM total revenue | $745,179 derived from P1 and P2 | MCH used $725.3 billion from a pre-Q3 data feed. | Keep the run’s $745,179. |
| Total debt including finance leases | $64,292 at October 31, sourced/derived from P1 | MCH used a $63.45 billion “net debt” house estimate dated June 26 and acknowledged missing current debt detail. | Use filed October debt and $13,432 cash; derived net debt is $50,860. |
| Diluted shares | 7,952 quarterly weighted-average shares in Q3, sourced from P1 p. 8 | MarketScreener held 7,933.746 million, which equals the August 26 basic count in P3 rather than a current diluted count. | Keep the policy denominator of 7,952 million. |
| FY2027 nine-month net income to Walmart | $16,641, sourced from P1 p. 8 | MarketScreener’s historical quarterly rows reproduce the filed figure. | No factual disagreement. |
| Nine-month CFO and capex | $29,436 and $22,621, sourced from P1 p. 10 | FPI’s discussion stops at the July six-month figures of $19.7 billion and $14.2 billion. | Use the later October information already incorporated in the model. |

No Q3 Form 10-Q with a newer exact cover-page share count was filed by the valuation date. The exact November 24 diluted count therefore remains unavailable.

## Consensus comparison

### Re-basing method

MarketScreener’s “revenue” forecast is explicitly **net sales**, whereas Walmart’s total revenue also includes membership and other income. The comparison therefore uses model net sales rather than total revenue.

Period 1 covers November 24, 2026 through November 24, 2027:

- 68/92 of consensus Q4 FY2027;
- all of consensus Q1–Q3 FY2028; and
- 24/92 of consensus Q4 FY2028.

Period 2 applies the same convention one year later. MarketScreener publishes FY2029 annual, Q1 and Q2 forecasts but not separate Q3 and Q4 values. The missing FY2029 second half is allocated between Q3 and Q4 using the FY2028 Q3/Q4 seasonal split. Period 2 consensus is consequently more approximate than period 1.

The outside EPS estimates of $2.89 for FY2027 and $3.23 for FY2028 are normalized estimates on an outside share basis. They are not used below. Instead, each rebased net-income figure is divided by this run’s fixed 7,952 million diluted shares.

The probability-weighted model includes O5’s 1% probability at zero operating results. O2 is shown separately as the most likely outcome.

### Gap decomposition

The outside consensus exceeds O2 net income by $1,387 in period 1 and $3,771 in period 2.

No identifiable numerical basis adjustment can be supported. MarketScreener’s historical net-income rows correspond to filed GAAP attributable net income, but it does not disclose whether forward analysts assume investment gains or losses, restructuring adjustments or other non-operating items. The table therefore records **$0 identifiable basis**, marks the undisclosed portion not separately computable, and leaves any such amount inside the margin residual.

Scale is:

`(consensus net sales − O2 net sales) × O2 net margin`.

The remaining gap is assigned to margin/residual so the numerical components add to the total.

| Period | O2 net margin | Consensus net margin | Revenue difference | Scale effect | Margin/residual |
|---|---:|---:|---:|---:|---:|
| P1 | 3.035% | 3.179% | $8,535 | $259 | $1,128 |
| P2 | 2.982% | 3.408% | $9,900 | $295 | $3,476 |

The disagreement is therefore primarily margin, not sales scale. MarketScreener’s annual forecast illustrates the same issue: projected EBIT margin rises from 4.49% in FY2027 to 4.70% in FY2028 and 4.96% in FY2029. O2 instead moves from a 4.44% period-1 operating margin toward 4.30% because depreciation, wages, delivery costs and continued price investment offset most ecosystem benefits.

Primary evidence supports both directions but does not settle the future:

- Q3 operating income increased 16.0% and nine-month operating income increased 16.7%, while Walmart U.S. advertising and e-commerce continued growing. [P1, pp. 1, 8 and 11.]
- Management’s full-year adjusted operating-income guidance of 8.0%–8.6% exceeds its sales-growth guidance, supporting some near-term leverage. [P1, p. 5.]
- Management declined to annualize the latest gross-margin improvement, while capex remained near 4% of sales and depreciation and transport costs remained headwinds.

The outside margin forecast is more aggressive than even O1’s period-1 and period-2 common net income at broadly comparable sales. Analyst estimates cannot establish that the required economics will occur. The existing 30% O1 probability already represents the evidence-supported path in which higher-margin services and automation produce durable leverage; no probability change is justified.

## Outside fair values

### Morningstar

Morningstar’s September 30 table assigns Walmart:

- fair value **$81 per share**;
- a **wide moat**;
- **medium uncertainty**. [O2, p. 41.]

The public current source does not provide the discount rate, forecast schedules, reinvestment assumptions, terminal return or share count behind that $81. A prior February Morningstar report used a DCF framework, but its then-current $60–$62 value cannot supply the assumptions behind September’s $81 value.

The wide-moat label is not a contradiction requiring correction. Research identified a structural whole-company purchasing/distribution moat and structural Sam’s membership captivity, while classifying store fulfillment and commerce media as outcome-dependent. Morningstar’s single company-wide category does not show that it credits those outcome-dependent activities with protected incremental returns. Its latest value therefore cannot be bridged beyond noting that the method inputs are undisclosed.

### MCH Analysis

MCH publishes three principal outputs:

- a five-year FCFF DCF with an 8.0% WACC and 30× exit multiple: **$80.96**;
- a Gordon-growth cross-check with 2.5% growth: **$52.41**;
- a blend of DCF, scenarios, Monte Carlo and peer value: **$94.97**. [O3, DCF appendix.]

Its analysis uses:

- five explicit years rather than ten;
- 8.0% WACC rather than the run’s required 9.32% equity discount rate;
- 2.5% terminal growth in the Gordon check;
- 7,998 million diluted shares;
- $63.45 billion net debt;
- approximately 4% incremental return on invested capital;
- FCFF rather than owner cash flow.

A sequential bridge toward the Gordon method changes the run as follows:

1. Reducing `r` from 9.32% to 8.0% increases weighted value by **$10.39**, to $46.96.
2. Setting every outcome’s terminal growth to 2.5% reduces it by **$2.82**, to $44.13.
3. Ending the explicit forecast after year 5 reduces it by **$1.93**, to $42.20.
4. Increasing shares from 7,952 million to 7,998 million reduces it by **$0.24**, to $41.96.

The remaining conventions cannot be safely reproduced as a one-variable bridge. MCH’s FCFF path omits the run’s outcome-specific owner financing, uses its own revenue and margin forecasts, assumes approximately 4% incremental returns and deducts a stale $63.45 billion net-debt estimate. Its 30× exit multiple and blended non-DCF components are also outside the run’s Gordon-growth framework.

Primary evidence does not establish MCH’s 4% incremental return. Conversely, the model does not claim the current 15.4% reported ROI is a proven new-capital return; refute retained it only as O1’s benchmark. MCH therefore illustrates sensitivity to conventions but does not prove an assumption wrong.

### Fair Price Index

FPI reports **$85.83**, combining:

- 50% DCF;
- 30% sector-relative valuation;
- 20% analyst consensus. [O4, “Why the model stops at $85.83”.]

The report’s DCF discount rate, explicit horizon, terminal growth and reinvestment return are not disclosed. Its cash-flow discussion uses CFO less capex and its final value deliberately includes peer multiples and analyst consensus. Those are different cash-flow and valuation conventions from this run.

The underlying factual concern—capex has risen faster than D&A and consumes substantial operating cash—is valid and already represented in all outcomes. The model separately subtracts capex, working-capital investment and other reinvestment, does not add SBC back, and tests no new borrowing. FPI supplies no primary evidence that those amounts were misstated.

### GuruFocus

GuruFocus reports:

- an earnings DCF of **$36.79**;
- an FCF DCF of **$18.66**. [O5.]

The earnings model grows adjusted EPS by 6.4% for ten years, then by 4% for another ten years, and discounts it at 11%. Its rate is constructed by rounding a Treasury yield up to 5% and adding a fixed 6% premium.

Changing only this run’s discount rate from 9.32% to 11% reduces weighted value by **$8.15**, to $28.42. The remainder cannot be bridged because GuruFocus treats adjusted EPS as distributable cash, has a finite second ten-year stage rather than a reinvestment-supported perpetuity, and provides no operating balance sheet or financing schedule. The FCF model does not disclose enough inputs to reconstruct its $18.66.

The required discount rate is based on the exact November 24 Treasury yield and November 1 adjusted-payout implied premium. GuruFocus’s rounding and fixed premium provide no primary reason to replace it.

## Possibilities and outcome coverage

Outside research emphasizes four possibilities:

- continued margin expansion from advertising, membership and e-commerce;
- weak free cash flow during elevated capex;
- below-cost incremental automation investment;
- durable company-wide scale.

These do not constitute missing outcomes. The first drives O1, the second and third drive or condition O3, and the fourth is central to O2. Morningstar’s wide-moat view and MCH’s 4% incremental-return view sit on opposite sides of the already modeled O1/O2/O3 fork. Neither supplies primary evidence that resolves it.

## Corrections

No outside discrepancy is adopted. Therefore:

- probabilities remain 0.30 / 0.45 / 0.20 / 0.04 / 0.01;
- base outcome values remain unchanged;
- the refute-corrected held-ratio sensitivities remain unchanged;
- weighted fair value remains **$36.57 per share**.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | **MarketScreener consensus aggregator, medium quality:** rebased consensus net income exceeds O2 by $1,387 in P1 and $3,771 in P2, mainly through a higher margin path. Primary evidence supports possible leverage but does not establish the forecast margins; O1 already contains that prospect. [O1; P1 pp. 1, 5, 8, 11.] | **Rejected** | $0.00/share |
| C2 | Outside discrepancy | **MarketScreener consensus aggregator, medium quality:** its 7,933.746 million share denominator is the August 26 basic count, not a current diluted count. Q3’s sourced quarterly diluted average is 7,952 million and no newer exact diluted count was filed. [O1 per-share table; P1 p. 8; P3 cover.] | **Rejected** | $0.00/share |
| C3 | Outside discrepancy | **Morningstar institutional research, high outside quality:** $81 fair value and a company-wide wide-moat rating as of September 30. The public source does not identify the current valuation assumptions or contradict the research-stage mechanism-specific moat classifications. [O2 p. 41.] | **Rejected** | $0.00/share |
| C4 | Outside discrepancy | **MCH transparent independent research, medium quality:** $52.41 Gordon value assumes 8% WACC, five years, 2.5% growth and about 4% incremental ROIC, but also uses stale $725.3 billion revenue, $63.45 billion net debt and 7,998 million shares. Current primary facts and the mandated discount convention do not support adopting it. [O3 appendix; P1–P3.] | **Rejected** | $0.00/share |
| C5 | Outside discrepancy | **Fair Price Index proprietary blended model, low-to-medium quality:** $85.83 combines DCF, peer multiples and consensus and highlights weak CFO-less-capex conversion. Elevated reinvestment is already modeled, while its DCF inputs and owner-cash-flow treatment are undisclosed. [O4.] | **Rejected** | $0.00/share |
| C6 | Outside discrepancy | **GuruFocus automated valuation, low quality:** $36.79 earnings DCF uses an 11% rounded rate and treats adjusted EPS as cash; $18.66 FCF value lacks reconstructable inputs. Neither method supplies primary evidence against the required 9.32% rate or owner-cash-flow policy. [O5.] | **Rejected** | $0.00/share |

## Consensus

Revenue is net sales for every row. EPS is derived from net income using 7,952 million shares.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Nov. 24, 2027 | Probability-weighted model | $764,094 | $22,750 | $2.861 |
| P1 ending Nov. 24, 2027 | O2 — most likely outcome | $772,121 | $23,432 | $2.947 |
| P1 ending Nov. 24, 2027 | Rebased outside consensus | $780,656 | $24,818 | $3.121 |
| P2 ending Nov. 24, 2028 | Probability-weighted model | $795,388 | $22,832 | $2.871 |
| P2 ending Nov. 24, 2028 | O2 — most likely outcome | $807,176 | $24,072 | $3.027 |
| P2 ending Nov. 24, 2028 | Rebased outside consensus | $817,076 | $27,843 | $3.501 |

## Gaps

Gap is consensus net income less O2 net income. The margin column is the balancing residual and includes any basis difference the aggregator does not disclose.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 ending Nov. 24, 2027 | $1,387 | **Not separately computable; $0 identifiable** | $259 | $1,128 residual |
| P2 ending Nov. 24, 2028 | $3,771 | **Not separately computable; $0 identifiable** | $295 | $3,476 residual |

## Bridge

Effects are sequential within each named method; they are diagnostics and are not applied to the valuation.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| MCH Gordon, $52.41 | Discount rate 9.32% → 8.00% | +$10.39 | — |
| MCH Gordon, $52.41 | Then terminal growth in every outcome → 2.50% | −$2.82 | — |
| MCH Gordon, $52.41 | Then explicit horizon 10 years → 5 years | −$1.93 | — |
| MCH Gordon, $52.41 | Then diluted shares 7,952m → 7,998m | −$0.24 | — |
| MCH Gordon, $52.41 | Then change levered owner cash flow to MCH FCFF | — | MCH forecast path, approximately 4% incremental ROIC, other-reinvestment treatment and $63.45bn net-debt bridge |
| MCH exit DCF, $80.96 | Replace Gordon terminal value with 30× year-5 FCFF | — | Comparable FCFF is not disclosed on the run’s owner-cash-flow basis; the multiple is a house assumption |
| MCH blended value, $94.97 | Add scenario, Monte Carlo and peer-multiple components | — | Non-DCF component forecasts and weighting conventions |
| Morningstar, $81 | Current valuation convention | — | Current discount rate, horizon, cash-flow schedule, reinvestment return and share count are not public in the cited September source |
| FPI, $85.83 | Blend 50% DCF / 30% peers / 20% consensus | — | DCF discount rate, terminal assumptions and peer/consensus normalization |
| GuruFocus earnings DCF, $36.79 | Discount rate 9.32% → 11.00% | −$8.15 | — |
| GuruFocus earnings DCF, $36.79 | Replace owner cash flow with adjusted EPS and a second finite ten-year stage | — | No operating balance sheet, reinvestment, debt or excess-asset schedule |
| GuruFocus FCF DCF, $18.66 | Replace owner cash flow with its FCF series | — | Forecast FCF, horizon and terminal calculation are not disclosed |

## Sensitivities

No outcome changed; no sensitivity was restated. The corrected refute-stage sensitivities remain authoritative.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| — | — | — | — | No changed outcomes |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Flywheel compounds | 0.30 | $52.30 |
| O2 | Scale endures | 0.45 | $36.46 |
| O3 | Ecosystem stalls | 0.20 | $18.65 |
| O4 | Regulatory fracture | 0.04 | $18.50 |
| O5 | Balance restructuring | 0.01 | $0.00 |
| **Total / probability-weighted value** |  | **1.00** | **$36.57** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| None adopted | — | No change | No change |