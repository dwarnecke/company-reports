# RKLB — Compare

No outside discrepancy met the primary-evidence standard for changing the model. The probability-weighted value remains **$4.295351 per share**.

Full work and reproducible calculations are saved in [compare.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/RKLB-20261029T231355Z-fda1/compare.md) and [compare_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/RKLB-20261029T231355Z-fda1/compare_calc.ps1).

Valuation date: 29 October 2026. Security: Rocket Lab Corporation common stock, $0.0001 par value, Nasdaq Global Select Market, ticker RKLB. Dollar figures are millions except per-share amounts. Sources were retrieved 29 October 2026, 18:56–19:05 CDT unless stated otherwise.

## Principal findings

- Current sell-side reports were not publicly accessible. Aggregated estimates were available, but their individual acquisition, purchase-accounting and share-count assumptions were not. Ratings and price targets were excluded.
- The model is more loss-making than calendar-aligned consensus in P1 but more profitable in P2. That disagreement is not a primary-evidence finding.
- Northwise’s operating model is materially more optimistic by 2030, but its magnitudes depend on uncontracted Neutron cadence, Space Systems wins and margin expansion. Its valuation remains gated.
- R40’s disclosed $33.23 fair value is primarily a terminal-method disagreement: it applies 9.0 times terminal revenue, and its terminal value supplies 100% of enterprise value.
- The one material topic missing from the earlier outside-topic table was NASA’s Mars Telecommunications Network. NASA awarded the approximately $700 million contract to Blue Origin; no Rocket Lab revenue from it was in the model, so the result has no effect. [NASA, Contract Release C26-010, award and contract-value paragraphs](https://www.nasa.gov/news-release/nasa-selects-blue-origin-as-mars-telecommunications-network-provider/).

Primary records continue to support the existing partition. Rocket Lab moved Neutron’s first launch into 2027 ([SEC, Rocket Lab October 2026 Form 8-K, Items 7.01 and 8.01](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000067/rklb-20261014.htm)). Its June filing documents $2.356 billion of backlog alongside termination rights and customer concentration ([SEC, Rocket Lab June 2026 Form 10-Q, p.12 and MD&A pp.35–43](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000062/rklb-20260630.htm)). Iridium’s September filing supports recurring cash generation but also $2.159 billion of gross debt, mixed legacy-line performance and unresolved EMSS renewal ([SEC, Iridium September 2026 Form 10-Q, statements pp.4–6 and MD&A pp.24–34](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm)).

## Source ranking

1. SEC, regulator, government and company/customer records governed every adoption decision.
2. Full sell-side research would rank next, but current reports were inaccessible—a coverage gap.
3. Yahoo/S&P/FactSet consensus aggregators were used only for the required earnings diagnostic.
4. Northwise and R40 were treated as independent operating or valuation models.
5. Trade press and forums supplied leads only. AI summaries were excluded.

## Period-1 and period-2 consensus comparison

Yahoo’s explicitly GAAP table reported FY2026 EPS of **-$0.27** and FY2027 EPS of **-$0.09**, based on 12 and 15 analysts ([Yahoo Finance, “Earnings Estimate—GAAP”](https://finance.yahoo.com/quote/RKLB/analysis/)). The accessible 2028 aggregate was net income of **$82.3 million** from 17 analysts ([Simply Wall St, “Rocket Lab Future Growth,” breakeven update](https://simplywall.st/stocks/us/capital-goods/nasdaq-rklb/rocket-lab/future)). FactSet’s 19 October snapshot instead showed FY2027 EPS of **-$0.03**, demonstrating meaningful aggregator dispersion ([Boursorama/FactSet, “Prévisions de bénéfices”](https://www.boursorama.com/cours/consensus/RKLB/)).

Consensus was rebased to the model’s fixed 691.756197 million shares and day-weighted to the rolling period ends:

```text
FY2026 fixed-share NI = -0.27 × 691.756197 = -186.774173
FY2027 fixed-share NI = -0.09 × 691.756197 =  -62.258058

P1 consensus NI
= -186.774173 × 64/365 + -62.258058 × 301/365
= -84.091020; EPS = -0.121562

P2 consensus NI
= -62.258058 × 64/366 + 82.300000 × 302/366
= 57.022088; EPS = 0.082431
```

| Matching period | Model weighted NI | Model EPS | Aligned consensus NI | Consensus EPS | Consensus minus model |
|---|---:|---:|---:|---:|---:|
| P1 ending 2027-10-28 | -126.317468 | -0.182604 | -84.091020 | -0.121562 | +42.226448 NI / +0.061042 EPS |
| P2 ending 2028-10-28 | 98.849943 | 0.142897 | 57.022088 | 0.082431 | -41.827855 NI / -0.060466 EPS |

The sharper modeled transition reflects the acquisition timing and representative outcome paths. Consensus does not disclose which analysts incorporate Iridium, their amortization assumptions or their diluted counts, so it does not justify a correction.

## Outside operating and valuation models

Northwise’s Base case forecasts 2030 revenue of $5.625 billion, net income of $1.063 billion, owner free cash of $1.003 billion and 770 million diluted shares ([Northwise, Base Income Statement and Free Cash Flow tables](https://northwiseproject.com/research/rklb-stock-forecast)). C1 at P4, ending 28 October 2030, has $3.199 billion of revenue, $424.830 million of net income and $349.755 million of owner cash.

Northwise assumes 18 Neutron launches, $2.35 billion of Space Systems revenue and substantial communications and margin growth by 2030. Those topics are plausible, but primary evidence does not establish the magnitudes. Refute finding F6—long-range Space Systems growth without a demonstrated barrier—therefore remains unresolved rather than corrected.

Northwise also models 720–860 million shares across its cases. Merely dividing this run’s weighted equity by its 770 million Base count gives **$3.858877**, a **-$0.436473** diagnostic. It is not applied because the model policy expressly fixes shares and owner-funds shortfalls.

Northwise’s warning against recognizing internal Iridium launch or spacecraft invoices as consolidated revenue is valid, but the model already complies: modeled Neutron missions are revenue missions, while replacement investment is carried through capex.

R40 discloses a five-year horizon, 11% discount rate, 9.0-times terminal revenue multiple, 700 million shares and $33.23 fair value. Its terminal supplies 100% of enterprise value ([R40, “From cash flow to fair value”](https://r40.io/stocks/rklb/model/)). Changing one convention at a time from this run produces:

- 11% discount rate: **$2.999860**, effect **-$1.295491**.
- Five-year horizon with this run’s terminal economics: **$2.667267**, effect **-$1.628083**.
- 9.0-times P10 revenue terminal: **$22.512321**, effect **+$18.216970**.
- 700 million shares: **$4.244765**, effect **-$0.050586**.

The effects are independent diagnostics and are not additive. R40’s terminal multiple is unsupported by primary evidence or the moat classification and is not adopted.

## Required tables

### Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied? |
|---|---|---|---|---|---|
| Yahoo/Simply Wall St consensus aggregators | P1 loss is smaller, while P2 profit is smaller, than the probability-weighted model. | Reject as model input. Consensus is not primary evidence, and Iridium, amortization and share assumptions are unavailable. | Yahoo GAAP FY26/FY27 EPS; accessible 2028 NI aggregate. FactSet’s different FY27 estimate confirms source dispersion. | No DCF effect from two NI points. Earnings diagnostic: P1 +$0.061042 EPS; P2 -$0.060466 EPS. | No |
| Northwise Base operating model | 2030 revenue $5.625bn and owner FCF $1.003bn versus C1 P4 revenue $3.199bn and owner cash $349.755m. | Reject. Valid topics, unsupported magnitudes. | Backlog is nearer-term, cancellable and concentrated; Neutron shifted to 2027. | Upward direction; not recomputable without P5–P10 owner cash and terminal fade. | No |
| Northwise dilution model | 770m Base shares versus 691.756197m fixed shares. | Reject under the model policy; retain as a limitation. | Outside dilution bridge includes merger, financing and employee shares. | Simple denominator diagnostic **-$0.436473**. | No |
| Northwise internal-revenue warning | Internal Iridium replacement work must not be consolidated revenue. | Reject as a discrepancy; model already complies. | Neutron rows are revenue missions; replacement investment enters capex. | $0. | No |
| R40 transparent independent model | $33.23 using 11%, five years, 9.0-times terminal revenue and 700m shares. | Reject. Terminal multiple and durability lack primary support. | R40 states terminal value is 100% of enterprise value and predates the 14 October Neutron update. | Isolated terminal-convention effect **+$18.216970**; other convention effects are negative. | No |
| Public sell-side research | Detailed segment and acquisition assumptions may differ. | Unresolved coverage gap. Headline targets and ratings are excluded. | No current full report or reproducible method was publicly accessible. | Not computable. | No |

### Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Neutron launch and cadence | C1/C2 and C4/C5 | Already weighed. October 8-K moved first launch to 2027; dependable service requires repeated revenue missions. | No change. |
| Iridium close and approvals | C1–C3 versus C4–C5 | Already weighed: vote, HSR, funding and FCC filing completed; other approvals remained. | Conditional-close probability unchanged. |
| Iridium debt, integration and replacement | C3; conditions C1/C2/C6 | Already weighed: debt, guarantee, Aireon integration and replacement capital. | No change. |
| EMSS successor | C1–C3 | Already weighed. Current $110.5m annual arrangement runs only through March 2027. | Loss or reduction still helps trigger C3. |
| IoT, PNT, D2D and spectrum | C1–C3 | Already weighed. Existing products and spectrum, but adoption economics remain prospective. | Conditions paths; no structural terminal moat. |
| Internal Iridium eliminations | C1–C3 | Under-argued, now clarified. Internal invoices are not revenue. | $0; schedules already comply. |
| Fixed-price Space Systems economics | C1–C5 | Already weighed; refute F6 remains unresolved. | No evidence-supported alternative path. |
| Electron, Synspective, HASTE and defense awards | C1–C5 | Already weighed. Support core demand but remain execution- and termination-dependent. | No separate outcome. |
| NSSL Lane 1 | C1/C4; contrary evidence for C2/C5 | Already weighed. Bidding still requires successful Neutron flight. | No change. |
| NASA Mars Telecommunications Network | C1–C5 | Missing previously. NASA awarded Blue Origin the approximately $700m contract. | No Rocket Lab revenue was modeled; $0 effect. |
| Rocket Lab Germany/Mynaric expansion | C1–C5 | Under-argued. Company describes potential future scaling and pursued opportunities, not signed demand ([Rocket Lab Germany announcement](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-establishes-rocket-lab-germany-deliver-sovereign)). | Upside condition only; no growth or probability change. |
| Cash burn and outside funding | C6 and all solvent paths | Already weighed. Fixed shares and owner funding are accepted model conventions. | No policy change. |
| Macro, cyber, export and budget shocks | All | Already weighed as cross-cutting factors. | No new outcome. |

### Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| R40, $33.23 fair value | Discount rate 9.18% → 11%; owner cash and terminal reinvestment fixed | **-$1.295491**, value $2.999860 | — |
| R40 | Explicit horizon 10 years → 5 years; this run’s terminal economics retained at P5 | **-$1.628083**, value $2.667267 | — |
| R40 | Owner-cash perpetuity → 9.0-times P10 revenue | **+$18.216970**, value $22.512321 | — |
| R40 | Shares 691.756197m → 700m | **-$0.050586**, value $4.244765 | — |
| R40 | Outcome-specific assets/debt → outside net-debt bridge | — | Cannot consistently assign the outside amount across close and no-close outcomes. |
| R40 | Terminal RONIC and moat life | — | Not disclosed. |
| Northwise | Public operating model | — | Outcome values and probability weights are premium-gated. |
| Morningstar | Public valuation page | — | No accessible RKLB fair value or RKLB-specific DCF assumptions. |

Outcome table: ID | Name | Probability | Per-share value
---|---|---:|---:
C1 | Full-stack network | 0.34431120 | $6.4821
C2 | Network-led prime | 0.24932880 | $3.4584
C3 | Acquisition strain | 0.23086000 | $0.0000
C4 | Independent medium-lift | 0.09166500 | $8.9349
C5 | Electron-space core | 0.05383500 | $7.0993
C6 | Capital impairment | 0.03000000 | $0.0000
**Total / scenario value** |  | **1.00000000** | **$4.295351**

Change log: Finding | ID | Probability before → after | Value before → after
---|---|---|---
No outside discrepancy met the primary-evidence adoption rule | All | 1.00000000 → 1.00000000; individual probabilities unchanged | $4.295351 → $4.295351