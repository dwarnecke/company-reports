# SPCX — Compare

## Conclusion

No outside discrepancy warrants changing the refute-stage model. The corrected scenario value remains **$38.18 per Class A share** as of **November 11, 2026**, with the same outcomes, probabilities, and values.

The comparison nevertheless exposes three important disagreements:

- Rebased consensus revenue is moderately above the probability-weighted model in period 1—**$163.26bn versus $147.40bn**—but consensus net income is **$53.46bn versus $10.47bn**. The larger disagreement is therefore margin and accounting basis, not merely revenue scale.
- Outside estimates commonly use **13.581bn issued shares**, whereas the model uses **14.114bn diluted shares**. Using the issued count would add **$1.50 per share** to the weighted value, but the primary filing supports retaining dilution.
- Sell-side capital-spending estimates of roughly **$278bn–$473bn for 2027** are far above the model’s period-1 probability-weighted **$99.93bn**. Primary evidence confirms very high capital intensity but does not establish a forecast beyond Q4 2026, so the exact disagreement remains unresolved rather than corrected.

Outside price targets and the market quote did not enter the DCF.

## Evidence quality and coverage

Evidence was ranked as follows:

1. **Primary—highest weight:** SEC filings, company results and transcript, counterparty filings, and Google’s technical research.
2. **Named independent research:** Morningstar’s post-Q3 $70 fair-value analysis, with a disclosed scenario framework but an incomplete current DCF schedule.
3. **Sell-side research:** potentially useful, but the full Morgan Stanley, JPMorgan, KeyBanc and other notes were inaccessible. Only secondary summaries were available, making this a material coverage gap.
4. **Consensus aggregators:** MarketScreener and QDD provide estimates but do not disclose the constituent analysts or maintain consistent contributor sets across every quarterly and annual line.
5. **Practitioner research:** Lindy Capital gives transparent arithmetic but values SPCX using an EV/revenue multiple rather than owner cash flow.
6. **Automated sites and forums:** useful only as leads. Fundamentalytics contains a demonstrably incorrect share-count statement; Reddit excerpts were not used as primary evidence.

## Consensus alignment

MarketScreener reports December-year consensus of:

- 2027 revenue **$180.668bn** and net income **$53.619bn**.
- 2028 revenue **$335.221bn** and net income **$125.728bn**.
- Quarterly estimates through Q3 2028. The missing Q4 2028 figures were derived as annual less Q1–Q3: revenue **$124.265bn** and net income **$27.989bn**.

The model periods are not calendar years:

- Period 1 ends November 11, 2027.
- Period 2 ends November 11, 2028.

Each consensus period was therefore calculated as:

\[
50/92 \times \text{opening Q4}
+ Q1 + Q2 + Q3
+ 42/92 \times \text{closing Q4}.
\]

Consensus EPS was recalculated from rebased net income using the model’s **14.114063709bn diluted shares**, rather than the aggregator’s **13.581063709bn issued-share denominator**.

This produces period-1 consensus revenue of **$163.257bn**, only **$15.857bn** above the probability-weighted model, but consensus net income is **$42.992bn** higher. In period 2, the respective gaps are **$90.431bn** and **$96.345bn**.

The highest-probability outcome is O3, Connectivity anchor. Its revenue contracts slightly from period 1 to period 2 because it assumes compute scarcity pricing breaks and SI investment is curtailed. Consensus instead embeds continuing rapid compute expansion. Comparing consensus with O3 is therefore a comparison of different business mechanisms, not just different point estimates.

### Earnings-basis limitation

The consensus source does not provide a forecast reconciliation. SpaceX’s latest reported GAAP earnings included:

- Q3 interest income of **$0.873bn**, earned on cash and marketable securities.
- Q3 other income of **$1.025bn**, including investment and digital-asset gains.

The DCF excludes income associated with separately valued excess assets. The prospective consensus amount attributable to these items cannot be established. Accordingly, the gap decomposition leaves basis as an unknown \(B\), while still adding exactly:

- Period 1: \(B + 1.447 + (49.221-B) = 50.668\).
- Period 2: \(B + 11.766 + (104.628-B) = 116.395\).

The margin residuals shown below are therefore the residuals if \(B=0\), not sourced forecasts.

## Outside fair-value diagnostics

### Morningstar

Morningstar raised its post-Q3 fair value to **$70**, comprising approximately **$35** for Space and Connectivity, **$7** for cash, and **$28** for AI in its most likely scenario. It assigns that AI scenario a **55% probability** and classifies SpaceX as narrow moat.

Diagnostic convention changes:

