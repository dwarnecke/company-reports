# AUR — Compare

The outside comparison produces no model correction. Aurora’s probability-weighted scenario value remains **$0.2917 per share** (**D**), with probabilities unchanged at 28%/37%/25%/10%.

Current consensus anticipates substantially more period-2 revenue than the model, while Morningstar’s $15 fair value requires undisclosed operating assumptions that cannot be reconciled to its stated 12.5% discount rate. Applying that rate alone lowers this run’s value to **$0.1779 per share** (**D**). Kerrisdale’s contrary unit-economics thesis identifies real unresolved risks, but primary evidence does not establish its pricing, drayage, or addressable-mile assumptions.

`S` = sourced fact; `D` = derived; `J` = judgment. Monetary schedules are USD millions unless stated otherwise. Calculations are reproduced in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261109T213917Z-1d91/workings/05-compare-consensus-bridge.ps1).

## Source quality and coverage

| Rank | Source | Quality and use |
|---:|---|---|
| 1 | Aurora SEC filings and filed shareholder materials | Primary evidence. Controls factual questions concerning results, shares, funding, contracts and management targets. |
| 2 | Morningstar and Morgan Stanley | Identifiable analyst research, but full reports were inaccessible. Morningstar’s direct summary was available; detailed assumptions and the Morgan Stanley report were available only through attributed secondary reproductions. This is a material coverage gap. |
| 3 | Kerrisdale Capital | Detailed practitioner research with disclosed short exposure. Useful for alternative mechanisms, but its factual and economic claims require primary verification. |
| 4 | Simply Wall St and StockAnalysis/S&P Global | Data aggregators. Used only for dated consensus diagnostics, not for probabilities or assumptions. Constituents and detailed forecast bridges are unavailable. |
| 5 | Fundamentalytics and social-media summaries | Automated/blog or secondary material. Used to identify disagreements, never as controlling evidence. |

Outside price targets, ratings, the market quotation and consensus estimates did not enter the DCF, probabilities, or outcome definitions. No reverse DCF was performed.

## Consensus comparison

Simply Wall St’s current aggregate contains these fiscal-year estimates (**S**):

| Fiscal year | Revenue | Net income |
|---|---:|---:|
| 2026 | $9 | $(977) |
| 2027 | $150 | $(1,018) |
| 2028 | $804 | $(773) |

StockAnalysis separately reports FY2026 revenue of $9.12 million and net income of negative $976.89 million, showing the first Simply Wall St row is rounded; StockAnalysis does not disclose later years without a subscription.

The estimates were rebased from fiscal years to the model’s periods:

- P1, ending November 9, 2027: 52/92 of implied Q4 2026 plus 313/365 of FY2027.
- P2, ending November 9, 2028: 52/365 of FY2027 plus 314/366 of FY2028.
- Reported 9M26 revenue and net income of $6 million and negative $727 million were removed before allocating the remaining FY2026 amount (**S**).
- EPS is rebased net income divided by the corrected 2,134.447857 million diluted shares (**D**), not the aggregator’s share convention.

The probability-weighted P1/P2 statement series requires a proxy for O4 because Capital Failure was valued directly from distress cash flows. P1 O4 net income of negative $874.42 million is backed out from its negative $930 million owner cash, $25 million D&A, $80 million capex and $0.58 million working-capital investment; P2 uses its negative $520 million funding flow as a zero-reinvestment loss proxy (**J/D**).

Consensus versus highest-probability O2 shows:

- P1 consensus revenue is $8.52 million below O2, while its loss is $61.50 million larger (**D**).
- P2 consensus revenue is $445.14 million above O2, while its loss is only $84.81 million larger (**D**).
- Consensus therefore embeds much faster P2 scaling and a materially different fixed-cost/margin path. Two annual estimates cannot establish the ten-year cash flows or terminal economics needed to alter the DCF.

### Net-income gap

The requested decomposition uses:

\[
\text{gap}=\text{consensus net income}-\text{O2 net income}
\]

\[
\text{scale}=(\text{consensus revenue}-\text{O2 revenue})\times\text{O2 net margin}
\]

The basis proxy is positive $40 million per period, derived by annualizing Q3’s $10 million of other income, net. Aurora says that quarterly amount primarily reflected interest on cash equivalents and investments; the model excludes excess-asset income while consensus “earnings” are GAAP net income. The aggregator does not disclose its other-income forecast, so the exact basis amount is not computable; $40 million is only an additive diagnostic proxy (**J/D**).

