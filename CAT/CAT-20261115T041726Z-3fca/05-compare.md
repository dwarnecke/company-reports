# Caterpillar Inc. — Compare stage

No outside discrepancy met the primary-evidence standard for changing the model. The corrected probabilities and values therefore remain unchanged, including the **$430.50 probability-weighted scenario value**.

Outside research is substantially more optimistic, but the disagreement is not primarily near-term revenue:

- Rebased consensus exceeds O1 net income by **$2.558 billion in period 1** and **$3.875 billion in period 2**. Only **$0.299 billion** and **$0.576 billion**, respectively, are explained by higher revenue at O1’s net margin. Most of the gap is an opaque combination of higher assumed margins, normalization and nonoperating income.
- Morningstar’s current fair value is **$760**; its CAT-specific forecast, discount rate, terminal assumptions and share count are inaccessible.
- Trefis’ **$890.19** FCFF valuation uses a 9.50% WACC and 3.00% effective terminal growth. Moving the corrected model to those two conventions separately changes the weighted value by only **+$4.35** and **−$15.80**, respectively.
- Trade press reports that Anthropic took over $3.4 billion of OnePWR commitments covering 1.7 GW of Caterpillar generators. Caterpillar confirms its relationship with OnePWR, but neither Caterpillar, OnePWR nor Anthropic has confirmed the reported transaction.

All amounts below are USD millions except EPS and per-share values. “Sourced” means reported by the named publisher; “derived” means reproduced arithmetic; “judgment” identifies an unresolved analytical conclusion. Sources were retrieved November 14, 2026, approximately 23:18–23:30 CST.

Calculations are reproduced in [05-compare-consensus.ps1](/C:/Users/Dylan/projects/company-reports/CAT/CAT-20261115T041726Z-3fca/workings/05-compare-consensus.ps1), SHA-256 `B8DF8816075FE9EB362212E7FEABE573EDD6E99FED6920D84FEB8391189C3877`.

## Comparison base

The comparison starts from the Refute stage’s corrected model:

- Valuation date: **November 14, 2026**.
- Equity hurdle: **9.56%**.
- Diluted shares: **459.394174 million**.
- September 30 excess-asset proxy: **$3.529 billion**, still unresolved at the valuation date.
- Probability-weighted value: **$430.502241 per share**.
- The reported market quote and outside price targets were excluded, and no reverse DCF was performed.

## Source quality and coverage

| Rank | Source | Quality and use |
|---:|---|---|
| 1 | Caterpillar SEC filings, earnings releases and official transcripts; official counterparty or regulator documents | Primary evidence used to settle factual claims and determine whether a discrepancy changes the model. |
| 2 | Morningstar Equity Research | Named analyst research with an identifiable DCF methodology, but CAT-specific detailed assumptions are subscriber-only. |
| 3 | Trefis | Public interactive model disclosing valuation type, discount rate and effective terminal growth, but with incomplete downloadable schedules and capital bridge. |
| 4 | QDD Research and InsiderStreet | Data aggregators. Useful for consensus diagnostics, but contributor composition, adjustment policy and detailed income bridge are opaque. |
| 5 | Data Center Dynamics and other trade press | Leads only. Material claims require confirmation by a company, filing or contract. |

Full current sell-side reports and their cash-flow schedules were inaccessible. Public target-price snippets were excluded under the policy.

## Consensus normalization

QDD reports calendar-year consensus sales and an EPS series identified as **basic, normalized**:

| Calendar year | Revenue | Normalized basic EPS |
|---:|---:|---:|
| 2026 | 79,464 | $27.38 |
| 2027 | 88,639 | $32.51 |
| 2028 | 97,836 | $38.43 |

