# Veeva Systems Inc. — compare stage

Outside research does not establish a correction to the refute-stage valuation. The outcome set, probabilities, assumptions, and **$157.17 probability-weighted value per share remain unchanged**.

The comparison calculations are rerunnable in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261124T202031Z-5e98/workings/05-compare-consensus.ps1). It loads the corrected refute model, uses `[decimal]` arithmetic, and preserves its `90.909090909091` control result for discounting $100 one year at 10%.

## Source ranking and alignment

| Rank | Source | Quality and use |
|---:|---|---|
| 1 | Veeva SEC filings and furnished guidance | Primary evidence governing reported results, shares, cash, debt, SBC, and the accounting basis |
| 2 | Morningstar Equity Research | Professional analyst research with a current fair value and moat judgment, but the accessible Veeva note does not disclose its discount rate or complete forecast |
| 3 | University of Iowa Henry Fund | Transparent, primary-source-based ten-year model with disclosed forecasts and valuation inputs; student research dated April 20, 2026 and therefore stale against Q2 and November guidance |
| 4 | S&P Global consensus relayed by StockAnalysis, and QDD’s consensus table | Current aggregates of sell-side estimates, but individual analysts’ models are unavailable and EPS is normalized/non-GAAP |
| 5 | Blogs, automated quantitative reports, and video research | Useful for identifying possible disagreements, but lower provenance and generally incomplete accounting reconciliations |

Original sell-side reports underlying the consensus and targets were not publicly available. Targets are excluded from the valuation and probability judgments.

All external sources below were retrieved November 24, 2026.

## Consensus comparison

### Source and basis

QDD’s November 20 consensus table reports:

- FY2027 revenue `$3,689m` and normalized EPS `$9.23`.
- FY2028 revenue `$4,140m` and normalized EPS `$10.24`.
- FY2029 revenue `$4,648m` and normalized EPS `$11.48`.

