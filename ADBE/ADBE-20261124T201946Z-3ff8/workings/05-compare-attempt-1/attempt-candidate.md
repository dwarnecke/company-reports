# Adobe Inc. — Compare Stage

**Valuation date:** November 24, 2026.  
**Result:** No outside discrepancy is adopted. Refute’s corrected probability-weighted value remains **$369.93 per share**.

`[S]` denotes sourced, `[D]` derived, and `[J]` judgment. All online sources were retrieved November 24, 2026. Calculations are in [05-compare-diagnostics.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261124T201946Z-3ff8/workings/05-compare-diagnostics.ps1).

## Source hierarchy

| Rank | Source | Date and quality | Appropriate use | Principal limitation |
|---|---|---|---|---|
| 1 | Adobe filings and earnings materials | Primary company and regulator records through Q3 FY2026 | Shares, debt, reported results, guidance and accounting basis | No FY2027 guidance, churn or AI economics |
| 2 | Morningstar Equity Research | September 11, 2026; named analyst, post-Q3 independent research | Competitive interpretation, moat duration and disclosed fair value | Latest note omits discount rate, terminal growth and full valuation schedule |
| 3 | CMB International | June 12, 2026; analyst-certified sell-side report with forecasts and valuation table | Explicit forecasts and 12-times adjusted-earnings method | Predates Q3, the latest guidance and subsequent MAX announcements |
| 4 | Trefis | Updated September 17, 2026; transparent valuation platform | Stated FCFF, WACC and terminal-growth conventions | Segment forecasts, reinvestment and return on new capital are not fully disclosed |
| 5 | MarketScreener | Current November 24 consensus aggregation | Revenue, net income, interest and CFO-less-capex consensus | Contributors and accounting adjustments are not identified; “EBIT” is not historical GAAP operating income |
| 6 | Blogs, automated reports and AI summaries | Lowest quality | Leads only | Inconsistent dates, opaque methods or factual errors; not relied upon |

The primary checks remain:

- 389.2 million actual shares outstanding at September 18, 2026, 395.5 million latest-quarter diluted weighted-average shares, and management’s approximately 389 million Q4 assumption. The model retains the policy count of 389 million. See [Adobe Q3 Form 10-Q, cover and Note 12](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) and [Q3 earnings release, Q4 targets](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).
- $6,363 million balance-sheet debt, $5,639 million cash and short-term investments, and the previously corrected TTM financial baseline. See [Adobe Q3 Form 10-Q, Part I Item 1 and Note 14](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).
- No outside source supplied better primary evidence for shares, debt, excess cash or trailing results.

## Morningstar