These are sourced outside figures from [QDD Research, “Caterpillar Inc CAT,” Estimates and valuation table, rows 2026–2028](https://www.qddresearch.com/us/cat/). InsiderStreet provides a useful source-dispersion check—$79.5/$88.7/$97.9 billion of revenue and $27.32/$32.32/$38.85 of EPS—but does not resolve the normalization bridge. [InsiderStreet, “Caterpillar Inc. Research,” Street estimates by fiscal year, rows 2026–2028](https://insiderstreet.ai/research/CAT).

Because QDD labels its EPS basic and normalized, the remaining 2026 component was derived from Caterpillar’s adjusted profit divided by each quarter’s basic weighted-average shares:

| Quarter | Adjusted profit | Basic shares | Derived adjusted basic EPS |
|---|---:|---:|---:|
| Q1 2026 | 2,581 | 463.4 | $5.569702 |
| Q2 2026 | 3,780 | 460.4 | $8.210252 |
| Q3 2026 | 3,319 | 459.1 | $7.229362 |

The inputs are sourced from:

- [Caterpillar Q1 2026 Form 10-Q, EPS computation and adjusted-results reconciliation, pp. 24 and 57–58](https://www.sec.gov/Archives/edgar/data/18230/000001823026000021/cat-20260331.htm).
- [Caterpillar Q2 2026 Form 10-Q, EPS computation and adjusted-results reconciliation, pp. 29 and 71–72](https://www.sec.gov/Archives/edgar/data/18230/000001823026000046/cat-20260630.htm).
- [Caterpillar Q3 2026 earnings release, adjusted-results reconciliation pp. 12–13 and share table p. 15](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm).

Therefore:

\[
\begin{aligned}
\text{Q4 consensus revenue}
 &=79{,}464-58{,}640=20{,}824,\\
\text{Q4 normalized basic EPS}
 &=27.38-5.569702-8.210252-7.229362\\
 &=6.370684.
\end{aligned}
\]

The model’s periods were reproduced as:

\[
\begin{aligned}
P1&=\text{Q4 2026}\times47/92+\text{FY2027}\times318/365,\\
P2&=\text{FY2027}\times47/365+\text{FY2028}\times319/366.
\end{aligned}
\]

Consensus EPS was multiplied by the model’s constant 459.394174 million diluted shares to rebase net income onto the model’s share count. This removes any share-count gap but does not transform opaque normalized EPS into a complete GAAP or owner-cash forecast.

The resulting normalized-consensus net-income margins are **16.51% in period 1** and **17.90% in period 2**, compared with O1’s **13.94%** and **14.49%**. This is a derived diagnostic, not evidence that O1’s operating margin is wrong: QDD does not disclose future adjustment items, ordinary investment income, affiliate income or the analysts’ full tax and interest bridges.

## Outside fair values

### Morningstar

Morningstar raised CAT’s fair value from $720 to **$760**, while retaining a **wide moat** and **medium uncertainty** rating. The update was available before the valuation date. [Morningstar, “24 New 4-Star Stocks This Week,” Caterpillar subsection, November 2, 2026](https://www.morningstar.com/stocks/24-new-4-star-stocks-this-week).

Morningstar describes its general method as forecasting future free cash flow and discounting it for timing and risk; competitive position enters its forecasts and moat assessment. [Morningstar, “Morningstar’s Approach to Rating Stocks,” DCF, discount-rate and fair-value sections, pp. 1–2](https://im.morningstar.com/im/mbr/stock_methodology_final.pdf).

The raw outside-minus-model difference is **+$329.497759 per share**. That is not a causal bridge. Morningstar’s current public material does not disclose CAT’s exact discount rate, explicit horizon, terminal return, moat-life assumptions or valuation share count, so none can be changed one at a time reliably. Its wide-moat view also does not resolve Refute finding R6: Caterpillar still does not disclose segment capital or service profit sufficient to prove that moated operations alone carry consolidated terminal returns.

### Trefis

Trefis publishes a **$890.19** estimate using an **FCFF-at-WACC** model, a **9.50% discount rate**, and **3.00% effective terminal growth**. It attributes 63.3% of its estimate to Power & Energy and says post-forecast returns on new capital fade toward the discount rate. [Trefis, “Caterpillar valuation,” Model Type, Valuation Highlights and terminal-value methodology, updated September 17, 2026](https://www.trefis.com/data/valuation/CAT?from=interactiveAnalysis).

The raw difference from the corrected model is **+$459.687759 per share**, but the disclosed conventions do not explain it:

- Mechanically changing only the model’s 9.56% owner-cash discount rate to 9.50% raises the weighted value by **$4.353013**.
- Changing every outcome’s terminal growth to 3.00%, while retaining the 9.56% hurdle, lowers the weighted value by **$15.804100**.
- Trefis values FCFF and then bridges enterprise value to equity, whereas this run discounts common-owner cash after interest, reinvestment and net borrowing. Its detailed debt, Financial Products, share-count and explicit-horizon schedules are unavailable, so the remaining gap cannot be reproduced.

These are method diagnostics only and are not model corrections.

## New outside topic: reported Anthropic order transfer

Data Center Dynamics reports that Anthropic agreed to a $3.4 billion arrangement covering 1.7 GW of Caterpillar generators by taking over commitments originally held by OnePWR. The report says the orders were placed approximately two years earlier and therefore describes a counterparty reassignment, not necessarily new Caterpillar backlog. [Data Center Dynamics, “Anthropic signs $3.4bn gas generator deal to support 1.7GW of data center power,” November 9, 2026](https://www.datacenterdynamics.com/en/news/anthropic-signs-34bn-gas-generator-deal-to-support-17gw-of-data-center-power/).

Primary evidence establishes that Caterpillar, OnePWR and Vero3 announced a strategic collaboration for data-center power, with a first 500 MW project expected to launch in 2026. [Caterpillar, “Caterpillar, OnePWR Solutions, and Vero3 Announce Strategic Collaboration,” March 2026](https://www.cat.com/en_IN/news/engine-press-releases/caterpillar-onepwr-solutions-and-vero3-announce-strategic-collaboration.html). However:

- Caterpillar has not announced the reported Anthropic reassignment.
- Anthropic’s prospectus contains no reference to Caterpillar, OnePWR or generators. [Anthropic, U.S. prospectus](https://ipo.anthropic.com/documents/us/prospectus.pdf).
- No purchase price payable to Caterpillar, delivery schedule, cancellation protection, deposit or service economics is disclosed.

If confirmed, the transfer would reduce financing and cancellation risk associated with existing OnePWR commitments and would support O1 relative to O4. Without primary confirmation or attributable CAT economics, it does not change either outcome or its probability.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | **Data-aggregator consensus:** QDD’s rebased normalized consensus exceeds O1 NI by $2.558 billion in P1 and $3.875 billion in P2. InsiderStreet reports slightly different estimates. Primary filings settle actual-to-date results and share count, but neither aggregator discloses future normalization, nonoperating income, tax or complete cash-flow assumptions. Quality: data aggregators. | **Unresolved** | **No** | O1 and weighted valuation effect **not computable**: only two years of normalized revenue/EPS are supplied, with no capex, working capital, borrowing or terminal path. O2–O6 are not directly affected. |
| **C2** | Outside discrepancy | **Morningstar $760 DCF:** current fair value is $760 with a wide moat and medium uncertainty, versus the model’s $430.50. Its CAT-specific discount rate, explicit horizon, terminal economics and share count are inaccessible. Quality: independent analyst research. | **Unresolved** | **No** | O1–O6 and weighted effect **not computable** convention by convention. Raw outside-minus-model difference is **+$329.497759**, a diagnostic rather than an applied effect. |
| **C3** | Outside discrepancy | **Trefis $890.19 FCFF model:** public inputs show 9.50% WACC and 3.00% terminal growth. Reproduced one-at-a-time changes are far smaller than its raw +$459.687759 difference; the FCFF/equity bridge and other schedules are inaccessible. Quality: independent interactive model. | **Partly confirmed** | **No** | Rate 9.50% diagnostic: O1 **+$4.9037**, O2 **+$5.9898**, O3 **+$3.9404**, O4 **+$2.2573**, O5 **+$2.2234**, O6 **$0**, weighted **+$4.3530**. Terminal `g=3%`: O1 **−$22.4398**, O2 **−$27.4824**, O3 **−$11.0541**, O4 **$0**, O5 **+$10.6850**, O6 **$0**, weighted **−$15.8041**. Diagnostics only. |
| **C4** | Outside discrepancy | **Reported Anthropic–OnePWR transfer:** trade press reports $3.4 billion and 1.7 GW, while primary evidence confirms only the existing Caterpillar–OnePWR collaboration. No party has confirmed the transfer or CAT economics. Quality: trade press lead, partly supported relationship but not transaction. | **Unresolved** | **No** | O1, O4 and weighted effect **not computable** without confirmation, CAT consideration, delivery timing and cancellation terms. O2, O3, O5 and O6 are not directly affected. |
| **C5** | Outside discrepancy | **Morningstar margin and moat view:** Morningstar’s public material identifies wide-moat CAT and cites possible 18%–22% margins. O1 and O2 already operate mainly in this range; O3–O5 are separate mechanisms under which cyclicality, overcapacity or service erosion defeats that path. No conflicting primary fact was found. Quality: independent analyst research. | **Rejected** | **No** | Exact **$0** for O1–O6 and weighted value; the outside view is already represented in the outcome distribution. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1: 2026-11-15 to 2027-11-14 | QDD normalized consensus, rebased | **87,863.559** | **14,506.919** | **$31.5784** |
| P1 | Probability-weighted O1–O5 contribution, unscaled 99% mass | 82,946.400 | 10,106.993 | $22.0007 |
| P1 | Full probability-weighted model | ≈83,326.4 including O6’s approximate pre-event revenue | **N/C**—O6 has an earnings envelope, not a representative NI | **N/C** |
| P1 | O1 Power-led expansion | 85,720.000 | 11,949.245 | $26.0109 |
| P2: 2027-11-15 to 2028-11-14 | QDD normalized consensus, rebased | **96,686.150** | **17,310.533** | **$37.6812** |
| P2 | Probability-weighted O1–O5 contribution, unscaled 99% mass | 87,473.334 | 10,209.317 | $22.2234 |
| P2 | Full probability-weighted model | **N/C**—O6 has no period-2 income statement | **N/C** | **N/C** |
| P2 | O1 Power-led expansion | 92,713.800 | 13,435.985 | $29.2472 |

## Gaps

Consensus minus highest-probability O1:

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | **+$2,557.674** | **N/C.** Share-count effect is exactly $0 after rebasing; future normalization adjustments and ordinary nonoperating/affiliate income are undisclosed. | **+$298.809**, using O1’s 13.939857% net margin | Pure margin **N/C**. Arithmetic residual is **+$2,258.865**, comprising margin plus the unquantified basis items. |
| P2 | **+$3,874.548** | **N/C.** Share-count effect is exactly $0; normalization and nonoperating assumptions are undisclosed. | **+$575.669**, using O1’s 14.491893% net margin | Pure margin **N/C**. Arithmetic residual is **+$3,298.879**, comprising margin plus the unquantified basis items. |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Record $78 billion backlog and capacity as the pacing constraint | O1, O2, O4 | **Already weighed.** Caterpillar reports record backlog, up approximately 96%, with large-engine orders extending to 2029 and turbines into 2030. [Caterpillar Q3 2026 transcript, pp. 2 and 16–24](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf). | Supports O1/O2 conversion but also increases O4’s duration and utilization exposure; no change. |
| Consensus assumes materially higher normalized profitability | O1, O2 | **Under-argued outside basis.** Revenue is only modestly above O1, while most NI difference is margin or undisclosed basis. | Would raise early O1/O2 earnings, but cannot be adopted without operating-margin, reinvestment and terminal support. |
| Reported Anthropic takeover of OnePWR commitments | O1, O4 | **Missing primary confirmation.** Existing CAT–OnePWR relationship is confirmed; the $3.4 billion/1.7 GW transaction is not. | If confirmed with firm CAT delivery economics, would reduce O4 counterparty risk and strengthen O1. |
| Services growth, $30 billion target and 18%–22% margin potential | O1, O2, O5 | **Already weighed; service economics remain under-disclosed.** Morningstar identifies the topic, but CAT still does not disclose service profit or agreement retention. | Strong service attachment favors O1/O2; weak attachment is O5. No change. |
| AI Assistant, connected fleet and autonomy | O2, O5 | **Absent as a separate mechanism, appropriately.** Caterpillar reports approximately 1.6 million connected assets, but no incremental revenue or return evidence. [Caterpillar, “Caterpillar brings intelligent solutions to life at CONEXPO-CON/AGG 2026,” AI Assistant section](https://www.cat.com/content/dam/catDotCom/documents/trade-press-releases/en_us/2026/march/40PR26.pdf). | Monetization evidence could strengthen O2 or service retention; currently remains product merit/capability rather than a new outcome. |
| Dealer inventory, rental loading and machinery cyclicality | O2, O3 | **Already weighed.** Current strength and the planned dealer-inventory drawdown support different causal branches. | Strong sell-through favors O2; channel correction drives O3. |
| Tariffs, price/cost recovery and permitting | O1–O5 | **Already weighed.** These are cross-cutting conditions, not distinct outcomes. | Affect margins and timing within the applicable outcomes; no probability change. |
| Cat Financial funding and credit | O6 | **Already weighed.** Subsequent note issuance supports access but does not eliminate tail risk. | Continued access opposes O6; a funding interruption would resolve it. |
| Morningstar wide moat versus the model’s moat classification | O1–O5 terminal economics | **Already tested in Refute R6.** The outside label does not supply segment capital, service profit or a new barrier. | No reclassification or terminal-return change. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $760 DCF | Raw outside result versus corrected model; no convention changed | **+$329.497759 diagnostic** | CAT-specific discount rate, explicit horizon, terminal return, moat life and valuation share count are inaccessible. |
| Trefis $890.19 FCFF/WACC | Mechanically change owner-cash discount rate from 9.56% to 9.50% | **+$4.353013 weighted** | This does not convert owner cash to FCFF or reproduce Trefis’ debt and Financial Products bridge. |
| Trefis $890.19 FCFF/WACC | Change every outcome’s terminal growth to 3.00%, retaining `r=9.56%` | **−$15.804100 weighted** | Trefis’ exact explicit horizon, post-forecast fade length and cash-conversion cap are unavailable. |
| Trefis $890.19 FCFF/WACC | Fade return on new capital to WACC | — | Not reproducible because the fade period and segment cash-conversion schedules are unavailable. |
| Trefis $890.19 FCFF/WACC | Share count and enterprise-to-equity bridge | — | Detailed share count, debt, cash and treatment of Financial Products funding are inaccessible. |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power-led expansion | 36% | **$484.32** |
| O2 | Synchronized buildout | 20% | **$578.95** |
| O3 | Machine-cycle reset | 25% | **$391.93** |
| O4 | Capacity overhang | 13% | **$218.44** |
| O5 | Aftermarket erosion | 5% | **$279.51** |
| O6 | Funding break | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$430.50** |

## Change log

No Compare-stage discrepancy was adopted.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| No applied C finding | O1–O6 and weighted | **Unchanged** | **Unchanged; weighted value remains $430.50** |