O2’s P1 and P2 net margins are negative 686.2% and negative 272.0%, respectively. Applying those margins to revenue differences produces very large scale and offsetting margin components. That instability is an economic consequence of Aurora’s fixed development spending, not evidence for changing O2.

## Outside valuations and disagreements

### Morningstar

Morningstar’s October 29 research maintained a reported **$15 fair value**, a **no-moat** rating and **Very High** uncertainty (**S**, outside research). An attributed reproduction reports:

- approximately 12.5% WACC;
- $2 billion of equity funding during 2026–2028;
- downside and upside fair values of $2.50 and $40.

The full cash-flow schedule, explicit horizon, terminal assumptions and share issuance terms were inaccessible.

Changing only the discount convention from this run’s 9.29% equity hurdle to 12.5%, while preserving the corrected O1 owner cash flows and terminal cash flow, produces (**D**):

- O1 explicit-period PV: $825.845 million;
- O1 terminal PV: $530.555 million;
- O1 value: **$0.6355 per share**, down $0.4062;
- weighted value: **$0.1779 per share**, down $0.1137.

This is strictly a diagnostic: Morningstar states WACC, while this model discounts owner cash to common equity at the required equity hurdle. The higher rate cannot explain Morningstar’s higher valuation. Its $15 value must therefore depend principally on undisclosed medium- and long-term operating cash flows, horizon, terminal economics, or share conventions.

Morningstar’s no-moat classification requires no bridge because Refute already removed terminal excess returns unsupported by a structural moat. Its $2 billion equity-funding assumption is partly consistent with Aurora’s filing, which says continued losses and additional capital raising are expected. The amount, timing and issuance prices are not primary-supported, however, and this run’s required owner-funding convention charges shortfalls as cash flows without changing shares.

### Kerrisdale Capital

Kerrisdale’s August 2025 short report argues that hub-and-spoke freight, drayage, terminals, OEM bargaining power and route-mapping requirements leave Aurora with an addressable market of about 17 billion miles and maximum software pricing near $0.50 per mile. It also argues that customer transfers and terminal handling erase savings on many routes (**S**, practitioner claim).

The primary evidence is mixed:

- Aurora subsequently targeted DaaS pricing above $0.85 per mile, approximately 250,000 annual miles per DaaS truck and delivery primarily between customer locations. Those are management targets, not demonstrated economics.
- In October 2026 Aurora said it expected site-to-site service for most customers over the coming months, directly addressing part of the terminal thesis.
- Aurora still has not disclosed realized DaaS pricing, endpoint costs, remote-support cost, insurance cost, maintenance, warranty or customer savings per mile.
- Charger’s 500-truck arrangement remains a non-binding MOU.

Kerrisdale therefore identifies a valid unresolved mechanism already represented in O2 and O3, but its numerical economics cannot be adopted. No signed per-share effect can be computed without verified contract and per-mile cost data.

### Morgan Stanley and the production delay

An attributed summary of Morgan Stanley’s October 29 report treats Aurora’s six-week production delay as a temporary sourcing and integration “speed bump,” citing the continuing 20-truck weekly target, more than 1,000 trucks by year-end 2027 and customer demand (**S**, secondary summary).

Aurora’s primary materials confirm the delay, material availability, component-quality and end-of-line testing causes, and those continuing targets. They cannot establish that the issue will prove temporary. Production execution was already a condition separating O1/O2 from O3, so no probability change follows.

### Fundamentalytics

Fundamentalytics produces no positive model value because Aurora has negative historical free cash flow and earnings. Its methods rely on reported history, peer multiples or a mechanical fade toward industry economics. It does not forecast Aurora’s distinct commercialization outcomes, so its “no value” result is not comparable to this scenario DCF and is not adopted.

## Outcomes and partition review

Every material outside topic fits the corrected partition:

1. Financing-driven bankruptcy, restructuring, liquidation or distressed sale is O4.
2. A solvent commercial withdrawal, licensing retreat, wind-down, or repeated failure to establish binding repeat deployments is O3.
3. O1 requires all customer-ownership, repeat-order, fleet, OEM-scale and positive-owner-cash tests to pass by P5 and persist for two period ends, no later than P6.
4. Every remaining future is O2.

Contract conversion, manufacturing execution, endpoint economics, competition, insurance, regulation and macro shocks affect which condition is met but do not create another mutually exclusive mechanism. The outcomes remain jointly exhaustive and pairwise exclusive. Neither Refute’s unresolved current NOL nor O4 recovery limitation was settled by outside research.

## Sources

All sources were retrieved November 9, 2026 at approximately 16:57 CST.