Morningstar lowered its Adobe fair value to **$344 per share**, classified Adobe as **narrow moat** with **high uncertainty**, and forecast revenue growth below 10% through fiscal 2030. It cited slower RPO and ARR growth, uncertainty over free-to-paid conversion, AI competition and continuing long-term switching costs. See [Morningstar, “Adobe Earnings: Forward-Looking Metrics Under Pressure from Freemium Transition,” September 11, 2026](https://www.morningstar.com/stocks/adobe-earnings-forward-looking-metrics-under-pressure-freemium-transition).

That operating view maps principally to existing outcome B:

- AI is a defensive product requirement rather than a separate profit pool.
- Professional assets, workflows and switching costs continue.
- Revenue growth remains below 10%.
- Freemium expansion creates conversion uncertainty.

Morningstar’s downside concerns condition D, while its continued switching-cost thesis supports the barriers assumed in A–C. Thus it does not identify a missing causal outcome.

Morningstar’s earlier fully disclosed June schedule used 388 million shares, approximately 9% five-year revenue growth, a relatively flat 46% non-GAAP margin and a narrow-moat expectation that returns exceed the cost of capital for at least ten years. The latest September note does not disclose an updated discount rate, terminal growth rate, SBC treatment or reinvestment schedule.

A diagnostic bridge therefore changes only conventions that can be reproduced:

1. Changing 389 million shares to 388 million increases the run value by $0.95.
2. Applying the minimum narrow-moat convention—setting terminal `R = r` after period 10 in A–C—reduces the share-adjusted value by $20.88 to $350.00.
3. The remaining $6.00 difference to Morningstar’s $344 cannot be allocated among discount rate, forecast mix, reinvestment and cash-flow basis from the current note.

Primary evidence does not prove that Adobe’s barriers end in period 10. Conversely, Adobe’s lack of churn, conversion and AI-margin disclosure prevents treating them as certain. That uncertainty is already represented by the outcome probabilities, including D’s 20% moat-failure probability. No probability changes.

## MarketScreener consensus

MarketScreener’s current projected income statement reports:

| Fiscal year | Revenue | Net income | Platform EPS |
|---|---:|---:|---:|
| FY2026 | $26,607 | $7,314 | $18.24 |
| FY2027 | $29,037 | $8,204 | $21.43 |
| FY2028 | $31,232 | $9,129 | $24.36 |

Source: [MarketScreener, Adobe Projected Income Statement and Forecast Financial Ratios, annual November periods](https://www.marketscreener.com/quote/stock/ADOBE-INC-4844/finances/).

The platform’s published EPS is not used because the task requires the run’s 389 million shares. EPS is recalculated as consensus net income divided by 389 million.

Consensus is date-rebased to the model’s November 24 annual periods using a straight-line bridge:

- Period 1: `3/365 × FY2026 + 362/365 × FY2027`.
- Period 2: `2/365 × FY2027 + 363/365 × FY2028`.

No seasonality-aware daily analyst estimates exist, so this is a `[J]` approximation. The difference from using unadjusted fiscal-year values is small, but no inference is drawn from that.

### Net-income discrepancy

Against most-likely outcome B:

- Period 1 consensus net income is $365.9 million higher.
- Period 2 consensus net income is $632.8 million higher.

Revenue scale explains only $56.4 million and $79.5 million, respectively, using B’s forecast net margins.

A known interest component can also be calculated. MarketScreener forecasts $245.8 million date-rebased interest expense in period 1 versus B’s $267.2 million, producing a $16.7 million after-tax basis difference. In period 2, consensus interest expense is $266.5 million versus B’s $248.9 million, producing a negative $13.7 million basis difference.

The remaining basis-versus-margin split is not computable. MarketScreener’s historical FY2025 “EBIT” is $10,986 million, while Adobe’s reported GAAP operating income was $8,706 million. Its EBIT series therefore contains adjustments and cannot be used to infer a GAAP operating-margin forecast. The aggregator also does not disclose investment income, acquisition adjustments or each contributor’s tax treatment.

Adobe’s latest primary guidance supports approximately 35% FY2026 and 34% Q4 GAAP operating margins, but supplies no FY2027 or FY2028 margin target. See [Adobe Q3 earnings release, GAAP-to-non-GAAP target reconciliation](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm). Consequently, the consensus earnings gap does not supply primary evidence to raise B’s margin.

### Cash-flow basis discrepancy

MarketScreener forecasts date-rebased “FCF” of:

- Period 1: $11,272.4 million.
- Period 2: $12,233.7 million.

Its historical figures establish that this series is CFO less capex: FY2025 FCF of $9,852 million equals Adobe’s $10,031 million CFO less $179 million capex.

The run’s probability-weighted owner cash flow is $7,613.6 million and $7,912.2 million. The resulting $3,658.8 million and $4,321.5 million discrepancies are accounting-basis differences, not evidence of missing value. CFO less capex:

- adds SBC back through the cash-flow statement;
- does not deduct acquisitions and other economic reinvestment;
- does not apply the model’s borrowing convention; and
- can retain excess cash that the owner-cash-flow model treats as distributed value.

The stage policy expressly prohibits adding SBC back. The outside FCF series is therefore rejected as a model correction.

## Trefis

Trefis reports a **$330.57** Adobe value, updated September 17, 2026, using an FCFF sum-of-the-parts DCF, a **10.50% WACC** and **2.50% terminal growth**. See [Trefis, Adobe valuation](https://www.trefis.com/data/valuation/ADBE).

Changing one convention at a time produces:

- `r: 9.33% → 10.50%`: value falls from $369.93 to $310.25, a $59.67 reduction.
- `g: 3.50% → 2.50%`, after the rate change: value falls another $15.94 to $294.31.
- Trefis’s reported $330.57 is $36.26 above that diagnostic.

The residual cannot be recomputed because Trefis does not disclose segment forecasts, SBC treatment, detailed reinvestment, terminal return on new capital, share count or the complete SOTP equity bridge.

The rate difference is rejected because this run’s `r` is mandated as the current 4.92% Treasury plus Damodaran’s 4.41% implied ERP. The growth difference is rejected because Trefis supplies no company-specific primary support for 2.5%, while the Federal Reserve’s September 2026 long-run 2% real growth and 2% inflation medians imply a 4.04% nominal cross-check. The run’s 3.5% remains a judgment below that cross-check.

## CMB International

CMB International forecast FY2027 revenue of $29,287 million, adjusted net profit of $10,900.5 million and adjusted EPS of $27.88. It valued Adobe at **$300 per share** using **12 times FY2026 adjusted earnings**. See [CMB International, “Adobe: Business forecasts update and valuation,” June 12, 2026, Figures 1–3 and Financial Summary](https://hk-official.cmbi.info/upload/23556f67-b0bd-4f31-a9bc-eb42050848ba.pdf).

The report uses non-GAAP earnings and margins:

- FY2027 non-GAAP operating margin: 45.8%.
- FY2027 non-GAAP net margin: 37.2%.
- Adjusted net profit excludes costs that remain expenses in this run, especially SBC and intangible amortization.

Applying its 12-times convention to Adobe’s current FY2026 non-GAAP EPS guidance midpoint of $24.475 produces $293.70, or $76.23 below the run value. That is not a valid DCF bridge because it simultaneously replaces owner cash flow, ten-period forecasting, terminal economics and probability weighting with a one-year adjusted-earnings multiple.

The $300 target and $293.70 updated diagnostic are not used. Neither demonstrates an error in GAAP earnings, owner cash flow or the outcome structure.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Morningstar—quality rank 2, post-Q3 independent equity research—assigns Adobe a $344 fair value, narrow moat and high uncertainty, but its freemium and switching-cost thesis maps to B and its risk is already represented by D; [Morningstar, September 11, 2026](https://www.morningstar.com/stocks/adobe-earnings-forward-looking-metrics-under-pressure-freemium-transition). | Rejected | $0.00 |
| C2 | Outside discrepancy | MarketScreener—quality rank 5 consensus aggregator—has date-rebased net income $365.9 million and $632.8 million above B in periods 1 and 2, but its adjusted EBIT series and undisclosed nonoperating assumptions prevent a GAAP margin reconciliation; [MarketScreener projected statements](https://www.marketscreener.com/quote/stock/ADOBE-INC-4844/finances/). | Rejected | $0.00 |
| C3 | Outside discrepancy | Trefis—quality rank 4 transparent valuation platform—uses 10.50% WACC and 2.50% terminal growth for a $330.57 FCFF/SOTP value, but the run’s 9.33% rate is fixed by current primary inputs and Trefis supplies no primary evidence requiring 2.50% growth; [Trefis, September 17, 2026](https://www.trefis.com/data/valuation/ADBE). | Rejected | $0.00 |
| C4 | Outside discrepancy | CMB International—quality rank 3 analyst-certified sell-side research—uses 12 times FY2026 adjusted earnings for a $300 target, but the June report predates Q3 and excludes recurring expenses retained in this owner-cash-flow model; [CMB International, June 12, 2026, Figure 3](https://hk-official.cmbi.info/upload/23556f67-b0bd-4f31-a9bc-eb42050848ba.pdf). | Rejected | $0.00 |
| C5 | Outside discrepancy | MarketScreener—quality rank 5—forecasts CFO-less-capex of $11,272.4 million and $12,233.7 million versus weighted owner cash flow of $7,613.6 million and $7,912.2 million, but its measure adds SBC back and omits other reinvestment; [MarketScreener Cash Flow Forecast](https://www.marketscreener.com/quote/stock/ADOBE-INC-4844/finances/). | Rejected | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1, ending Nov. 24, 2027 | MarketScreener consensus, date- and share-rebased | $29,017.0 | $8,196.7 | $21.07 |
| 1, ending Nov. 24, 2027 | Probability-weighted model | $28,552.9 | $7,422.5 | $19.08 |
| 1, ending Nov. 24, 2027 | B — Professional Stronghold, most likely outcome | $28,809.6 | $7,830.8 | $20.13 |
| 2, ending Nov. 24, 2028 | MarketScreener consensus, date- and share-rebased | $31,220.0 | $9,123.9 | $23.45 |
| 2, ending Nov. 24, 2028 | Probability-weighted model | $30,528.1 | $7,862.6 | $20.21 |
| 2, ending Nov. 24, 2028 | B — Professional Stronghold, most likely outcome | $30,930.3 | $8,491.1 | $21.83 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | Consensus less B: **+$365.9** | **+$16.7** known after-tax interest difference; investment income and other adjustments not computable | **+$56.4** from $207.5 higher revenue at B’s 27.18% net margin | **+$292.9 residual**, but not computable separately from undisclosed basis items |
| 2 | Consensus less B: **+$632.8** | **$(13.7)** known after-tax interest difference; investment income and other adjustments not computable | **+$79.5** from $289.7 higher revenue at B’s 27.45% net margin | **+$567.0 residual**, but not computable separately from undisclosed basis items |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Trefis $330.57 FCFF/SOTP | `r` 9.33% → 10.50%, all other run assumptions retained | $(59.67), to $310.25 | — |
| Trefis $330.57 FCFF/SOTP | Then `g` 3.50% → 2.50% | $(15.94), to $294.31 | — |
| Trefis $330.57 FCFF/SOTP | Residual from reproducible conventions to reported value | +$36.26 | Segment SOTP forecasts, FCFF/SBC basis, reinvestment, terminal `R`, shares and equity bridge |
| Morningstar $344 | Shares 389 million → disclosed June-model 388 million | +$0.95, to $370.88 | Latest September note does not restate shares |
| Morningstar $344 | Then minimum narrow-moat convention: terminal `R = r` after period 10 for A–C | $(20.88), to $350.00 | Morningstar does not say returns cease exactly after year 10 |
| Morningstar $344 | Residual from reproducible conventions to reported value | $(6.00) | Current discount rate, terminal growth, cash-flow basis, reinvestment and probability treatment |
| CMB International $300 target | Replace owner-cash-flow DCF with 12× current FY2026 non-GAAP EPS midpoint of $24.475 | $(76.23), to $293.70 | Not a one-convention DCF bridge: changes earnings basis, horizon, terminal method and probability treatment |
| CMB International $300 target | Residual between updated multiple diagnostic and report target | +$6.30 | June earnings forecast, implementation share count and rounding |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $719.04 | $504.75 | $564.69 | $618.32 |
| B | $437.22 | $315.83 | $340.60 | $371.61 |
| C | $346.61 | $248.96 | $258.43 | $284.63 |
| D | $114.68 | $91.75 | $88.95 | $90.22 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Content Platform | 0.30 | $593.46 |
| B | Professional Stronghold | 0.35 | $366.19 |
| C | Enterprise Pivot | 0.15 | $289.42 |
| D | Workflow Unbundling | 0.20 | $101.55 |
| — | Probability-weighted fair value | **1.00** | **$369.93** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| — | — | No adopted discrepancy | No change |