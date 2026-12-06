# Compare — Shift4 Payments, Inc. (NYSE: FOUR)

## Conclusion

No outside discrepancy warrants changing the refute-stage analysis. The corrected probability-weighted fair value remains **$52.29 per share** as of **November 24, 2026**:

- O1 Platform Flywheel: 35%, $99.91
- O2 Processor Equilibrium: 40%, $41.05
- O3 Roll-up Retrenchment: 20%, $4.51
- O4 Financial Restructuring: 5%, $0.00

Outside estimates generally use more favorable earnings and cash-flow definitions than the model. The largest apparent earnings disagreement largely disappears when normalized EPS is separated from GAAP earnings. Two public cash-flow models materially understate reinvestment by treating only property-and-equipment purchases as capex while omitting leased equipment and capitalized software.

All calculations were reproduced with decimal arithmetic in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261124T210018Z-c3f8/workings/05-compare-consensus.ps1). `[S]` denotes sourced, `[D]` derived and `[J]` judgment.

## Sources and quality

1. **Primary company and regulator records — controlling for facts.**

   - **S1:** Shift4 Payments, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), filed November 5, 2026: cover; financial statements pp. 4–8; debt Note 5 pp. 12–13; intangible assets, leased equipment, equity compensation and EPS Notes 8–14 pp. 15–19; liquidity pp. 33–35. Retrieved November 24, 2026.
   - **S2:** Shift4 Payments, [Q3 2026 Shareholder Letter](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), furnished November 5, 2026: non-GAAP definitions pp. 2–3; performance and segment growth pp. 4–6; guidance pp. 11–12; statements and reconciliations pp. 16–21. Retrieved November 24, 2026.
   - **S3:** Shift4 Payments, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), filed February 27, 2026: debt Note 11 pp. 104–105 and preferred-stock conversion terms pp. 118–119. Retrieved November 24, 2026.