Its historical table labels the same EPS series “normalized”; the figures therefore are not GAAP EPS. [QDD Research, “Estimates and valuation,” FY2027–FY2029 rows](https://www.qddresearch.com/us/veev/), retrieved November 24, 2026.

StockAnalysis independently reports S&P Global consensus of approximately `$3.69bn/$4.14bn` revenue and `$9.23/$10.26` EPS for FY2027/FY2028, and explicitly says its EPS forecasts are non-GAAP adjusted. The `$0.02` FY2028 EPS difference does not change any conclusion. [StockAnalysis, Veeva forecast, “Financial Forecast” and notes](https://stockanalysis.com/stocks/veev/forecast/), retrieved November 24, 2026.

The rebase uses QDD’s internally consistent FY2027–FY2029 series. It does not use analyst targets or Veeva’s stock price.

### Date rebase

Period 1 runs from November 25, 2026 through November 24, 2027. Consensus Q3 FY2027 revenue is `$935.2m`. With reported H1 revenue of `$1,810.911m`, the annual consensus implies Q4 revenue of:

`$3,689.000m − $1,810.911m − $935.200m = $942.889m`

Period-1 consensus revenue is therefore:

`($942.889m × 68/92) + ($4,140m × 297/365) = $4,065.630m`

For adjusted EPS, Q1 and Q2 actuals were `$2.24` and `$2.35`, while Q3 consensus was `$2.34`. The FY2027 annual estimate therefore implies Q4 adjusted EPS of `$2.30`. Rebased period-1 adjusted EPS is:

`($2.30 × 68/92) + ($10.24 × 297/365) = $10.0323`

Period 2 uses 68/365 of FY2028 and 297/365 of FY2029:

- Revenue: `$4,553.359m`
- Adjusted EPS: `$11.2490`

Consensus net income is reconstructed using the run’s constant `170.746m` diluted shares. This removes the consensus providers’ undisclosed share-count convention but does not convert their adjusted earnings into GAAP earnings.

### Revenue discrepancy

Against O2, the most likely outcome:

- Period-1 consensus revenue is `$10.650m` lower.
- Period-2 consensus revenue is `$14.070m` lower.

Against the probability-weighted model, consensus is `$25.595m` higher in period 1 and `$72.340m` higher in period 2 because the probability-weighted series includes the O3 and O5 downside paths.

These differences do not establish that an outcome assumption is wrong. Period 1 remains anchored to Veeva’s latest annual guidance and November statement that Q3 would meet or exceed prior guidance. Period 2 is a future judgment for both analysts and this model. Sources: Veeva, [Q2 FY2027 prepared remarks, pp. 5–6](https://s206.q4cdn.com/200001835/files/doc_financials/2027/q2/Veeva-Q2-27-Earnings-Prepared-Remarks.pdf) and [November 5 Form 8-K, Item 2.02 and Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000039/veev-20261105.htm).

No revenue assumption is changed.

### Net-income discrepancy

Rebased consensus adjusted net income exceeds O2 net income by:

- Period 1: `$755.656m`
- Period 2: `$795.305m`

Most of this is accounting basis rather than operating scale.

The DCF:

- Includes SBC in operating expenses.
- Excludes interest and accretion on excess investments because the investments are added separately to equity value.
- Uses a 23% tax rate.
- Uses the run’s constant diluted-share count.

Consensus adjusted EPS excludes SBC and other adjustments while including investment income. Veeva itself says it cannot provide GAAP earnings guidance because future SBC and related adjustments cannot be reasonably predicted. Sources: Veeva, [Q2 FY2027 earnings release, guidance and GAAP/non-GAAP discussion](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000032/veev-20260731xex991.htm); [Q2 Form 10-Q, pp. 5–7 and 15](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).

Two basis components can be quantified:

1. **SBC.** O2’s period-1 and period-2 SBC ratios are 13.5% and 12.25%. After the model’s 23% tax rate, excluding SBC adds `$423.729m` and `$430.823m`.

2. **Investment income.** H1 FY2027 pretax income exceeded operating income by `$148.930m`, principally interest income and investment accretion. Annualizing that run rate and applying 23% tax produces `$229.352m` in each period. This is a comparison diagnostic, not a new DCF assumption.

These explain `$653.082m` of the period-1 gap and `$660.175m` of the period-2 gap. Revenue scale explains negative `$2.501m` and `$3.467m`, respectively, because rebased consensus revenue is below O2.

The remaining `$105.076m` and `$138.597m` are arithmetic residuals. They include any genuine margin difference, different tax assumptions, acquired-intangible amortization and other non-GAAP adjustments that consensus providers do not disclose separately. They are therefore upper bounds on a pure operating-margin disagreement.

Primary evidence does not show that O2’s GAAP margin is wrong, so no correction is applied.

## Outside fair values

### Morningstar

Morningstar’s August 27 analyst note retained a **$287** fair value, rated Veeva a **wide-moat** company, and assigned high uncertainty. It bases the moat principally on switching costs and views AI as potentially complementary to Veeva’s existing products. [Morningstar, “Veeva Earnings: Customer Wins and AI Progress Fuel Momentum,” Key Metrics and “What We Thought”](https://www.morningstar.com/stocks/veeva-earnings-customer-wins-ai-progress-fuel-momentum), retrieved November 24, 2026.

The moat judgment does not identify a missing outcome:

- Durable switching costs drive O1 and O2.
- Commercial switching-cost failure drives O3.
- Company-wide moat failure drives O5.
- AI becoming complementary conditions O1 or O2.

Morningstar’s accessible note does not disclose its discount rate, explicit forecast, terminal growth, reinvestment requirement, moat period, or share count. Its `$287` value therefore cannot be bridged numerically without inventing inputs. The value itself is not evidence that this run’s assumptions are wrong.

### Henry Fund

The Henry Fund’s April 20, 2026 report is unusually transparent. Its GAAP enterprise DCF:

- Forecasts FY2027–FY2036.
- Uses a `9.77%` WACC.
- Uses `2.5%` perpetual growth.
- Does not add back SBC.
- Uses `163.7m` diluted shares.
- Reports `$186` per share from its GAAP DCF.
- Blends the DCF with forward P/E and EV/FCF to produce a `$196` GAAP target.

It forecast FY2027 revenue of `$3,599m`, before Veeva raised guidance to `$3,677m–$3,692m`. Sources: University of Iowa Henry Fund, [Veeva report, valuation pp. 7–8 and forecast appendices pp. 11–13](https://henryfund.tippie.uiowa.edu/sites/henryfund.tippie.uiowa.edu/files/2026-04/VEEV-S26.pdf), retrieved November 24, 2026; Veeva Q2 prepared remarks pp. 5–6.

Changing this model one convention at a time toward Henry’s method produces:

1. `r: 9.33% → 9.77%`: `$157.17 → $149.67`.
2. All outcome terminal growth rates to `2.5%`: `$149.67 → $148.72`.
3. Shares `170.746m → 163.7m`: `$148.72 → $155.12`.
4. Equity-bridge assets to Henry’s `$6,937m`: `$155.12 → $155.00`.

Thus those disclosed conventions produce a `$155.00` diagnostic using this run’s cash flows. The remaining difference from Henry’s `$186` GAAP DCF comes from its single-path revenue, margins, reinvestment and working-capital forecasts, its April valuation date, and its enterprise-DCF construction—not from the disclosed rate, terminal growth or share count.

Henry also adds `$440m` of goodwill to its operating-value bridge. The current model treats goodwill as an operating asset already represented by operating cash flows and does not add it separately. Primary accounting evidence does not support changing that treatment.

### Lower-quality owner-earnings DCF

Charged Alpha’s Q2 review states a weighted fair value near `$251`, using an owner-earnings DCF with a 9% discount rate and 3% terminal growth. Changing only those conventions gives:

1. `r: 9.33% → 9.00%`: `$157.17 → $163.47`.
2. All terminal growth rates to `3.0%`: `$163.47 → $166.34`.

The remaining difference cannot be recomputed because the source does not publish complete scenario cash flows, reinvestment, share count, excess-cash treatment, or terminal return on new capital. The source is a video commentary rather than an audited or professional research report. [Charged Alpha, “Veeva Q2 FY2027 Earnings,” valuation summary and approximately 19-minute valuation section](https://www.youtube.com/watch?v=5YAAFPIVWx0), retrieved November 24, 2026.

## Outcome check

Outside research raises no new probability-bearing alternative:

- Morningstar’s wide-moat, AI-complementary thesis is already O1/O2.
- Henry’s Commercial-pressure bear case is O3.
- Henry’s full AI displacement and regulatory-moat erosion case is O5.
- Henry’s principal monitoring items—CRM migrations, R&D subscription growth, AI regulation, and deferred revenue—are already the weigh-stage resolution events.
- Aspen’s horizontal success remains O4; none of the reviewed outside work provides independent adoption or revenue evidence that warrants changing its 5% probability.

The outside sources disagree on probabilities and cash-flow magnitude, but no new primary evidence settles those future uncertainties differently. Probabilities therefore remain unchanged.

## Required tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Current QDD/S&P consensus revenue rebases `$10.650m/$14.070m` below O2 in periods 1/2; quality: current data aggregator of sell-side estimates | Rejected | $0.00 |
| C2 | Outside discrepancy | Consensus adjusted net income exceeds O2 by `$755.656m/$795.305m`, but SBC and investment-income basis explain `$653.082m/$660.175m`; quality: aggregator, with basis settled in Veeva’s Q2 filing | Rejected | $0.00 |
| C3 | Outside discrepancy | Morningstar’s `$287` fair value and wide-moat rating imply stronger cash flows but publish no Veeva-specific valuation inputs; quality: professional analyst research | Rejected | $0.00 |
| C4 | Outside discrepancy | Henry Fund’s `$186` GAAP DCF uses 9.77%, 2.5% growth and 163.7m shares; bridging those conventions gives `$155.00`, leaving a cash-flow-driver difference; quality: transparent graduate research dated April 20, 2026 | Rejected | $0.00 |
| C5 | Outside discrepancy | Henry uses 163.7m shares and adds goodwill to its equity bridge; the latest filing and refute policy support 170.746m shares and treating goodwill as operating; quality: transparent but stale graduate research | Rejected | $0.00 |
| C6 | Outside discrepancy | Morningstar and Henry Fund AI/CRM cases map to O1/O2, O3 and O5 and reveal no missing outcome; quality: professional and graduate research | Rejected | $0.00 |

### Consensus

USD millions except EPS. Consensus net income and EPS are adjusted/non-GAAP; model figures are GAAP operating net income excluding investment income.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Probability-weighted model | 4,040.035 | 929.776 | $5.4454 |
| 1 | Most likely outcome O2 | 4,076.280 | 957.314 | $5.6067 |
| 1 | Rebased consensus, adjusted | 4,065.630 | 1,712.971 | $10.0323 |
| 2 | Probability-weighted model | 4,481.019 | 1,071.755 | $6.2769 |
| 2 | Most likely outcome O2 | 4,567.429 | 1,125.415 | $6.5912 |
| 2 | Rebased consensus, adjusted | 4,553.359 | 1,920.719 | $11.2490 |

### Gaps

Net-income gap is consensus less O2. Basis, scale, and margin sum exactly to the gap.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | $755.656m | $653.082m: SBC after tax `$423.729m` + annualized investment income after tax `$229.352m` | $(2.501)m | $105.076m residual; includes unquantified non-GAAP and tax-basis items |
| 2 | $795.305m | $660.175m: SBC after tax `$430.823m` + annualized investment income after tax `$229.352m` | $(3.467)m | $138.597m residual; includes unquantified non-GAAP and tax-basis items |

### Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Henry Fund GAAP DCF, published $186 | `r` 9.33% → 9.77% | −$7.49 → $149.67 | — |
| Henry Fund GAAP DCF | Outcome-specific `g` → 2.5% for every outcome | −$0.95 → $148.72 | — |
| Henry Fund GAAP DCF | Shares 170.746m → 163.7m | +$6.40 → $155.12 | — |
| Henry Fund GAAP DCF | Equity-bridge assets $6,956.722m → $6,937m | −$0.12 → $155.00 | Revenue, margins, reinvestment, working capital, April valuation date and single-path probability convention |
| Morningstar analyst fair value, published $287 | No disclosed Veeva-specific convention can be changed | — | Discount rate, explicit horizon, revenue and margin forecast, moat life, terminal reinvestment, growth and share count |
| Charged Alpha owner-earnings DCF, published about $251 | `r` 9.33% → 9.00% | +$6.31 → $163.47 | — |
| Charged Alpha owner-earnings DCF | Outcome-specific `g` → 3.0% for every outcome | +$2.87 → $166.34 | Scenario cash flows, reinvestment, shares, excess cash and terminal return on new capital |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None—no outcome changed | — | — | — | — |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Standard | 0.25 | $201.02 |
| O2 | Durable Specialist | 0.50 | $157.22 |
| O3 | Commercial Fracture | 0.15 | $113.52 |
| O4 | Horizontal Breakout | 0.05 | $167.86 |
| O5 | Suite Commoditized | 0.05 | $57.57 |
| **Probability-weighted finding** |  | **1.00** | **$157.17** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| None—no discrepancy adopted | — | — | — |