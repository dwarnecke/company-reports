# PHM — Compare stage

**Conclusion:** No outside discrepancy meets the primary-evidence standard for adoption. The corrected outcome probabilities and values remain unchanged; the probability-weighted scenario value remains **$89.68 per share**.

The principal disagreement is temporal: outside consensus implies less earnings than O1 through November 2027 but a faster recovery through November 2028. PulteGroup has not issued 2027–2028 revenue or earnings guidance, so that recovery cannot replace the evidence-based operating paths.

All sources were re-retrieved November 10, 2026 at 19:45 CST.

## Comparison basis

The comparison uses the refute-stage model after its corrections:

- Valuation date: **November 10, 2026**.
- P1 ends November 10, 2027; P2 ends November 10, 2028.
- Cash-flow basis: policy owner cash flow after interest, minority claims and SBC expense.
- Equity discount rate: **9.39%**.
- Explicit forecast: ten annual periods followed by a Gordon terminal value.
- Diluted shares: **185.291754 million**, derived from 184.086754 million shares outstanding on October 15 plus Q3’s 1.205 million diluted-over-basic effect. [PulteGroup Q3 2026 Form 10-Q, cover p.1 and statements p.4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).
- Outside price targets, ratings, market quotations and implied multiples were not used to alter a cash-flow assumption, outcome or probability.

## Outside-research coverage and quality

| Source | Quality | Use and limitation |
|---|---|---|
| PulteGroup 10-Q, earnings release and guidance deck | Primary, highest | Settles reported results, share count, guidance, land, margin, liquidity and operational claims |
| Sell-side call questions | Practitioner evidence | Useful for identifying topics; the accessible transcript is an aggregator transcript, not a filing |
| Simply Wall St analyst-estimate table | Data aggregator | Selected because it provides revenue and net-income amounts through 2028; it does not disclose estimate-level reconciliations |
| StockAnalysis, TwelveData and QDD Research | Data aggregators | Establish provider dispersion and adjusted-EPS basis risk |
| MCH Analysis | Systematic independent research | Discloses methods, but uses stale or incorrect “company guidance” inputs and does not publish the annual FCF schedule needed for full reproduction |
| StocksXray | Automated valuation site | Discloses rate inputs, but its fair value combines market multiples and automatically excludes models based on distance from the market quote |
| FairCurve | Automated relative/simulation model | Public result is visible, but underlying peer, cash-flow and simulation inputs are not reproducible |
| Morningstar and current full sell-side reports | Coverage gap | No accessible current PHM valuation report was found; Morningstar’s accessible page provided filings rather than a current analyst fair value |