- Replacing the model’s 9.39% equity hurdle with Morningstar’s previously disclosed 9.3% WACC raises the weighted value by **$0.56**. This is not like-for-like because Morningstar’s rate is a WACC while this run discounts equity owner cash flow.
- Replacing the model’s **$3.479/share** excess-assets contribution with Morningstar’s **$7/share** cash contribution raises the weighted value by **$2.64** after the equity floors. It is rejected because Morningstar’s convention does not reserve the **$43.277bn** minimum operating liquidity required by the model.
- Morningstar’s current report does not disclose a full annual owner-cash schedule, diluted denominator, terminal reinvestment rate, or terminal return on capital. Those differences cannot be recomputed faithfully.

### Morgan Stanley

A secondary report of Morgan Stanley’s methodology states an **11.3% WACC**, **12.1% cost of equity**, and September 30, 2027 target date. Applying only the 12.1% cost of equity to this run’s schedules reduces the scenario value by **$11.81 per share**, to **$26.37**.

That rate is not adopted: the policy fixes \(r\) at the contemporaneous Treasury yield plus Damodaran ERP. Morgan Stanley’s forward target price and September 2027 valuation date remain outside the DCF.

### Lindy Capital

Lindy Capital’s transparent $82 estimate uses:

\[
(87 \times 14 + 51) / 13.58 / 1.12^{1.2}.
\]

Its $87bn FY2027 revenue is 25% below the consensus available to that author, but the valuation applies a 14× EV/revenue multiple rather than forecasting owner cash. Its issued-share denominator alone would add **$1.50** to this run’s weighted per-share value; the multiple and terminal economics cannot be bridged without inventing an owner-cash schedule.

## Primary-evidence tests of outside topics

- **Near-term SI scale:** Management guided Q1 2027 revenue to **$33bn–$37bn**, year-end 2026 ARR to **$100bn**, and at least **13 GW** of compute by year-end 2027. These facts support the direction of the elevated consensus but do not establish the utilization, pricing, margin, or capital required throughout periods 1 and 2.
- **Capital intensity:** Q3 capex was **$19.6bn**, Q4 guidance is **$35bn–$40bn**, and management intends to add roughly 10 GW during 2027. This supports the concern behind much higher sell-side capex estimates. It does not establish whether future hardware is purchased, leased, vendor-financed, prepaid by customers, or delayed.
- **Orbital compute:** Google describes large-scale orbital compute as a research moonshot, with major thermal, communications, radiation and reliability challenges. Its analysis requires launch costs below roughly **$200/kg by the mid-2030s** for launch and operating costs to become comparable with terrestrial energy costs. This strengthens O4’s overbuild risk but does not contradict O1’s early terrestrial-compute path. The refute stage already removed unsupported terminal compute excess returns.
- **Boost Mobile:** News reports suggested a possible acquisition, but no primary announcement or agreement was found. Primary EchoStar filings support an existing long-term commercial arrangement under which Boost customers can access Starlink Direct to Cell; they do not support an acquisition.
- **Tesla combination:** Both companies have special committees, but SpaceX’s 10-Q says no determination has been made and no transaction is assured. Without terms, the issue remains a cross-outcome condition that would redefine the security perimeter.
- **Funding:** J.P. Morgan Asset Management identifies financing cost and capital availability as increasingly important for SpaceX-like neocloud investment. The Apollo GPU lease provides a concrete $40bn prospective funding source, but pricing and equipment schedules remain material conditions.

## Source register

All sources were retrieved **November 11, 2026, approximately 18:10 CST**.

