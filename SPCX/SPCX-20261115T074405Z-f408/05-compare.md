# SPCX compare: outside disagreements do not support a model correction

## Conclusion

No outside discrepancy is adopted. The corrected refute-stage value remains **$24.08 per Class A share**, with unchanged outcomes and probabilities.

The disagreements are nevertheless large:

- Rebased S&P Global consensus implies period-1 revenue of **$164.64bn** and net income of **$47.80bn**, versus **$150.00bn and $16.96bn** in O2, the highest-probability outcome.
- By period 2, consensus implies **$317.73bn and $117.31bn**, versus O2’s **$180.00bn and $24.30bn**.
- Morningstar’s current **$70** probability-weighted DCF fair value is **$45.92 per share** above this run.

Those figures do not establish an error in the owner-cash model. Consensus simultaneously forecasts deeply negative free cash flow through 2028, and the available analyst work does not supply the D&A, capex, working capital, other reinvestment, borrowing and contract-duration inputs needed to translate its earnings forecasts into the policy’s owner-cash bridge.

Two items omitted or not updated in the earlier work are now recorded prominently:

1. **Government-contract scrutiny:** official Senate inquiries dated October 22 and November 13 request records concerning reported Starlink and Starshield restrictions in Ukraine. They establish an inquiry, not breach, termination, debarment or lost revenue.
2. **COLOSSUS II litigation:** on October 30 the district court denied xAI and MZX Tech’s motion to dismiss the Clean Air Act case. The claims proceed, but liability, an injunction and operating-capacity effects remain undecided.

Both are added as conditions inside the affected outcomes. Neither supports a probability or cash-flow change today.

All calculations reproduce in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261115T074405Z-f408/workings/05-compare-consensus-bridge.ps1).

## Outside-research quality and coverage

Sources were ranked as follows:

1. **Primary:** SEC filings and exhibits, SpaceX’s official transcript, court orders and official congressional correspondence. These decide factual discrepancies.
2. **High-quality outside research:** Morningstar’s signed analyst report and current company note. These provide a disclosed DCF framework but remain analyst judgments.
3. **Sell-side research:** Morgan Stanley and JPMorgan forecasts. The underlying current reports were inaccessible; only secondary summaries and practitioner excerpts were available. Their price targets were excluded entirely.
4. **Aggregators:** S&P Global consensus carried by Simply Wall St, plus StockAnalysis and QDD cross-checks. Useful diagnostically, but estimate basis and share normalization differ.
5. **Blogs, social media and AI summaries:** used only to identify topics.