The consensus providers do not report one identical series. For FY2027, Simply Wall St reports revenue of $15.603 billion, while QDD reports $15.543 billion and TwelveData $15.72 billion. Their FY2027 EPS estimates are approximately $9.43–$9.45. The comparison therefore uses one internally complete revenue-and-net-income series rather than averaging providers. [Simply Wall St, analyst future-estimates table, 2026–2028 rows](https://simplywall.st/stocks/us/consumer-durables/nyse-phm/pultegroup/future); [QDD Research, “Consensus estimates,” 2026–2028 rows](https://www.qddresearch.com/us/phm/); [TwelveData, annual revenue and EPS estimate table](https://twelvedata.com/markets/895551/stock/nyse/phm/analysis).

## Consensus rebasing

Simply Wall St reports the following calendar-year estimates, in USD millions:

| Calendar year | Revenue | Net income | Analysts |
|---|---:|---:|---:|
| 2026 | 15,519 | 1,763 | 14 |
| 2027 | 15,603 | 1,692 | 14 |
| 2028 | 16,544 | 1,963 | 7 |

These are sourced outside estimates, not model inputs. The 2028 estimate has materially thinner analyst coverage. [Simply Wall St, “Analysts future estimates and past financials data,” rows dated December 31, 2026–2028; data status updated November 6, 2026](https://simplywall.st/stocks/us/consumer-durables/nyse-phm/pultegroup/future).

PulteGroup reported nine-month 2026 revenue of $11,365.375 million and net income of $1,294.726 million. [Q3 2026 10-Q, statements of operations p.4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

The derived consensus Q4 amounts are therefore:

- Revenue: `$15,519.000 − $11,365.375 = $4,153.625 million`.
- Net income: `$1,763.000 − $1,294.726 = $468.274 million`.

Using the model’s day-weight convention:

- P1 = `51/92 × Q4 2026 + 314/365 × FY2027`.
- P2 = `51/365 × FY2027 + 314/365 × FY2028`.
- Consensus EPS is recalculated on **185.291754 million** shares, eliminating the consensus share-count convention.

This produces:

- P1 consensus: **$15,725.408 million revenue, $1,715.170 million net income, $9.257 EPS**.
- P2 consensus: **$16,412.518 million revenue, $1,925.134 million net income, $10.390 EPS**.

The calculation is reproduced in `05-compare-consensus.ps1`.

### Interpretation

Against O1, consensus is:

- P1: **$327.332 million less revenue** and **$94.761 million less net income**.
- P2: **$917.583 million more revenue** and **$229.535 million more net income**.

Against the probability-weighted model, consensus is:

- P1: **$56.403 million more revenue** and **$140.551 million more net income**.
- P2: **$1,363.300 million more revenue** and **$475.197 million more net income**.

The P2 disagreement is chiefly a recovery-path disagreement. Current primary evidence establishes weaker traffic, 6% lower orders, 13% lower absorption, 10.4% incentives and higher lot costs, but also a 4% larger backlog and 7% more communities. It does not establish the magnitude of a 2028 recovery. [PulteGroup Q3 earnings release, third-quarter results](https://pultegroup.com/investor-relations/news/news-details/2026/PulteGroup-Reports-Third-Quarter-2026-Financial-Results/default.aspx); [Q3 guidance deck, PDF pp.5–8](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf).

The consensus earnings basis cannot be fully reconciled. Simply Wall St labels the amounts “earnings” but provides no estimate-level GAAP reconciliation. StockAnalysis explicitly says its EPS series is adjusted non-GAAP. Consequently, the scale component can be computed, but basis and pure margin cannot be separated. [StockAnalysis, forecast table and EPS-basis note](https://stockanalysis.com/stocks/phm/forecast/).

## Primary-evidence test

PulteGroup’s October guidance supplies 2026 closings, ASP, gross margin, SG&A, land spending and operating cash flow—but no 2027 or 2028 revenue, net-income or EPS target:

- 27,000–27,500 closings.
- $550,000–$560,000 ASP.
- 24.5%–25.0% gross margin.
- 10.3%–10.5% SG&A.
- Approximately $5.3 billion land spending.
- Approximately $1.0 billion operating cash flow.

[PulteGroup Q3 2026 guidance deck, PDF p.4](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf).

Therefore:

- Consensus’s lower P1 O1 earnings is not sufficient evidence to reduce O1’s operating path.
- Consensus’s stronger P2 recovery is not sufficient evidence to raise O1 or O2.
- Provider revisions and dispersion remain outside judgments, not primary findings.
- No outcome or probability changes.

## Outside fair values

### MCH Analysis

MCH’s disclosed DCF is **$115 per share**, using a five-year forecast, 10.0% WACC and an 11× final-year FCF terminal multiple. It also reports 191 million shares and approximately 31% incremental ROIC. [MCH Analysis, “Valuation Triangulation,” “Assumption Register” and “Load-Bearing Assumptions”](https://www.mchanalysis.com/research/phm-research-2026.html).

Its factual register is unreliable for this comparison:

- It identifies $17.2 billion revenue and $10.095 EPS as company guidance. PulteGroup’s current guidance contains neither figure.
- It uses 191 million shares, versus the filing-supported point-in-time proxy of 185.291754 million.
- It reports $16.8 billion TTM revenue, versus the filing-derived $15.976123 billion.

These discrepancies arise because the report’s underlying scenarios and source register predate the current filing. The report also acknowledges that its scenarios are not re-estimated continuously.

Changing only its disclosed conventions within this run produces effects in the Bridge table. None is applied. In particular, its 10% rate, 11× terminal convention and 191 million shares all reduce this run’s value separately; they do not explain why its DCF is $25.32 above the run. The remaining disagreement must therefore lie in its unpublished FCF path, FCF definition and exit-value basis.

### StocksXray

StocksXray reports a **$109** fair value, calculated as the average of models that pass its price-distance filters. Its disclosed rate inputs are a 4.86% risk-free rate and 4.30% ERP, or 9.16%. [StocksXray, “Fair value estimate” and model-input note](https://www.stocksxray.com/us/phm).

The rate-only effect is reproducible, but the $109 composite is not:

- Its fair value materially uses P/E, P/B, P/S and EV/revenue multiples.
- Models are excluded when sufficiently distant from the market quotation.
- Those conventions are outside the policy’s cash-flow framework.

The 9.16% rate alone would add $2.40 per share, but the Treasury and ERP observations used by the corrected model support 9.39%, so the diagnostic is not adopted.

### FairCurve and other automated values

FairCurve reports **$139.18** as the midpoint of 2,000 simulations and attributes a recent change largely to peer multiples. [FairCurve, PHM valuation page](https://faircurve.io/research/PHM). The underlying peer set, scenario cash flows, horizon, share count and discount convention are not available, so the $49.50 outside-point gap cannot be bridged or adopted.

Other automated DCF pages were inaccessible behind captchas or did not expose enough inputs to reproduce their results. This is a disclosed coverage gap, not evidence for or against the model.

## Outcome and partition review

Outside research frequently uses generic ladders—affordability reset, cyclical slowdown, base, upcycle and pricing spike. Those are not distinct mechanisms under this run’s policy:

- A demand slowdown that does not trigger the land-reset tests remains O1.
- A slowdown causing material land impairment, margin, retrenchment and owner-cash conditions becomes O3.
- Rate relief remains O1 unless active-adult share and relative-growth tests make it O2.
- A pricing spike without a protected barrier is temporary product-market performance, not a separate moat-supported outcome.
- Financing or claims shocks become O5 or O4 only under their observable tests.

The assignment order remains O5, O4, O3, O2 and residual O1. Outside topics create no uncovered future and no pairwise overlap.

The company press-release and investor-event pages were rechecked through the valuation date. No new material acquisition, customer, distribution, default-placement or partner contract—and no November 15 company land-spend event claimed by one outside report—was identified. [PulteGroup press-release index](https://www.pultegroup.com/investor-relations/news/default.aspx).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **Consensus timing disagreement; data-aggregator quality.** Rebased Simply Wall St consensus is below O1 in P1 but above O1 and the weighted model in P2. Pulte has issued no 2027–2028 revenue or earnings target to settle the recovery path. Retain the model and treat consensus as an outside diagnostic. | Unresolved | No | O1–O5 and weighted value **not computable**: revenue and accounting earnings do not specify owner-cash reinvestment, financing, terminal effects or outcome mix |
| C2 | Outside discrepancy | **MCH factual inputs; systematic independent-research quality.** It uses 191 million shares and labels $17.2 billion revenue/$10.095 EPS as company guidance. The current filing supports 185.291754 million diluted shares, while the guidance deck supplies no revenue or EPS target. Reject these factual inputs. | Rejected | No | If only 191 million shares were used: O1 **−$2.78**, O2 **−$3.43**, O3 **−$2.10**, O4 **−$2.57**, O5 **$0.00**, weighted **−$2.68**, exact; unsupported guidance effect not computable |
| C3 | Outside discrepancy | **MCH $115 DCF; systematic independent-research quality.** Its five-year FCF, 10% WACC and 11× exit multiple differ from this run’s owner-cash, equity-rate and terminal-return conventions; its annual FCF path is not published. Do not adopt the outside value. | Unresolved | No | Weighted outside-point gap **+$25.32 estimate**; O1–O5 effects not computable because the source supplies no outcome mapping. Individual convention diagnostics appear below |
| C4 | Outside discrepancy | **StocksXray $109 composite; automated-site quality.** It averages cash-flow and market-multiple methods and filters models by distance from the market quote. Only its 9.16% rate is independently reproducible. | Unresolved | No | Weighted outside-point gap **+$19.32 estimate**; O1–O5 effects not computable from the disclosed composite. Rate-only diagnostic: weighted **+$2.40** |
| C5 | Outside discrepancy | **FairCurve $139.18 simulation midpoint; automated/proprietary quality.** The result depends materially on peers, but underlying paths, probabilities and cash-flow conventions are unavailable. | Unresolved | No | Weighted outside-point gap **+$49.50 estimate**; O1–O5 effects not computable |
| C6 | Outside discrepancy | **Construction-claims probability.** MCH assigns an approximately 20% construction-defect/warranty probability, versus this run’s 5% O4 probability. That is an outside judgment, not a primary finding; the current filing reports long-tail reserve uncertainty but no qualifying proceeding or adverse development. | Rejected | No | O1–O5 and weighted **not computable** because the source does not state which probability loses the 15 points or provide a PHM claim-cost path |

## Consensus

USD millions except EPS.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Nov. 10, 2027 | Consensus, calendar-rebased | **15,725.408** | **1,715.170** | **$9.257** |
| P1 ending Nov. 10, 2027 | Probability-weighted model | 15,669.005 | 1,574.619 | $8.498 |
| P1 ending Nov. 10, 2027 | O1 highest-probability outcome | 16,052.740 | 1,809.931 | $9.768 |
| P2 ending Nov. 10, 2028 | Consensus, calendar-rebased | **16,412.518** | **1,925.134** | **$10.390** |
| P2 ending Nov. 10, 2028 | Probability-weighted model | 15,049.218 | 1,449.937 | $7.825 |
| P2 ending Nov. 10, 2028 | O1 highest-probability outcome | 15,494.935 | 1,695.599 | $9.151 |

## Gaps

Gap is consensus net income minus O1 net income. Scale equals the revenue difference multiplied by O1’s net margin. Because the aggregator supplies no earnings-basis reconciliation, the residual combines margin and unallocated basis.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | **−$94.761m** | Not computable; embedded in residual | **−$36.906m** at O1’s 11.2749% margin | **−$57.854m residual**, including any basis difference |
| P2 | **+$229.535m** | Not computable; embedded in residual | **+$100.410m** at O1’s 10.9429% margin | **+$129.125m residual**, including any basis difference |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Affordability and rate-lock demand reset | O1/O3 | Already weighed: Q3 orders −6%, absorption −13%, incentives 10.4%; no O3 test yet established | More severe primary evidence would shift probability from O1 toward O3 and reduce closings/margins |
| Consensus 2028 earnings recovery | O1/O2 | **Under-argued:** outside estimates imply recovery, but no company 2027–2028 target or signed revenue contract exists | Would raise P2 revenue and margin, but owner-cash and terminal effects are unspecified |
| Community growth versus absorption | O1/O3 | Already weighed: community count +7% while absorption fell; SG&A reached 10.3% | Persistent absorption weakness with land consequences would favor O3; otherwise O1 |
| Incentives, lot costs and gross margin | O3 | Already weighed: 24.8% Q3 margin included about 70 bp of impairment; incentives and lot costs were named pressures | Margin at or below the partition threshold with another land condition would resolve O3 |
| Active-adult and move-up resilience | O2 | Already weighed: more than 60% of current business is move-up/active-adult; O2 still requires share, relative-growth, owner-cash and leverage tests | Stronger filed mix/share evidence would increase O2 probability |
| Explore/Del Webb and regional expansion | O2/O1 | Already weighed; announced communities are development opportunities, not contracted revenue | Enters O2 only when operating tests are achieved; otherwise O1 |
| Rate cuts or tight-resale-supply “upcycle” | O1/O2 | Outside topic present, but no structural pricing moat or active-adult test follows automatically from rates | Higher volume/margin within O1 unless O2’s observable tests pass |
| Land-spend and option abandonment | O1/O3 | Already central; 224,275 lots, 55% optioned and $5.3bn 2026 spending plan | Orderly adjustment supports O1; qualifying retrenchment plus another land condition supports O3 |
| Construction-defect/warranty risk | O4 | Already weighed; outside 20% estimate lacks a PHM-specific primary trigger | No change unless qualifying reserve and uninsured costs meet O4’s observable threshold |
| November 15 land/buyback “company catalyst” | O1/O3 | **Absent:** asserted by MCH, but no company announcement or event was found | None without a primary announcement |
| Acquisition, distribution or material partner contract | O1/O2 | **Absent:** no pending material transaction or contract was identified | A later signed transaction would be mapped by its operating consequence |
| Mortgage, permitting and housing-cost policy | O1/O2/O3 condition | Already weighed; current actions direct future agency work and supply no quantified PHM effect | Demand stimulus stays O1 unless O2 tests pass; adverse land/price effects can contribute to O3 |

## Bridge

Each row changes one convention from the corrected **$89.68** probability-weighted value. These are diagnostics and are not applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| MCH $115 DCF | Discount rate: 9.39% equity hurdle → 10.00% proxy for its WACC | **−$6.46** | WACC and equity owner-cash rates are not economically identical |
| MCH $115 DCF | Explicit horizon: ten years → five years | — | P5 has not completed this run’s margin/capital-intensity fade, and MCH does not publish its annual FCF forecast |
| MCH $115 DCF | Terminal method: Gordon owner cash → 11× P10 owner cash, retaining the ten-year horizon | **−$26.60** | Outside method actually applies the multiple to P5 FCF, whose amount and definition are unpublished |
| MCH $115 DCF | Share count: 185.291754m → 191m | **−$2.68** | Annual 1.5% dilution convention not recomputed because policy holds shares constant |
| MCH $115 DCF | Terminal return on new capital: run’s 9.39% → reported 31% incremental ROIC | — | Outside capex, NOPAT and operating-balance-sheet bridge are not published; substituting 31% would violate the run’s stated balance sheet |
| MCH $115 DCF | Moat life | — | Report calls the moat narrow but supplies no explicit moat duration |
| StocksXray $109 composite | Rate: 9.39% → 4.86% risk-free + 4.30% ERP = 9.16% | **+$2.40** | Remaining composite depends on undisclosed model values and market-multiple filters |
| StocksXray $109 composite | Multiples/DCF/dividend/earnings-power average | — | Individual passing-model weights and cash-flow schedules are unavailable |
| FairCurve $139.18 simulation | Peer-relative simulation conventions | — | Peer set, scenario cash flows, discount convention, share count and probability inputs are unavailable |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Adaptive through-cycle operation | 49% | **$93.01** |
| O2 | Active-adult share capture | 20% | **$114.69** |
| O3 | High-cost land reset | 24% | **$70.26** |
| O4 | Construction-claims disruption | 5% | **$86.07** |
| O5 | Capital restructuring | 2% | **$0.00** |
| **Weighted** | **Scenario value** | **100%** | **$89.68** |

## Change log

No outside discrepancy was adopted.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None | — | No change | No change |