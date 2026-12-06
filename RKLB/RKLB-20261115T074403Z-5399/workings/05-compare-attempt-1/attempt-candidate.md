# RKLB — Compare

**Conclusion:** No outside discrepancy supports another model correction. The refute-adjusted outcomes, probabilities, and **$3.3794 probability-weighted scenario value** remain unchanged as of the **November 15, 2026** valuation date.

Accessible consensus predicts less revenue but substantially better near-term earnings than the highest-probability outcome. That disagreement is not adoptable because the consensus appears largely standalone, does not disclose Iridium closing assumptions or owner-cash reinvestment, and its annual and quarterly series are not fully internally consistent. New pre-valuation evidence—the 100th successful Electron launch and Synspective’s addition of Firefly as a launch provider—supports Electron’s operating record but also confirms customer multi-sourcing. Both effects were already represented in the model’s cadence and non-moat classification.

All calculations use decimal arithmetic and are reproduced in [05-compare-outside.ps1](C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261115T074403Z-5399/workings/05-compare-outside.ps1).

## Comparison basis

- Valuation date: **November 15, 2026**, read from PowerShell at 03:15 CST.
- Refute-adjusted value: **$3.379364 per share**.
- Diluted shares: **691.848784 million**, unchanged.
- Equity hurdle: **9.56%**, unchanged.
- Period 1: November 15, 2026–November 15, 2027.
- Period 2: November 15, 2027–November 15, 2028.
- Schedule units: USD millions except EPS and per-share values.
- Outside price targets and market quotations were not used in the DCF, outcome selection, or probabilities.

## Outside-research coverage and quality

| Rank | Source | Quality and use |
|---|---|---|
| 1 | SEC filings and company/partner announcements | Primary evidence used to settle factual questions, including transaction terms, shares, contracts, launches, and customer behavior. |
| 2 | Evercore analyses disclosed in Rocket Lab’s Form 424B3 | Primary record of the transaction adviser’s methodology, but prepared for the Iridium board’s merger analysis rather than as independent RKLB coverage. |
| 3 | Haitong International, April 13, 2026 initiation report | Direct sell-side report. Its estimates predate the Iridium transaction, later acquisitions, Q3 results, and recent contract awards. |
| 4 | BofA research summarized by TipRanks | Secondary account of sell-side research; the underlying report was inaccessible. Useful for identifying assumptions, not for establishing them. |
| 5 | MarketScreener consensus | Current data aggregator with annual and quarterly forecasts, but contributor counts, transaction scope, and some basis details are undisclosed. |
| 6 | Beating The Bull | Practitioner/blog analysis with disclosed scenario weights, but generic cases and no reproducible owner-cash bridge. |
| 7 | BeStock attribution of Morningstar fair value | Aggregated attribution. The original Morningstar report and methodology were inaccessible, creating a coverage gap. |

### Material outside views