2. **Sell-side research — potentially useful for expectations, but only an excerpt was publicly available.**

   - **S4:** StreetInsider’s republication of DA Davidson analyst Peter Heckmann’s October 7, 2026 comments, [“DA Davidson Reiterates Buy Rating on Shift4 Payments”](https://www.streetinsider.com/Analyst+Comments/DA+Davidson+Reiterates+Buy+Rating+on+Shift4+Payments+(FOUR)/27158948.html), paragraphs identifying a $68 target and 10%–11% 2027–2028 organic-growth forecasts. Retrieved November 24, 2026. The full report, valuation method, discount rate, cash-flow basis and share count were unavailable.

3. **Consensus aggregators — useful for the consensus comparison, subordinate to filings for facts.**

   - **S5:** MarketScreener, [“Shift4 Payments: Financial Data Forecasts, Estimates and Expectations”](https://www.marketscreener.com/quote/stock/SHIFT4-PAYMENTS-INC-107863247/finances/), November 20, 2026 snapshot: “Projected Income Statement” annual 2026–2028 revenue, EBIT, interest, EBT and net-income rows; “Cash Flow Forecast” capex and FCF rows. Retrieved November 24, 2026.
   - **S6:** QDD Research, [“Shift4 Payments Stock Report”](https://www.qddresearch.com/us/four/), report dated November 20, 2026: “Estimates and valuation” 2026–2028 revenue, EBITDA and normalized EPS rows and estimate-revision table. Retrieved November 24, 2026.
   - **S7:** StockAnalysis, [“Shift4 Payments Stock Forecast”](https://stockanalysis.com/stocks/four/forecast/), “Stock Price Forecast,” “Financial Forecasts” and source note; S&P Global data last updated November 23, 2026. Retrieved November 24, 2026.

4. **Transparent independent models — useful for convention bridges, but not authoritative.**

   - **S8:** MCH Analysis, [“Shift4 Payments Research 2026”](https://www.mchanalysis.com/research/four-research-2026.html), DCF discussion and model appendix: five-year horizon, 9.0% WACC, 8× final-year FCF terminal, $4.1 billion net debt, 96 million shares, $22.07 exit-multiple DCF, $60.25 Gordon cross-check and $41.59 blended result; analysis as of November 4, 2026. Retrieved November 24, 2026.
   - **S9:** Fundamentalytics, [“Shift4 Payments: Fair Value and Revenue”](https://fundamentalytics.com/stocks/four/), “Valuation” and quarterly cash-flow tables, model v1.6 dated November 11, 2026: $328.18 cash-flow value, 8.5% firm discount rate, 2.5% terminal growth and reported “capital spending” series. Retrieved November 24, 2026.

5. **Target summaries, user narratives, blogs, videos and AI-style summaries — lowest quality.**

   Simply Wall St’s $38/$50.18/$73.45 narratives are restatements of analyst target cases rather than disclosed intrinsic valuations. Videos, blogs and automated summaries lacking reproducible source reconciliation were screened only as leads and did not affect the analysis.

There is no post-valuation-date evidence window: the shell date and valuation date are both November 24, 2026.

## Date, basis and share-count alignment

MarketScreener’s annual consensus was linearly rebased to the model’s dates:

- Period 1, ending November 24, 2027: `37/365 × FY2026 + 328/365 × FY2027`.
- Period 2, ending November 24, 2028: `37/366 × FY2027 + 329/366 × FY2028`.

This interpolation is a limitation because Shift4 is seasonal; it is preferable to comparing unadjusted calendar years but is not a quarterly forecast. `[D]`

MarketScreener’s historical 2025 “net income” of $79 million maps to Shift4’s common-stockholder earnings rather than consolidated net income, so its projected net-income series was treated as common earnings. The source does not disclose projected NCI or preferred-dividend mechanics, making that mapping an inference. Consensus EPS in the table is therefore recalculated as net income divided by the run’s constant **90.374997 million** shares. `[D/J]`

QDD’s EPS is explicitly normalized. Its displayed EPS was rebased directly, and “net income” was derived as normalized EPS multiplied by 90.374997 million shares. It is not a published GAAP net-income forecast. `[S/D, S6]`

The run’s 90.374997 million shares remain more appropriate for this valuation than the 74.94 million basic count shown by data aggregators:

`74.943944m October 31 basic + 2.897424m unvested awards + 10.253296m preferred × 1.2224 maximum conversion rate = 90.374997m.`

The company reports the basic count and awards, while the preferred must convert by May 1, 2028 at 0.9780–1.2224 common shares per preferred share. This is conservative gross dilution, not a GAAP treasury-method count. `[S/D/J, S1 cover and Notes 13–14; S3 pp. 118–119]`

## Consensus comparison

MarketScreener’s rebased GAAP-like revenue is only $6.53 million above O2 in period 1 but $199.13 million above it in period 2. Its common-net-income estimates exceed O2 by $76.30 million and $40.71 million, respectively. `[D]`

The net-income decomposition is:

- **Basis:** observable net other/non-operating income that the owner-cash-flow model excludes with excess-asset income. Annual pretax amounts are derived from `EBT − EBIT + interest expense`: $15.1 million in 2026, $9.0 million in 2027 and negative $7.3 million in 2028. These were rebased and taxed at O2’s 18%/20% period rates.
- **Scale:** consensus-minus-O2 revenue multiplied by O2’s net margin.
- **Margin:** the residual, including operating-margin, interest, tax, NCI and any undisclosed attribution differences.

Thus the disagreement is principally a profitability assumption, not near-term revenue scale. The analyst-level tax, preferred-dividend and NCI forecasts are unavailable, so “margin” cannot be interpreted as a pure operating-margin bridge.

The normalized consensus is not comparable to model net income. In Q3 2026, Shift4 reported **$0.37 GAAP diluted EPS versus $1.49 non-GAAP EPS**. The reconciliation added $67 million of acquired-intangible amortization and $49 million of acquisition, restructuring, SBC and other adjustments, partly offset by $24 million of tax effects; non-GAAP EPS also assumed preferred conversion. `[S, S2 pp. 2 and 20]` Consequently, normalized EPS does not justify removing SBC or amortization from owner cash flow.

The probability-weighted model assigns zero revenue and net income to O4 because that outcome has a recovery valuation rather than a going-concern schedule. Therefore its period-1 and period-2 earnings are lower than a survival-conditioned consensus by construction. `[D/J]`

## Material outside views

### Consensus growth and profitability

MarketScreener projects 2027 and 2028 revenue growth of 9.54% and 9.35%, while DA Davidson’s October note expected 10%–11% organic growth. `[S, S4–S5]` The later Q3 primary evidence was mixed: organic constant-currency GRLNF grew 9%, payments-based GRLNF 18%, TFS 7%, and Subscription and Other declined 10%; management also reduced FY2026 GRLNF guidance about 4% and adjusted EBITDA guidance about 6% from the original ranges. `[S, S2 pp. 4–6 and 11–12]`

That evidence supports neither replacing O2 with the outside growth forecast nor creating a new outcome. O1 already represents sustained payments-led growth, while O3 covers continued TFS, macro and integration pressure. The analyst view has no distinct cause and remains uncertainty within the existing O1/O2 probabilities. `[J]`

### Reinvestment and outside free cash flow

The filing reports nine-month 2026 investment of:

- Equipment to be leased: $96 million
- Capitalized software: $90 million
- Property and equipment: $17 million
- Total of those three: **$203 million**

Shift4’s own adjusted-free-cash-flow definition also treats leased equipment, software and PP&E as capital expenditures. `[S/D, S1 cash-flow statement; S2 p. 21]`

MarketScreener nevertheless forecasts only $21.85 million of FY2026 capex. Fundamentalytics’ quarterly table records only $5 million for Q3 capital spending and consequently calculates $216 million of quarterly FCF from $221 million of CFO, even though total company-defined Q3 capex was $63 million: $28 million leased equipment, $30 million software and $5 million PP&E. `[S, S5 and S9; S2 pp. 17 and 21]`

Fundamentalytics’ approximately $328 per-share cash-flow value therefore rests on a reinvestment definition incompatible with both the filing and this run’s policy. It is rejected without changing the model.

### MCH valuation conventions

MCH’s disclosed exit DCF uses a five-year forecast, 9.0% WACC, 8× final-year FCF, approximately 96 million shares and $4.1 billion net debt to produce $22.07 per share. Its Gordon cross-check is $60.25 and its weighted blend $41.59. `[S, S8, DCF appendix and assumption register]`

Its evidence is stale relative to the valuation date: the analysis was run November 4, before Q3 results, and its $4.1 billion net-debt input came from a July 21 authored configuration whose latest-quarter derivation was unavailable. `[S, S8, provenance and balance-sheet sections]` The primary filing reports $5.539 billion debt principal, $1.242 billion unrestricted cash and $396 million settlement cash committed to merchant settlement. `[S, S1 debt note and liquidity section]`

Changing one convention at a time explains substantial movement, but the changes are not additive and do not reproduce MCH’s result because MCH uses FCFF, a different five-year operating path and rounded public schedules. None is applied.

### Targets

S&P Global’s 25-analyst mean twelve-month target was $49.18, with a $38–$77 range. DA Davidson’s October target was $68. `[S, S4 and S7]` Neither source discloses enough information to align the targets with the run’s owner-cash-flow basis, ten-year horizon, 90.374997 million shares, 9.32% equity discount rate or outcome probabilities. They are therefore not valuation inputs and produce no finding requiring correction.

## Limitations

- Full sell-side reports and their valuation schedules were unavailable; only targets, forecast summaries and one quoted excerpt could be inspected.
- Aggregator contributor counts and detailed tax, NCI, preferred-dividend and GAAP-normalization assumptions were not disclosed.
- Linear calendar-year rebasing does not capture quarterly seasonality.
- The outside-method bridge changes one convention at a time; its effects are deliberately not summed.
- MCH’s public schedule is rounded, while Fundamentalytics’ cash-flow definition omits material reinvestment.
- No outside source provides primary evidence requiring a change to the outcome causes or probabilities.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | MarketScreener, consensus aggregator: rebased GAAP-like net income exceeds O2 by $76.30m in P1 and $40.71m in P2, but primary Q3 evidence is mixed and the upside/downside is already represented within O1–O3. | Rejected | $0.00 |
| C2 | Outside discrepancy | QDD, data aggregator: rebased normalized EPS of $5.80/$6.81 is not comparable to model GAAP-like EPS because Shift4 excludes acquired-intangible amortization, SBC, acquisition costs and preferred dividends from non-GAAP EPS. | Rejected | $0.00 |
| C3 | Outside discrepancy | MarketScreener and Fundamentalytics, aggregator/public model: narrow capex omits leased equipment and capitalized software that the filing identifies as investment. | Rejected | $0.00 |
| C4 | Outside discrepancy | MCH Analysis, transparent independent model: $22.07 exit DCF and $60.25 Gordon value use a five-year horizon, FCFF, stale net debt, 96m shares and different terminal conventions; no primary evidence supports importing them. | Rejected | $0.00 |
| C5 | Outside discrepancy | StockAnalysis/MCH, aggregator and independent model: 74.94m and 96m share counts do not supersede the filing-derived 90.374997m conservative gross-claims count. | Rejected | $0.00 |
| C6 | Outside discrepancy | DA Davidson via StreetInsider, sell-side excerpt: 10%–11% organic growth and a $68 target predate Q3, disclose no valuation method and introduce no outcome cause absent from O1/O2. | Rejected | $0.00 |

## Consensus

USD millions except EPS. Outside GAAP EPS and normalized net income are derived using 90.374997 million shares.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1: to Nov. 24, 2027 | MarketScreener GAAP-like consensus, rebased | 5,469.24 | 159.20 | $1.76 |
| P1: to Nov. 24, 2027 | QDD normalized consensus, rebased | 5,423.95 | 524.63 derived | $5.80 |
| P1: to Nov. 24, 2027 | Probability-weighted model | 5,212.98 | 64.30 | $0.71 |
| P1: to Nov. 24, 2027 | O2 most likely | 5,462.71 | 82.90 | $0.92 |
| P2: to Nov. 24, 2028 | MarketScreener GAAP-like consensus, rebased | 5,980.94 | 200.98 | $2.22 |
| P2: to Nov. 24, 2028 | QDD normalized consensus, rebased | 5,905.46 | 615.08 derived | $6.81 |
| P2: to Nov. 24, 2028 | Probability-weighted model | 5,544.65 | 141.09 | $1.56 |
| P2: to Nov. 24, 2028 | O2 most likely | 5,781.81 | 160.26 | $1.77 |

## Gaps

Consensus GAAP-like net income minus O2; USD millions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | 76.30 | 7.89 | 0.10 | 68.31 |
| P2 | 40.71 | (4.52) | 5.52 | 39.72 |

## Bridge

Each effect is a standalone change from $52.29, not a cumulative reconciliation.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| MCH $22.07 exit DCF | Discount rate 9.32% → 9.00% | +$3.13 | — |
| MCH $22.07 exit DCF | Explicit horizon 10 years → 5 years, retaining the run’s Gordon mechanics | −$8.68 | MCH’s unrounded five-year operating schedule |
| MCH $22.07 exit DCF | Gordon terminal → 8× period-10 owner cash flow, retaining the ten-year horizon | −$16.57 | Exact MCH terminal uses five-year FCFF |
| MCH $22.07 exit DCF | Shares 90.374997m → 96m | −$3.06 | — |
| MCH $60.25 Gordon cross-check | Terminal growth 3.0% → 2.5% | −$2.25 | MCH FCFF and net-debt bridge |
| MCH $41.59 blended value | Scenario, Monte Carlo and peer weights | — | Scenario distributions, simulations and peer adjustments are not disclosed as run drivers |
| Fundamentalytics $328.18 DCF | Mechanically use its 8.5% firm rate as the equity discount rate | +$8.73 | Exact change is not economically equivalent because its DCF is FCFF |
| Fundamentalytics $328.18 DCF | Terminal growth 3.0% → 2.5% | −$2.25 | Starting FCF and reinvestment are incompatible with the filing |
| S&P Global mean target $49.18 | No disclosed convention | — | Cash-flow basis, discount rate, horizon, share count and target methodology |
| DA Davidson target $68 | No disclosed convention | — | Valuation method, discount rate, terminal method and share count |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None changed | — | — | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 0.35 | $99.91 |
| O2 | Processor Equilibrium | 0.40 | $41.05 |
| O3 | Roll-up Retrenchment | 0.20 | $4.51 |
| O4 | Financial Restructuring | 0.05 | $0.00 |
| **Weighted** |  | **1.00** | **$52.29** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None adopted | — | No change | No change |