The selected consensus source is Simply Wall St’s S&P Global feed because it provides revenue, earnings and analyst counts through 2028. It reports 37 analysts for 2026, 38 for 2027 and 34 for 2028. Its historical September 2026 “earnings” value equals the filed TTM common net loss of $3.431bn, so I treat its forward earnings as net income attributable to common; that is an inference because the aggregator does not publish the individual estimate adjustments. [Simply Wall St, “Space Exploration Technologies Future Growth,” table “Earnings and Revenue Growth Forecasts,” lines 405–418 and source description lines 458–530](https://simplywall.st/stocks/us/telecom/nasdaq-spcx/space-exploration-technologies/future).

Alternative aggregators illustrate the basis problem. QDD reports 2027 revenue of $177.503bn and EPS of $3.48, while StockAnalysis reports $181.32bn and non-GAAP EPS of $2.74. Those differences are why this report uses the S&P earnings total and recomputes EPS on this run’s **14.114063709bn** diluted shares rather than importing an aggregator’s EPS. [QDD Research, “SPCX Estimates and Valuation,” table lines 92–111](https://www.qddresearch.com/us/spcx/); [StockAnalysis, “SpaceX Stock Forecast,” Financial Forecast and data-source sections](https://stockanalysis.com/stocks/spcx/forecast/).

All electronic sources were retrieved November 15, 2026, approximately 02:52–02:59 CST.

## Consensus alignment

The fiscal-year consensus inputs are outside estimates, not future facts:

| Fiscal year, USD bn | Revenue | Net income/earnings |
|---|---:|---:|
| 2026 | $48.986 | $3.740 |
| 2027 | 181.320 | 54.157 |
| 2028 | 337.341 | 126.389 |

The rolling periods are rebased using exact calendar-day weights:

- Period 1, ending November 15, 2027:  
  `46/365 × FY2026 + 319/365 × FY2027`
- Period 2, ending November 15, 2028:  
  `46/366 × FY2027 + 320/366 × FY2028`
- Rebased EPS equals rebased net income divided by `14.114063709bn` shares.

This assumes revenue and income accrue evenly within each fiscal year. That is a material limitation for a business undergoing a rapid compute ramp, but no complete quarterly consensus sequence was accessible.

Consensus forecasts do not imply equivalent owner cash. The same S&P feed forecasts free cash flow of **negative $57.678bn, $149.951bn and $58.910bn** for 2026–2028. Consequently, adopting its revenue or earnings alone would omit the reinvestment responsible for the cash burn.

### Net-income gap

The consensus-minus-O2 gap is decomposed as:

`gap = basis + scale + residual margin/mix`

- **Basis:** latest-quarter interest income of `$0.873bn × 4 × (1−21%) = $2.759bn`, an estimated after-tax run rate. Consensus earnings may include it; the owner-cash model removes income earned by excess assets. The filing states that interest income comes from cash, securities and mutual-fund investments. [SpaceX Q3 2026 Form 10-Q, statement of operations p. 5 and MD&A p. 45](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).
- **Scale:** revenue difference multiplied by O2’s modeled net margin.
- **Margin:** the exact remainder. Because individual analyst models are inaccessible, this residual also contains any unidentified basis, tax, mix or one-off differences and is not a pure operating-margin measure.

The gap is overwhelmingly a margin/mix disagreement. Consensus’s derived net margins are approximately **29.0% in period 1 and 36.9% in period 2**, versus O2’s **11.3% and 13.5%**.

## Disagreements with named research

### Morningstar

Morningstar raised its fair value to **$70** after Q3. Its current decomposition is approximately:

- Space and Connectivity: **$35 per share**
- Cash: **$7**
- AI: **$28**

Its most likely AI case assumes commercially viable orbital data centers and carries a 55% probability, while the company remains rated narrow moat with very high uncertainty. [Morningstar, “SpaceX Earnings: We Raise Our Fair Value Estimate on Scaling Data Centers,” Fair Value, Economic Moat and Financial Strength sections, October 28, 2026](https://www.morningstar.com/stocks/spacex-earnings-we-raise-our-fair-value-estimate-scaling-data-centers-is-stock-buy).

The accessible current note does not disclose complete annual statements, terminal reinvestment, terminal return on new capital or diluted shares. Its June full report supplies the nearest disclosed method: a 9.3% WACC, projections through 2035, probability-weighted AI scenarios and a narrow-moat framework under which excess returns are expected for at least ten years. [Morningstar, “One Small Step for SpaceX, One Giant Leap of Faith for Investors,” pp. 2–14 and 18–19](https://assets.contentstack.io/v3/assets/blt9415ea4cc4157833/blt79ef370b1cd8ccfa/6a281d164579fd29219446d0/OneSmallStepForSpaceX_060826.pdf).

One-at-a-time convention changes explain only small portions of the $45.92 difference:

- Using 9.3% instead of 9.56% increases this run’s weighted value by **$1.34**.
- Ending the explicit forecast in 2035 rather than 2036 increases it by **$2.70** because period-9 ratios cash-convert better than the final modeled fade. This demonstrates terminal-timing sensitivity, not corroboration.
- Replacing the run’s $4.42 excess-assets contribution with Morningstar’s $7 cash contribution adds **$2.58**.

The effects are not additive and do not reconcile to $70. The remaining disagreement lies principally in operating cash flows, segment economics, terminal returns and scenario construction that the current Morningstar schedule does not disclose.

Morningstar’s company-level narrow-moat rating does not overturn refute finding R2. Morningstar attributes the advantage principally to Space and Connectivity, while R2 rejected an above-hurdle terminal return carried principally by unprotected SI compute. Those positions are not equivalent.

### Sell-side compute forecasts

Secondary reports attribute the following forecasts to sell-side analysts:

- Morgan Stanley: 2027 revenue around **$175bn**, 2028 revenue around **$289bn**, positive free cash flow in 2031 and 8.3 GW of 2028 capacity.
- JPMorgan: materially higher 2027 revenue and a 2028 GAAP EPS estimate of **$24.41**, dependent on rapid compute deployment, financing and continued strong demand.

The original reports were inaccessible. [Yahoo Finance, “Morgan Stanley Reiterates SpaceX Overweight,” November 9, 2026](https://finance.yahoo.com/markets/stocks/articles/morgan-stanley-reiterates-spacex-overweight-170837722.html); [Blockspace, “JPMorgan Lifts SpaceX Target,” October 29, 2026, lines 81–100](https://blockspace.media/insight/jpmorgan-raises-spacex-price-target/).

Primary evidence confirms only that management stated:

- 1.7 GW nameplate compute at September 30;
- a 2.5–3 GW end-2026 target;
- an incremental 10 GW and at least 13 GW total target for end-2027;
- a rough 50/50 internal/external allocation objective;
- pricing slightly above $50 per watt and a claimed sub-one-year payback on new deployments;
- Q1 2027 revenue guidance of $33–$37bn.

These are management targets, not delivered capacity or contracted utilization. Management also acknowledged that power, cooling and electrical infrastructure are limiting factors. [SpaceX, Q3 2026 webcast transcript, pp. 2 and 7–11](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf).

A mechanical `13 GW × 50%` implies 6.5 GW of external capacity, versus O2’s 2.2 GW period-1 external driver. That is a real modeling disagreement, but nameplate capacity is not utilization, the allocation can move between 40% and 60%, and most cloud contracts are terminable on 90 days’ notice. Primary evidence therefore supports retaining the target as a condition rather than replacing the central path with the target.

The $40bn Apollo commitment supports financing availability but remains subject to final documentation, pricing, delivery and closing conditions. [SpaceX Form 8-K, October 24, 2026, Item 8.01](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm).

### Tesla combination

Morningstar calls a combination highly likely, particularly while SPCX remains richly valued. No market-price premise may enter this run’s probability.

Primary evidence says the committees have not agreed on terms, a transaction is not guaranteed, Musk cannot participate in committee deliberations, and approval would require 50% of all Tesla shares rather than merely votes cast. [SpaceX Q3 webcast transcript, pp. 10–11](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf). That does not support changing O4’s 6% probability.

## New legal and political evidence

### Starlink and Starshield inquiry

The November 13 Senate Foreign Relations Committee demand asks SpaceX to preserve records concerning October and November restrictions affecting Ukraine and seeks information about contractual control, service modifications and compliance. [U.S. Senate Foreign Relations Committee, “Ranking Member Shaheen, Senator Coons Demand Elon Musk Preserve Documents,” November 13, 2026](https://www.foreign.senate.gov/press/dem/release/ranking-member-shaheen-senator-coons-demand-elon-musk-preserve-documents-regarding-ukraines-access-to-starlink-and-starshield/).

An October 22 Permanent Subcommittee on Investigations letter separately opened an inquiry into government dependence on Starlink and Starshield. [Senator Richard Blumenthal, “Congressional Inquiry into Starlink & Starshield,” October 22, 2026](https://www.blumenthal.senate.gov/newsroom/press/release/blumenthal-announces-congressional-inquiry-into-starlink-and-starshield).

These are primary facts about congressional activity. They do not yet establish who imposed restrictions, contractual breach, lost awards or debarment. The issue is added as a government-customer and regulatory condition inside O1–O5, principally affecting Connectivity and Space.

### COLOSSUS II power

On October 30, the Northern District of Mississippi held that the challenged combustion turbines were not “mobile sources” under Mississippi’s implementation plan and denied defendants’ motion to dismiss. The plaintiffs seek permits, controls, civil penalties and injunctive relief, but the order does not decide final liability or grant an injunction. [N.D. Miss., *NAACP v. X.AI Corp.*, No. 3:26-cv-00074, ECF 139, opinion and order, pp. 1 and 27–28](https://docs.justia.com/cases/federal/district-courts/mississippi/msndce/3%3A2026cv00074/52261/139).

This strengthens the previously identified power-permitting risk but provides no supported MW, revenue, capex or timing adjustment. It remains a condition inside O1, O2, O5 and O6.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | S&P Global consensus, carried by Simply Wall St, implies rebased P1 revenue/NI of $164.64bn/$47.80bn and P2 of $317.73bn/$117.31bn, materially above O2. The same source forecasts deeply negative FCF through 2028, and its detailed owner-cash inputs are unavailable. Source quality: data aggregator carrying institutional consensus. | Unresolved | No | Cannot compute: revenue and NI do not establish D&A, capex, working-capital investment, other reinvestment or borrowing |
| C2 | Outside discrepancy | Morningstar’s current probability-weighted DCF fair value is $70, comprising about $35 Space/Connectivity, $7 cash and $28 AI, versus this run’s $24.08. Source quality: signed independent analyst research. Current complete schedules and terminal assumptions are inaccessible. | Unresolved | No | Outcome effects cannot be mapped; substituting the outside total would mechanically add **$45.92 weighted**, a diagnostic only |
| C3 | Outside discrepancy | Secondary summaries attribute substantially faster compute deployment and earnings to Morgan Stanley and JPMorgan. Primary evidence confirms management’s 13 GW target, pricing claim and financing activity, but not delivered utilization, renewal, margins or cash conversion. Original reports inaccessible. Source quality: sell-side views available only through secondary reports. | Partly confirmed | No | Cannot compute without capex, depreciation, utilization, contract duration, interest and working-capital schedules |
| C4 | Outside discrepancy | Morningstar regards a Tesla combination as highly likely, while O4 carries 6%. Primary evidence shows no terms or agreement and a 50%-of-all-Tesla-shares approval hurdle. | Unresolved | No | Cannot compute because Morningstar gives no comparable unconditional transaction probability or current-holder exchange terms |
| C5 | Outside discrepancy | Official October 22 and November 13 congressional letters investigate reported Starlink/Starshield restrictions and government dependence. The inquiry was omitted from the earlier outcome discussion, but no breach, termination or lost award is established. | Partly confirmed | No | Cannot compute until contract findings, agency action or changed awards establish an operating effect |
| C6 | Outside discrepancy | The October 30 COLOSSUS II order denies dismissal and allows Clean Air Act claims to proceed. It does not decide liability, an injunction or curtailed power. | Partly confirmed | No | Cannot compute until an operating order, permit condition, penalty or replacement-power cost is established |

## Consensus

USD billions except EPS. Consensus rows are derived from fiscal estimates using exact calendar-day weights; model rows are reproduced calculations.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-15 | S&P consensus, rebased | **$164.64** | **$47.80** | **$3.39** |
| P1 ending 2027-11-15 | Probability-weighted model | 138.85 | 12.18 | 0.86 |
| P1 ending 2027-11-15 | O2 Terrestrial platform | 150.00 | 16.96 | 1.20 |
| P2 ending 2028-11-15 | S&P consensus, rebased | **317.73** | **117.31** | **8.31** |
| P2 ending 2028-11-15 | Probability-weighted model | 151.70 | 15.66 | 1.11 |
| P2 ending 2028-11-15 | O2 Terrestrial platform | 180.00 | 24.30 | 1.72 |

## Gaps

Consensus minus O2, USD billions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 ending 2027-11-15 | **$30.84** | **$2.76 estimate:** after-tax Q3 interest-income run rate excluded by the model | **$1.66:** revenue gap × 11.31% O2 net margin | **$26.42 residual:** margin, mix, tax and unidentified basis |
| P2 ending 2028-11-15 | **93.01** | **2.76 estimate:** same identified basis | **18.59:** revenue gap × 13.50% O2 net margin | **71.66 residual:** margin, mix, tax and unidentified basis |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 13 GW compute, price per watt and rapid payback | O1/O2; conditions O5/O6 | Already weighed; official transcript confirms these are targets and states power is limiting | Higher early revenue and capex; value direction indeterminate without cash conversion and renewals |
| Compute demand normalization and customer concentration | O2/O3/O5/O6 | Already weighed; Morningstar expects supply to catch demand, while the filing shows one SI customer was 34.5% of Q3 revenue and contracts may terminate on 90 days’ notice | Faster price fade or customer loss would shift operating paths toward O3/O5/O6 |
| Apollo equipment financing | O1/O2/O5/O6 | Already weighed; binding commitment but final rate, closing and deliveries remain conditional | Could increase debt funding and interest; not enough to replace `L` |
| Starship reuse and Flight 15 | O1/O2/O3 | Already weighed; outside report indicates upper-stage success and booster loss, with no retrieved primary postflight closeout | Repeated reuse would strengthen O1/O2; a single mixed flight does not |
| Terafab timing | O1 | Already weighed; management places large error bars around possible Q3/Q4 2028 volume production | Successful yield supports O1; delay leaves chip supply externally constrained |
| Starlink Mobile and 800 MHz | O1/O2/O3 | Already weighed; signed spectrum acquisition remains subject to regulatory closing; no Boost acquisition exists | Improves mobile capacity/distribution only after approval, deployment and customer acquisition |
| Tesla combination | O4 | Already weighed; no agreed terms and substantial voting hurdle | Would change O4 only after exchange terms establish current-holder economics |
| COLOSSUS II Clean Air Act case | O1/O2/O5/O6 | **Under-argued update:** October 30 dismissal denial postdates the filing discussion | Injunction, controls or replacement power could delay capacity and raise capex/opex |
| Starlink/Starshield congressional inquiry | O1–O5, principally Connectivity/Space | **Absent earlier:** official inquiries now exist, but no adverse contract finding | A substantiated breach or procurement response would reduce government revenue or raise compliance costs |
| Core Space/Connectivity value | O1–O5 | Morningstar assigns $35/share; Morgan Stanley assigns materially more, but segment cash-flow schedules are inaccessible | Cannot adopt without segment reinvestment, terminal returns and attributable debt |

## Bridge

Each effect changes only the named convention from the $24.08 model. Effects are not additive.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar current $70 / June disclosed method | Discount rate: 9.56% equity hurdle to disclosed 9.3% WACC | **+$1.34** | — |
| Morningstar current $70 / June disclosed method | Explicit horizon: terminal after P9 ending November 2035 instead of P10 ending November 2036 | **+$2.70** | — |
| Morningstar current $70 | Cash contribution: model excess assets $4.42/share to Morningstar $7/share | **+$2.58** | — |
| Morningstar current $70 | Terminal return on new capital | — | Current terminal RONIC and segment capital schedules are not disclosed |
| Morningstar current $70 | Moat life | — | Narrow-moat label implies at least ten years but does not disclose the affected segment’s terminal cash flows |
| Morningstar current $70 | Diluted share count | — | Current valuation share count is not disclosed in the accessible report |
| Morningstar current $70 | Scenario cash flows and probabilities | — | Only the 55% most-likely AI case and segment value totals are accessible; no complete scenario schedules |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 15% | **$52.18** |
| O2 | Terrestrial platform | 38% | **$21.36** |
| O3 | Connectivity refuge | 29% | **$22.26** |
| O4 | Tesla combination | 6% | **$21.36** |
| O5 | Capital impairment | 10% | **$3.92** |
| O6 | Financing reorganization | 2% | **$0.00** |
| **Probability-weighted** |  | **100%** | **$24.08** |

## Change log

No rows. No outside discrepancy was adopted, so probabilities and per-share values remain unchanged.