MarketScreener reports 2026–2028 revenue of **$980 million, $1.342 billion, and $1.756 billion**, and net income of **negative $196.1 million, negative $74.63 million, and positive $46.46 million**. It also publishes quarterly revenue, EBIT, EBT, and net-income estimates used below. Its forecast share count is 632.021 million, which was replaced with this run’s 691.848784 million for EPS comparability. [MarketScreener, “Projected Income Statement: Rocket Lab Corporation,” annual and quarterly tables](https://www.marketscreener.com/quote/stock/ROCKET-LAB-CORPORATION-126208072/finances/).

The reported BofA methodology uses a long-term DCF, equal weighting of base, bull, and bear cases, and a **12% discount rate**. Its reported 2026–2028 revenue estimates are $977 million, $1.543 billion, and $2.254 billion; EPS estimates are negative $0.26, negative $0.08, and positive $0.16. The full report and case cash flows were unavailable. [TipRanks, “Rocket Lab Stock Outlook: Top BofA Analyst…” sections “Strong Orders,” “Iridium Deal,” and “Raising Revenue Estimates”](https://www.tipranks.com/news/rocket-lab-stock-rklb-outlook-top-bofa-analyst-trims-target-but-says-long-term-upside-still-strong).

Evercore’s filed analysis used 30–50 times 2027 revenue, 20–40 times 2028 revenue, and a 2031 future-share-price analysis based on 20–40 times revenue discounted at **15%–18%**. Those are revenue-multiple conventions, not an owner-cash DCF. [Rocket Lab/Iridium Form 424B3, pp. 86–87, “Analyses Relating to Rocket Lab”](https://investors.rocketlabcorp.com/static-files/c37526a8-6665-4db1-9754-8257f0d451a3).

Haitong’s April report forecast 2026–2028 revenue of **$844 million, $1.145 billion, and $1.485 billion**, net income of negative $137 million, negative $70 million, and positive $22 million, and used 60 times 2026 sales. The later evidence makes it unsuitable for correcting the current model. [Haitong International, “Rocket Lab USA: Dual Growth Engines…,” p. 1, forecast and valuation tables](https://pdf.dfcfw.com/pdf/H3_AP202604141821165464_1.pdf).

Beating The Bull assigns 25%/55%/20% weights to generic bull/base/bear cases and highlights Neutron, FCC approval, Iridium integration, launch stagnation, and government concentration. Its cases overlap several of this run’s mechanism-based outcomes and provide no owner-cash schedules. [Beating The Bull, “RKLB Stock Analysis & Fair Value,” scenario analysis and key risks](https://beatingthebull.com/stocks/rklb/).

BeStock attributes a **$50.63** fair value to Morningstar but does not provide the underlying Morningstar method; its page also reports a stale 586.24 million share count. [BeStock, “Price forecast” and “Key statistics”](https://www.bestock.tv/stocks/rklb/). The original Morningstar report could not be obtained.

## Consensus alignment

Consensus was re-dated as follows:

\[
P1=0.5(Q4\,2026)+Q1\text{–}Q3\,2027+0.5(Q4\,2027)
\]

\[
P2=0.5(Q4\,2027)+Q1\text{–}Q3\,2028+0.5(Q4\,2028)
\]

Q4 2028 was derived as FY2028 less the first three quarters. EPS was recalculated using 691.848784 million shares.

The consensus’s implied Q4 2028 EBT is negative $56.7 million despite positive EBIT and net income. This indicates that its annual and quarterly series likely use different analyst samples or update times. Period-2 basis comparisons are therefore diagnostics, not sourced operating forecasts.

Relative to I1:

- Period-1 consensus revenue is **$304.950 million lower**, but consensus net income is **$96.721 million higher**.
- Period-2 consensus revenue is **$795.600 million lower**, but consensus net income is **$232.158 million higher**.
- The largest period-2 difference is margin, not revenue scale.
- I1 assumes mid-period Iridium closing and subsequent consolidation. MarketScreener labels its forecast “current consolidation scope,” and its revenue path appears largely standalone. This is a judgment from the figures, not disclosed aggregator methodology.

## New evidence since the earlier stages

Rocket Lab completed its 100th Electron mission on November 14, before the valuation date. The company disclosed that Electron had completed eleven successful iQPS missions since 2023 and that iQPS had booked seven more through 2030. The mission occurred before the forecast period and its undisclosed revenue is not counted as a future receipt. The bookings support, but do not require increasing, the modeled 22–24 near-term annual Electron cadence. [Rocket Lab, “Rocket Lab Hits 100 Electron Launches,” November 14, 2026, mission and customer paragraphs](https://investors.rocketlabcorp.com/node/13556/pdf).

Synspective announced up to ten dedicated Firefly Alpha launches carrying as many as twenty satellites through 2030. Synspective expressly described Firefly as complementing its existing launch arrangements and said it wanted a diverse set of launch partners. This is primary evidence against Electron customer lock-in, but it does not cancel Rocket Lab’s existing Synspective contract. Research already declined to treat customer retention as a moat, and the model does not require Synspective exclusivity. [Synspective, “Selects Firefly Aerospace for Up to 10 Dedicated Alpha Launches,” November 10, 2026](https://www.synspective.com/news/firefly_mla/).

Rocket Lab’s Q3 release continues to support the modeled Neutron mechanisms: sixteen booked missions, several at the $70 million price, first flight no earlier than 2027, $3.6 billion backlog, and $270–290 million Q4 revenue guidance. It does not establish repeat-flight economics. [Rocket Lab, Q3 2026 results, highlights and guidance](https://investors.rocketlabcorp.com/node/13486/pdf).

The latest 10-Q reports 639.164 million common shares, 40.951 million preferred shares treated as common for EPS, and 11.170 million stock options and RSUs plus 0.256 million note shares excluded from reported diluted EPS only because losses made them antidilutive. That primary evidence rejects the lower aggregator denominators. [Rocket Lab Q3 2026 Form 10-Q, balance sheet and Note 17 “Net Loss Per Share”](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm).

All sources were retrieved November 15, 2026, approximately 03:10–03:20 CST. Figures described as “derived” below were calculated from the cited inputs.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **MarketScreener consensus, data aggregator:** re-based consensus has materially lower revenue but higher earnings than I1 and the probability-weighted model. The source does not disclose Iridium closing treatment, segment forecasts, reinvestment, or owner cash; its implied Q4 2028 EBT is also inconsistent with its EBIT and net-income progression. Primary filings support keeping closing and non-closing mechanisms separate. | Unresolved | No | Not computable for any outcome: adopting two years of aggregate revenue and net income would not define segment revenue, capex, working capital, financing, or terminal owner cash. |
| C2 | Outside discrepancy | **BofA via TipRanks, secondary sell-side summary:** reported DCF uses 12%, versus the policy’s 9.56%, and equal generic case weights. The underlying schedules were inaccessible. Its identified Neutron, Iridium, and Space Systems mechanisms are already represented. The rate discrepancy is rejected because policy fixes \(r\) from Treasury plus ERP. | Rejected | No | Changing only \(r\) to 12%: I1 −$1.735716; I2 −$0.762863; I3 $0; I4 $0; I5 −$0.993361; I6 −$0.545535; I7 +$0.059694; weighted **−$0.930683 exact diagnostic**. Forecast-driver effect is not computable. |
| C3 | Outside discrepancy | **Evercore analysis in Form 424B3, primary transaction record:** uses a 15%–18% cost of equity and 20–40 times 2031 revenue rather than terminal owner cash. It was prepared for a merger fairness analysis and does not override the prescribed rate or cash-flow convention. | Rejected | No | Rate only, 15%→18%: I1 −$2.832066→−$3.425205; I2 −$1.233687→−$1.480122; I3/I4 $0; I5 −$1.574419→−$1.850263; I6 −$0.887506→−$1.069357; I7 +$0.125836→+$0.185078; weighted **−$1.509108→−$1.814378 exact diagnostic**. The revenue-multiple effect is not separately recomputable. |
| C4 | Outside discrepancy | **Haitong International, direct sell-side report:** its 2026–2028 revenue and profit path is lower than the present model, but the report predates the Iridium transaction, Q3 results, later acquisitions, and recent contracts. Its 60-times-sales convention supplies no owner-cash bridge. | Rejected | No | Not computable: the report lacks updated transaction assumptions, capex, working capital, financing, and terminal owner cash for every outcome. |
| C5 | Outside discrepancy | **Beating The Bull, practitioner blog:** assigns 25%/55%/20% to generic bull/base/bear cases and a much higher outside fair value. Its cases combine acquisition closing, Neutron, integration, and multiple changes, so they cannot be mapped without overlap to I1–I7. | Rejected | No | Not computable: changing the weights would require inventing a mapping between overlapping case definitions and replacing the owner-cash terminal method with undisclosed sales multiples. |
| C6 | Outside discrepancy | **MarketScreener and BeStock, data aggregators:** forecast share counts of 632.021 million and 586.240 million are below the filing-supported 691.848784 million diluted count. The Q3 filing’s common, preferred, RSU/option, and note-share disclosures support retaining the run count. | Rejected | No | If only the denominator changed to 632.021m: I1 +$0.422697; I2 +$0.194647; I3/I4 $0; I5 +$0.604365; I6 +$0.613274; I7 +$0.427222; weighted **+$0.319894 exact diagnostic**. At 586.240m: I1 +$0.804418; I2 +$0.370426; I3/I4 $0; I5 +$1.150144; I6 +$1.167100; I7 +$0.813031; weighted **+$0.608779**. |
| C7 | Outside discrepancy | **Morningstar fair value attributed by BeStock, aggregator:** the original report, cash-flow forecasts, discount rate, horizon, moat life, and share count were inaccessible. The attribution therefore cannot be aligned reliably with this model. | Unresolved | No | Not computable for any outcome or weighted value because the underlying method and inputs are unavailable. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener consensus, re-based | $1,285.050 | $(94.436) | $(0.1365) |
| P1 | Probability-weighted model | 1,493.117 | (189.591) | (0.2740) |
| P1 | I1 Integrated Network | 1,590.000 | (191.157) | (0.2763) |
| P2 | MarketScreener consensus, re-based | 1,719.400 | 40.655 | 0.0588 |
| P2 | Probability-weighted model | 2,154.256 | (182.319) | (0.2635) |
| P2 | I1 Integrated Network | 2,515.000 | (191.503) | (0.2768) |

## Gaps

The gap is consensus net income minus I1 net income. “Basis” equals the difference in each side’s below-EBIT bridge and is split between net non-operating items and tax. Scale equals the revenue difference multiplied by I1’s net margin. Margin is the exact remainder.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **+$96.721** | +$27.719: +$31.638 net non-operating difference less $3.919 tax difference | +$36.663 | +$32.339 |
| P2 | **+$232.158** | +$35.877: +$88.175 net non-operating difference less $52.298 tax difference | +$60.580 | +$135.701 |

Each row adds exactly to the stated gap. MarketScreener does not disaggregate forecast net non-operating items into investment income, acquisition expense, debt expense, or other one-offs, so the basis cannot be split further without unsupported assumptions.

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Neutron first flight, repeat reliability, and cadence | I1/I5 versus I2/I3/I6/I7 | Already weighed. First flight remains “no earlier than 2027”; sixteen missions are booked but no repeat-flight economics exist. | A successful flight alone would not change outcomes; several repeat missions and demonstrated margins would move weight toward I1/I5. |
| Neutron $70 million pricing and constrained launch supply | I1, I5 | Already weighed through signed Q3 contracts and backlog. | Higher contracted pricing supports modeled revenue; it does not prove launch margin or reuse economics. |
| Iridium regulatory close and financing | I1–I4 versus I5–I7 | Already weighed. Financing and shareholder approval are advanced; FCC and foreign approvals remain outstanding. | Closing selects the I1–I4 branch; termination selects I5–I7. |
| Iridium replacement launches on Neutron | I1 | Under-argued outside topic. BofA and management identify internal demand, but no internal launch contract or quantified saving exists. | A signed replacement-launch plan would raise I1’s operating support; it would not be adopted from strategic intent alone. |
| Space Systems and defense awards | I1, I5, I6 | Already weighed through signed SDA, HASTE, spacecraft, and component contracts. | Additional awards matter through backlog conversion and program margin, not as a separate outcome. |
| 100th Electron launch and seven further iQPS bookings | I1, I5, I6 | **Missing from earlier stages; primary event dated November 14.** The mission succeeded before the valuation date. | Supports the existing Electron cadence and reliability assumptions; no value or probability change because the past launch is not a future receipt and contract economics are undisclosed. |
| Synspective adds Firefly for up to ten launches | I5–I7; Electron durability | **Missing from earlier stages.** Synspective says Firefly complements existing arrangements and provides a diverse launch portfolio. | Confirms multi-sourcing and the absence of customer lock-in. No change absent cancellation of Rocket Lab missions; future displacement would reduce Electron cadence. |
| Falcon 9 retirement and a 2028 launch bottleneck | I1, I5 | Under-argued. Trade press repeats the claim, but no controlling SpaceX commitment was found; signed Neutron contracts already capture observable demand. | If confirmed, it could support higher cadence or pricing; no probability change from an unverified industry-timing claim. |
| Consensus profitability by 2028 | All operating outcomes | Absent from primary management guidance. Aggregators forecast positive 2028 earnings but disclose no acquisition, reinvestment, or segment bridge. | Adoption would increase near-term margins, mainly in I1/I2/I5/I6, but cannot be applied without primary operating evidence. |
| Q4 net interest income and elevated cash balance | All | Management guides to $45 million Q4 net interest income. The DCF deliberately removes income earned on separately valued excess assets. | It explains part of outside near-term earnings differences but does not add value: the cash is already included as an excess asset and must not be counted twice. |
| CLPS 2 loss and AST/Firefly competitive launches | I1, I5, I6 | Already weighed as contrary evidence; no related CLPS revenue was modeled, and competing launch vehicles remain unproved. | Actual customer migration or contract cancellation would reduce relevant outcome revenue or probability; announcements alone do not. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| BofA DCF, as summarized by TipRanks | Discount rate 9.56% → 12%; all operating drivers, horizon, terminal growth, and shares unchanged | Value $3.379364 → $2.448681; **−$0.930683** | Equal-weight base/bull/bear cases because their full definitions and cash flows are unavailable. |
| Evercore future-share-price analysis | Discount rate 9.56% → 15% | Value → $1.870256; **−$1.509108** | 2031 horizon and 20–40 times revenue terminal convention; applying it would replace, not isolate, terminal owner cash. |
| Evercore future-share-price analysis | Discount rate 9.56% → 18% | Value → $1.564986; **−$1.814378** | Future net cash and diluted 2031 share count were not disclosed in reproducible form. |
| Morningstar fair value, attributed by BeStock | None | — | Original report, discount rate, moat life, explicit horizon, terminal return, and share count inaccessible. |
| Beating The Bull | None | — | Generic scenario weights overlap this run’s outcomes; underlying sales multiples and owner-cash schedules are undisclosed. |
| Haitong International | None | — | 60-times-2026-sales convention is not separable into discount rate, horizon, terminal RONIC, moat life, or share-count effects. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| I1 | Integrated Network | 32% | **$4.4654** |
| I2 | Network Anchor | 28% | **$2.0563** |
| I3 | Merger Overreach | 15% | **$0.0000** |
| I4 | Capital Restructuring | 3% | **$0.0000** |
| I5 | Launch Prime | 12% | **$6.3845** |
| I6 | Standalone Platform | 8% | **$6.4786** |
| I7 | Standalone Retrenchment | 2% | **$4.5132** |
| **Probability-weighted scenario value** |  | **100%** | **$3.3794** |

## Change log

No outside discrepancy was adopted; the change log is intentionally empty.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|