- **SEC, primary:** [Space Exploration Technologies Corp., Form 10-Q for quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), cover page; Statements of Operations; Notes 8, 13 and 18; MD&A liquidity and Tesla-combination sections. Issued shares are at cover-page line 62; diluted equivalents at Note 13, lines 1250–1256; cash and securities at balance-sheet lines 131–135; debt at Note 8, lines 812–815; interest income at lines 227–230 and 1943–1944.
- **SpaceX, primary:** [Third Quarter 2026 Webcast Transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf), pp. 2–3 and 7–8. Compute, ARR, capex and Q1 guidance are at transcript lines 90–113 and 286–304.
- **MarketScreener, aggregator:** [Projected Income Statement and Consensus](https://www.marketscreener.com/quote/stock/SPACEX-SPACE-EXPLORATION--209670354/finances/?iSubCodezb=209671325), annual table lines 808–822, quarterly table lines 827–841, and EPS/share-count lines 902–905.
- **QDD Research, aggregator cross-check:** [SPCX Estimates and Valuation](https://www.qddresearch.com/us/spcx/), consensus table lines 92–111.
- **Morningstar, independent research:** [SpaceX Earnings: We Raise Our Fair Value Estimate](https://www.morningstar.com.au/stocks/spacex-earnings-we-raise-our-fair-value-estimate-scaling-data-centres-is-stock-buy), “Key Morningstar metrics,” “Fair value estimate,” “Economic moat rating,” and “Financial strength,” lines 135–162.
- **Morningstar, independent research:** [One Small Step for SpaceX, One Giant Leap of Faith for Investors](https://assets.contentstack.io/v3/assets/blt9415ea4cc4157833/blt79ef370b1cd8ccfa/6a281d164579fd29219446d0/OneSmallStepForSpaceX_060826.pdf), pp. 5–13, Exhibits 7, 11–13 and 16. The report discloses its $63 predecessor valuation, scenario probabilities and 9.3% WACC.
- **Lindy Capital, practitioner:** [SpaceX Deep Dive: Rockets, Starlink and a Costly AI Bet](https://lindycapital.com.au/spacex-spcx-stock-analysis/), fair-value section, lines 390–416.
- **Benzinga, secondary report of sell-side work:** [Morgan Stanley Says SPCX Will Be Cash-Flow Positive by 2031](https://www.benzinga.com/markets/tech/26/11/62851495/morgan-stanley-analyst-says-spcx-will-be-cash-flow-positive-by-2031-four-years-earlier-than-expected-cuts-borrowing-forecast-by-nearly-280-billion), lines 34–48. The original bank report was inaccessible.
- **Yahoo Finance, secondary report of sell-side work:** [Morgan Stanley Reiterates SpaceX Overweight](https://finance.yahoo.com/markets/stocks/articles/morgan-stanley-reiterates-spacex-overweight-170837722.html), methodology summary in the indexed article; direct retrieval was rate-limited. The full bank note was inaccessible.
- **J.P. Morgan Asset Management, practitioner:** [3Q26 Earnings Bulletin: Will Future Profits Justify Today’s Spend?](https://am.jpmorgan.com/us/en/asset-management/adv/insights/market-insights/market-updates/bulletins/3q26-earnings-bulletin-will-future-profits-justify-todays-spend/), “Make some Space for X” and “Is capital the next AI bottleneck?”, lines 46–55.
- **Google Research, primary technical evidence:** [Exploring a Space-Based, Scalable AI Infrastructure System Design](https://www.research.google/blog/exploring-a-space-based-scalable-ai-infrastructure-system-design/), “System design and key challenges,” especially “Economic feasibility and launch costs.”
- **EchoStar/SEC, primary:** [EchoStar Spectrum Sale and Commercial Agreement](https://www.sec.gov/Archives/edgar/data/1001082/000141540425000041/tmb-20250907xex99d1.htm), commercial-agreement paragraph covering Boost Mobile access to Starlink Direct to Cell.
- **Fundamentalytics, automated research:** [SPCX Fair Value](https://fundamentalytics.com/stocks/spcx/), latest 10-Q notes, lines 90–107. Its claim that diluted shares declined 70.6% conflicts with the primary filing.
- **Practitioner discussion, low-quality lead:** [Morgan Stanley note excerpt discussed by SPCX investors](https://www.reddit.com/r/SPCXInvestors/comments/1xni8ga/morgan_stanleys_adam_jonas_in_new_spacex_note/). Used only to locate the secondary reporting, not as evidence.
- **Calculation workings:** [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261111T225602Z-e1a5/workings/05-compare-consensus-bridge.ps1). Decimal control: \(10/4=2.5\); all re-basing, gaps, and convention effects were reproduced with `[decimal]` arithmetic.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | MarketScreener and Lindy use approximately 13.581bn issued shares; this run uses 14.114bn diluted shares. The 10-Q reports 13.581bn issued at October 15 and 533m Q3 dilutive options/RSUs. Recommendation: retain the diluted count. | Rejected | No | If issued shares were used: O1 **+$3.319**, O2 **+$1.932**, O3 **+$0.802**, O4 **$0**, O5 **$0**; weighted **+$1.498**. |
| C2 | Outside discrepancy | Rebased 40-analyst consensus revenue is $163.257bn/$299.136bn in P1/P2 versus weighted model $147.400bn/$208.705bn. Management’s Q1 guide and compute target support the direction, but not full-period utilization or price. | Partly confirmed | No | All IDs and weighted value: **not computable** without replacing segment drivers, margins and reinvestment together. |
| C3 | Outside discrepancy | Consensus net income is $53.462bn/$122.923bn versus weighted model $10.470bn/$26.578bn. Consensus provides no reconciliation for investment income, gains, SBC or other basis items; Q3 GAAP included $0.873bn interest income and $1.025bn other income. | Rejected as a model error; basis remains unresolved | No | All IDs and weighted value: **not computable** because prospective consensus basis items are undisclosed. |
| C4 | Outside discrepancy | Secondary summaries put Morgan Stanley 2027 capex near $278bn and KeyBanc near $473bn, versus weighted-model P1 capex $99.931bn. Q3/Q4 spending and the 13-GW target confirm high capital intensity, but not the analysts’ exact amounts. | Partly confirmed | No | All IDs and weighted value: **not computable** without evidence on GPU cost, lease/purchase mix, prepayments and commissioning lag. |
| C5 | Outside discrepancy | Morningstar’s June methodology used a 9.3% WACC versus this run’s 9.39% equity hurdle. The measures are not directly comparable, and policy fixes the latter as Treasury plus ERP. | Rejected | No | O1 **+$1.277**, O2 **+$0.679**, O3 **+$0.305**, O4 **$0**, O5 **$0**; weighted **+$0.564** diagnostic. |
| C6 | Outside discrepancy | A secondary Morgan Stanley summary reports a 12.1% cost of equity versus this run’s 9.39%. Its full report was inaccessible; the policy rate cannot be replaced by an outside analyst rate. | Rejected | No | O1 **−$26.745**, O2 **−$14.423**, O3 **−$6.220**, O4 **$0**, O5 **$0**; weighted **−$11.806** diagnostic. |
| C7 | Outside discrepancy | Morningstar’s current $70 fair value assigns $7/share to cash; the model adds $3.479/share of excess assets after reserving $43.277bn for operations. The 10-Q supports the gross cash balance but not treating all of it as excess. | Rejected | No | O1/O2/O3 each **+$3.521**; O4/O5 **$0** because floors remain binding; weighted **+$2.641** diagnostic. |
| C8 | Outside discrepancy | Morningstar gives its most likely AI scenario 55%; this run assigns 45% jointly to O1/O2, but Morningstar’s scenario also contains orbital capacity assumptions that do not map cleanly to the outcomes. | Unresolved | No | All IDs and weighted value: **not computable** without overlapping or redefining outcomes. |
| C9 | Outside discrepancy | Fundamentalytics says diluted shares fell 70.6%; the 10-Q instead shows the IPO-driven increase to 13.581bn issued shares and 533m Q3 dilutive equivalents. | Rejected | No | O1–O5 and weighted model: **$0.00**; the primary-supported model count was already correct. Its effect on the outside model is not computable because its denominator is undisclosed. |
| C10 | Outside discrepancy | Lindy’s $82 value uses FY2027 revenue × 14× EV/sales, $51bn net cash, 13.58bn shares and a 12% discount. It is a transparent multiple valuation, not an owner-cash DCF. | Rejected as a correction | No | Direct outside-value difference is not a scenario effect; allocation across O1–O5 is **not computable** without inventing cash-flow schedules. |

## Consensus

USD billions except EPS.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-11 | Consensus, calendar estimates re-based | 163.257 | 53.462 | 3.788 |
| P1 ending 2027-11-11 | Probability-weighted model | 147.400 | 10.470 | 0.742 |
| P1 ending 2027-11-11 | O3 Connectivity anchor, highest probability | 107.540 | 2.793 | 0.198 |
| P2 ending 2028-11-11 | Consensus, calendar estimates re-based | 299.136 | 122.923 | 8.709 |
| P2 ending 2028-11-11 | Probability-weighted model | 208.705 | 26.578 | 1.883 |
| P2 ending 2028-11-11 | O3 Connectivity anchor, highest probability | 106.748 | 6.529 | 0.463 |

## Gaps

Gap is consensus net income minus O3 net income; USD billions. \(B\) is the unknown consensus-versus-model basis amount.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 ending 2027-11-11 | +50.668 | **\(B\), not computable:** consensus supplies no investment-income, gain, SBC or normalization reconciliation | +1.447, using O3’s 2.598% net margin | **49.221 − \(B\)**; 49.221 is the arithmetic residual if basis is zero |
| P2 ending 2028-11-11 | +116.395 | **\(B\), not computable:** same limitation | +11.766, using O3’s 6.116% net margin | **104.628 − \(B\)**; 104.628 is the arithmetic residual if basis is zero |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Terrestrial SI capacity, scarcity pricing and 2027 revenue revisions | Drives O1/O2 versus O3/O4 | **Already weighed.** Q3 SI revenue, Q1 guidance, $100bn ARR target, 13-GW target and short contract duration are in the outcome mechanisms. | Higher early revenue and capex in O1/O2; no probability change without utilization, renewal and price evidence. |
| Capital requirements and external funding | Conditions O1/O2; drives O4/O5 | **Already weighed; outside concern reinforced.** Q4 capex guidance and Apollo financing are primary evidence; outside 2027 capex estimates remain unsupported forecasts. | Larger owner funding or debt, lower owner cash and potentially more probability in O4/O5 if financing is unavailable. |
| Starship Flight 15, full reuse and weekly cadence | Drives O1; conditions O2/O3/O4 | **Already weighed.** Flight 15 is after the valuation date; one catch would not establish repeatable reuse. | Successful repeated reuse raises O1 evidence; failure or cadence slippage supports O2/O3/O4. |
| Starlink Mobile spectrum and Boost distribution | O1/O3 | **Partly already weighed; acquisition rumor absent.** Spectrum and the Boost commercial arrangement are primary; no primary evidence supports acquiring Boost Mobile. | A signed acquisition would require new purchase price, subscriber, churn, ground-network and funding assumptions. |
| Orbital compute economics | O1/O4 | **Under-argued in the earlier outside-topic table.** Google identifies substantial technical hurdles and mid-2030s launch-cost requirements. | Delays orbital revenue within O1 or shifts weight toward terrestrial O2 and overbuild O4; no current change because early modeled compute is terrestrial and terminal excess returns were removed. |
| Potential Tesla combination | All IDs; security perimeter | **Already weighed.** Special committees exist, but there is no determination, exchange ratio or agreement. | A signed deal would require replacing the valued security and share denominator, not adjusting a single outcome driver. |
| Cursor integration, Grok applications and acquisition SBC | O1/O2 versus O3/O4 | **Already weighed.** Purchase accounting, retention awards and early revenue were included. | Adoption success supports internal compute demand; failure raises impairment and capital-overbuild exposure. |
| Compute customer concentration and terminable contracts | O1/O2 versus O3/O4/O5 | **Already weighed.** Primary contracts and termination rights informed the outcomes. | Longer renewals and customer diversification support O1/O2; termination or repricing supports O3/O4/O5. |
| Launch and connectivity cost advantage | O1/O3 terminal economics | **Already weighed.** Morningstar’s narrow-moat opinion is consistent with the research classification, but is not primary evidence. | No change; only demonstrated durable cost and retention advantages support terminal excess returns. |
| Management bandwidth and four days per week in Memphis | Conditions all operating outcomes | **Already present in the primary transcript but not a separate mechanism.** | Execution slippage would manifest through compute, Starship or Connectivity milestones already resolving the outcomes. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Morningstar June framework | Replace 9.39% equity hurdle with disclosed 9.3% WACC | **+$0.564 weighted** | WACC is not directly comparable to an equity owner-cash discount rate; diagnostic only |
| Morningstar post-Q3 $70 fair value | Replace $3.479/share excess assets with $7/share cash | **+$2.641 weighted** | Exact debt and operating-cash treatment is not disclosed |
| Morningstar post-Q3 $70 fair value | Extend explicit horizon toward its long-term AI scenarios | — | **Not recomputable:** no complete annual owner-cash schedule |
| Morningstar post-Q3 $70 fair value | Apply its terminal return on capital or moat life | — | **Not recomputable:** terminal reinvestment, return and fade are undisclosed |
| Morningstar post-Q3 $70 fair value | Replace diluted share count | — | **Not recomputable:** current report does not disclose its fully diluted denominator |
| Morgan Stanley secondary methodology | Replace 9.39% with reported 12.1% cost of equity | **−$11.806 weighted** | Full report inaccessible; price target and forward valuation date excluded |
| Morgan Stanley secondary methodology | Move valuation date to September 30, 2027 | — | **Not recomputable:** intervening cash flows and complete forecast were unavailable |
| Lindy Capital $82 estimate | Replace 14.114bn diluted shares with 13.581bn issued shares | **+$1.498 weighted** | None for the denominator-only diagnostic |
| Lindy Capital $82 estimate | Replace DCF terminal economics with 14× FY2027 EV/revenue | — | **Not recomputable:** the multiple supplies no owner-cash, reinvestment or terminal-return schedule |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 0.28 | $84.58 |
| O2 | Compute pivot | 0.17 | $49.23 |
| O3 | Connectivity anchor | 0.30 | $20.43 |
| O4 | Capital overbuild | 0.20 | $0.00 |
| O5 | Balance-sheet break | 0.05 | $0.00 |
| **Weighted** | **Scenario value** | **1.00** | **$38.18** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None—no outside discrepancy met the primary-evidence standard for adoption | — | Unchanged | Unchanged |