- Aurora Innovation, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), cover; statements of operations pp. 4–5; MD&A “Liquidity and Capital Resources,” pp. 20–21; other-income discussion pp. 19–20.
- Aurora Innovation, [Third Quarter 2026 Shareholder Letter](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm), pp. 2–3, 8–13 and 15–17.
- Aurora Innovation, [2026 Analyst and Investor Day presentation](https://ir.aurora.tech/_assets/_a79fe6f1ff1b34200e7f74a803ded825/aurora/db/937/10063/pdf/Aurora%2BAnalyst%2B%26%2BInvestor%2BDay%2B2026.pdf), DaaS economics and 2027–2030 targets, slides corresponding to extracted lines 471–540.
- Simply Wall St, [Aurora Innovation future estimates](https://simplywall.st/stocks/us/software/nasdaq-aur/aurora-innovation/future), analyst-estimate table, lines 445–450.
- StockAnalysis, [Aurora Innovation forecast](https://stockanalysis.com/stocks/aur/forecast/), financial forecast and source disclosure, lines 142–224.
- Morningstar, [Aurora Innovation Earnings: Shares Fall Following Near-Term Guidance Cut; Maintaining Valuation](https://www.morningstar.com/company-reports/1505622-aurora-innovation-earnings-shares-fall-following-near-term-guidance-cut-maintaining-valuation), October 29, 2026 summary; detailed report inaccessible.
- BeStock, [Aurora valuation](https://www.bestock.tv/stocks/aur/valuation/), Morningstar fair value, moat and uncertainty fields.
- Reddit reproduction, [Morningstar Q3 valuation excerpt](https://www.reddit.com/r/AURstock/comments/1xk0fdi/weekend_discussion_thread/), lines 288–310; secondary evidence used only to identify the reported WACC and funding assumption.
- Kerrisdale Capital, [Aurora short report](https://www.kerrisdalecap.com/wp-content/uploads/2025/08/Kerrisdale-Aurora.pdf), pp. 3–6, 20–40 and short-position disclosure p. 43.
- Reddit reproduction, [Morgan Stanley, “It’s Getting Real—SpeedBumps and All”](https://www.reddit.com/r/AURstock/comments/1xiamat/morgan_stanley_its_getting_real_speedbumps_and/), lines 22–39; full report inaccessible.
- Fundamentalytics, [Aurora valuation and filings-based models](https://fundamentalytics.com/stocks/aur/), valuation sections lines 45–51 and 282–302.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | Simply Wall St, a data aggregator, forecasts FY2026–28 revenue of $9m/$150m/$804m and net income of −$977m/−$1,018m/−$773m. Rebased P2 revenue is $445.14m above O2, but the source supplies neither a ten-year schedule nor terminal assumptions. Primary management targets do not establish the consensus path. | Rejected as a model correction | No | O1–O4 and weighted effect cannot be computed from two annual estimates |
| C2 | Outside discrepancy | Morningstar’s independent research reports $15 fair value, no moat, Very High uncertainty and approximately 12.5% WACC, but its detailed cash flows are inaccessible. Changing only the rate lowers this run’s value, so undisclosed operating assumptions drive the disagreement. | Unresolved | No | Rate component: O1 **−$0.4062 estimate**; O2–O4 **$0** at their floors; weighted **−$0.1137 estimate**. Full discrepancy not computable |
| C3 | Outside discrepancy | Morningstar reportedly assumes $2bn of equity funding in 2026–28. Aurora’s 10-Q, MD&A pp. 20–21, confirms further capital raising is expected and reports $270m of 9M26 ATM proceeds, but does not support the $2bn amount, timing or issue prices. Required model policy already charges owner funding without share-count changes. | Partly confirmed | No | Cannot be computed without issuance dates and prices; policy bars changing shares for owner shortfall funding |
| C4 | Outside discrepancy | Kerrisdale’s disclosed-short report estimates about $0.50/mile maximum pricing and argues drayage and terminals make most miles uneconomic. Aurora later targeted $0.85+/mile and site-to-site operations, but has not disclosed realized DaaS prices or complete per-mile costs. | Unresolved | No | O1/O2/O3 and weighted effect cannot be computed without verified contract, endpoint, insurance and support economics |
| C5 | Outside discrepancy | An attributed Morgan Stanley summary calls the six-week production delay temporary. Aurora’s Q3 letter pp. 8 and 12 confirms the causes and continuing ramp targets, but not that execution will recover. The delay was already a partition condition. | Partly confirmed | No | O1–O4 **$0**; weighted **$0** because no new mechanism or evidence was added |
| C6 | Outside discrepancy | Fundamentalytics’ automated filings-based models produce no positive value because historical earnings and free cash flow are negative. The method contains no commercialization-outcome forecast and therefore is not comparable to the forward scenario DCF. | Rejected | No | Cannot be computed; no forward cash-flow schedule is supplied |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-09 | Outside consensus, rebased | $130.3 | $(1,014.3) | $(0.475) |
| P1 ending 2027-11-09 | Probability-weighted model | 123.7 | (910.0) | (0.426) |
| P1 ending 2027-11-09 | O2 Hybrid Operator | 138.8 | (952.8) | (0.446) |
| P2 ending 2028-11-09 | Outside consensus, rebased | 711.1 | (808.2) | (0.379) |
| P2 ending 2028-11-09 | Probability-weighted model | 392.2 | (628.8) | (0.295) |
| P2 ending 2028-11-09 | O2 Hybrid Operator | 266.0 | (723.4) | (0.339) |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 ending 2027-11-09 | $(61.5) | **+$40.0 proxy**; exact consensus other income not computable | +$58.5 | $(160.0) residual conditional on basis proxy |
| P2 ending 2028-11-09 | (84.8) | **+$40.0 proxy**; future cash/investment income not computable | $(1,210.6) | +$1,085.8 residual conditional on basis proxy |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Conversion of Charger and Hirschbach’s 1,000 MOU trucks | O1 versus O2/O3 | Already weighed; Charger remains explicitly non-binding and no backlog is disclosed | Binding repeat orders would satisfy part of O1’s demand test; failed conversion supports O2/O3 |
| Six-week production delay and 20-truck weekly rate | O1/O2/O3 | Already weighed; primary Q3 evidence confirms causes and revised dates | Recovered production supports O1/O2; repeated misses support O3 |
| $2bn future equity requirement | O4 and all operating outcomes | Funding need already weighed; $2bn amount is missing from primary evidence | If unavailable, O4; if available, funds O1–O3 owner shortfalls under required convention |
| Endpoint, drayage and terminal economics | O1/O2/O3 | Quantitatively under-argued because primary per-mile customer economics remain undisclosed | Poor economics move futures from O1 toward O2/O3; no defensible probability increment is measurable |
| Consensus 2028 revenue ramp | O1/O2 | Outside estimate present; primary evidence supports 2027 and 2030 targets but not a specific FY2028 revenue | Would raise P2 revenue and investment; downstream owner cash cannot be established |
| OEM access and competitor commercialization | O1/O2/O3 | Already weighed: Volvo multi-sources autonomy, Kodiak has a binding Atlas program and Torc targets 2027 | Weaker Aurora access/pricing supports O2/O3; binding factory-scale access supports O1 |
| Insurance and autonomous liability | O1/O2/O3 | Already weighed; current pricing and severity remain unproved | Higher cost reduces margins and contract conversion; severe consequences classify by O3/O4 rules |
| Regulation and state permits | All outcomes | Already weighed; cross-cutting rather than a separate mechanism | Assigned to O4 if it destroys funding, O3 if it causes withdrawal, otherwise O1/O2 |
| International and adjacent applications | O1 | Already weighed and rejected as a present separate outcome | Adds operating upside only after core O1 tests pass |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar reported $15 fair value | Discount rate 9.29% → 12.5%; corrected cash flows unchanged | O1 **−$0.4062**; weighted **−$0.1137** | None for this isolated diagnostic |
| Morningstar | Economic moat → none | **$0**; Refute already removed unsupported terminal excess returns | None |
| Morningstar | $2bn equity issuance in 2026–28 | — | Issue dates, prices, incremental shares and treatment of proceeds |
| Morningstar | Explicit horizon, medium-term revenue/margins and terminal return | — | Full forecast and terminal schedule inaccessible |
| Morningstar | Share-count convention | — | Outside diluted count and future issuance schedule undisclosed |
| Fundamentalytics | Historical filings-based model produces no value | — | No prospective operating schedule or comparable terminal method |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | DaaS Platform | 28% | **$1.04** |
| O2 | Hybrid Operator | 37% | **$0.00** |
| O3 | Technology Retreat | 25% | **$0.00** |
| O4 | Capital Failure | 10% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$0.29** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None—no outside discrepancy was adopted | — | O1–O4 unchanged at 28%/37%/25%/10% | O1–O4 unchanged at $1.0416/$0/$0/$0; weighted value unchanged at $0.2917 |