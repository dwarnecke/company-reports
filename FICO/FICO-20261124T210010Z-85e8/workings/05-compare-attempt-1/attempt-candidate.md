# FICO — Compare

**Valuation date:** November 24, 2026.  
**Probability-weighted fair value after comparison:** **$499.37 per share**, unchanged from Refute.  
**Units:** USD millions except per-share amounts and ratios. `[S]` sourced, `[D]` derived, `[J]` judgment.

The calculations are reproducible in [05-compare-diagnostics.ps1](/C:/Users/Dylan/projects/company-reports/FICO/FICO-20261124T210010Z-85e8/workings/05-compare-diagnostics.ps1). It uses decimal arithmetic and repeated division; the known check `100 / 1.10 / 1.10 = 82.644628099174` passes.

## Conclusion

The outside check found one important presentation issue: the LSEG consensus “net income” and EPS series is non-GAAP and excludes SBC, while the valuation expenses SBC. Correcting the comparison basis explains about $141.5 million of the period-1 gap and $142.8 million of the period-2 gap but does not change the DCF.

No outside view supplied primary evidence that disproves the four outcomes, their probabilities, the corrected financing paths or their outcome-dependent moats. The outcome table therefore remains:

- O1 Standard Endures: 0.35 at $910.92.
- O2 Open Duopoly: 0.45 at $394.91.
- O3 Score Displacement: 0.15 at $18.91.
- O4 Leveraged Restructuring: 0.05 at $0.00.

## Source-quality ranking

| Rank | Source class | Sources used | Evidentiary use |
|---:|---|---|---|
| 1 | Primary company, SEC and GSE records | FICO 10-K and earnings release; Fannie Mae, Freddie Mac and Rocket records | Settles reported figures, share count, accounting definitions, guidance status and actual competitive adoption |
| 2 | Professional independent research | Morningstar | Tests growth, moat, margin and fair-value judgments; not treated as fact |
| 3 | Sell-side research and institutional consensus | Current analyst actions; LSEG and S&P Global compilations | Measures the outside expectation distribution; targets and estimates do not enter the DCF |
| 4 | Transparent automated valuation | Fundamentalytics | Useful convention bridge because it states its rate, horizon, cash-flow basis and growth assumptions |
| 5 | Blogs, forums and AI summaries | Search leads only | Not relied upon because methods, dates or original evidence could not be established |

## Date and basis alignment

| Outside view | Date and horizon | Cash-flow/accounting basis | Share count and discount rate | Treatment |
|---|---|---|---|---|
| LSEG consensus hosted on FICO’s investor site | Retrieved November 24, 2026; fiscal years ending September 2027–2029 | Adjusted net income/EPS, notwithstanding the generic labels | Forecast share count falls through repurchases; discount rate not applicable | Rebased to rolling periods ending November 24 and constant 21.559 shares |
| S&P Global consensus and targets | Updated November 24, 2026; fiscal estimates and 12-month targets | Adjusted EPS; target methods not disclosed | Not disclosed | Used to check dispersion, not valuation |
| Morningstar | Current FICO note reproduced November 22, 2026; long-term proprietary DCF | Free-cash-flow DCF; $720 fair value, narrow moat and high uncertainty | FICO-specific discount rate and denominator not publicly disclosed | Compared qualitatively; exact bridge not possible |
| Fundamentalytics | Model dated November 11, 2026 | FCFF after SBC with after-tax interest added back; approximately $1,400 per share | 8.5% firm rate; share denominator not disclosed | Disclosed conventions bridged diagnostically |
| Named sell-side targets | November 5–24, 2026; generally 12 months | Undisclosed | Undisclosed | Not treated as intrinsic values |

FICO itself warns that estimates displayed on its investor site belong to the analysts and are not management forecasts. [S3]

## Primary-fact settlement

### Consensus accounting basis

The LSEG table’s FY2026 “actual” net income of $988.300 million and EPS of $42.99 exactly match FICO’s non-GAAP reconciliation, not GAAP net income of $834.967 million and diluted EPS of $36.32. The principal FY2026 adjustment was the exclusion of $185.457 million of SBC, together with restructuring, settlement, investment-sale and tax adjustments. [S2, S3]

Accordingly:

- The consensus rows below are labeled **adjusted consensus**. `[S/D]`
- The model rows remain GAAP-style normalized net income with SBC expensed. `[D]`
- Consensus EPS is recalculated from consensus adjusted net income using the model’s constant 21.559 shares rather than the declining share counts embedded in consensus. `[D]`

### Share count

The 10-K reports 21.380929 million basic shares outstanding on October 23, 2026. The latest quarter’s diluted weighted-average count was 21.559 million. The outside figure of approximately 21.38 million is therefore basic, not diluted, and does not replace the model denominator. [S1, S2]

A precise point-in-time diluted treasury-stock calculation is not disclosed. Retaining 21.559 million remains a proxy and a limitation, but the outside data do not establish a better policy-compliant diluted figure.

### Guidance and forecast uncertainty

FICO expressly withheld FY2027 guidance because bespoke mortgage arrangements were still being finalized and mortgage-market outcomes remained uncertain. [S2] The LSEG FY2027 ranges were correspondingly broad:

- Revenue: $2,262 million to $2,861 million.
- Adjusted net income: $808.76 million to $1,120 million.
- Adjusted EPS: $36.73 to $51.17. [S3]

Those estimates are views about unresolved pricing and adoption, not evidence that resolves the O1/O2/O3 causes.

### Competitive evidence

Outside analysts focused on mortgage price, share and VantageScore adoption. The primary evidence remains mixed:

- Fannie Mae reported substantial optional VantageScore use in applications while FICO 10T was not yet available for delivery. [S8]
- Freddie Mac reported that 94% of third-quarter acquired loans still used Classic FICO and 6% used VantageScore. [S9]
- Rocket designated VantageScore as its preferred model for eligible loans. [S10]

This supports retaining separate standard, duopoly and displacement structures. It does not settle their probabilities more precisely.

## Consensus rebasing

The LSEG fiscal inputs were: `[S]`

| Fiscal year | Revenue | Adjusted net income | Adjusted EPS as published |
|---|---:|---:|---:|
| FY2027 | 2,596.22 | 955.03 | $44.74 |
| FY2028 | 2,770.88 | 1,020.57 | $50.15 |
| FY2029 | 2,935.53 | 1,073.26 | $55.87 |

The rolling-period formulas are: `[D]`

- Period 1 = `(310 / 365 × FY2027) + (55 / 365 × FY2028)`.
- Period 2 = `(310 / 365 × FY2028) + (55 / 365 × FY2029)`.
- Rebased EPS = rolling adjusted net income / 21.559 shares.

LSEG’s published net income and EPS imply approximately 21.346 million shares for FY2027, 20.350 million for FY2028 and 19.208 million for FY2029. Replacing these declining denominators with 21.559 million prevents forecast repurchases from entering this valuation. `[D]`

The probability-weighted operating figures are unconditional: O4 has no going-concern schedule and contributes zero. Conditional on the 95% aggregate going-concern probability, the period-1 and period-2 model revenues would be $2,566.6 million and $2,637.9 million, respectively. `[D]`

## Net-income gap decomposition

The comparison is between adjusted consensus and O2’s GAAP-style normalized net income.

### Basis

The computed basis adjustments are: `[D/J]`

- After-tax SBC excluded from consensus but expensed by O2:
  `O2 revenue × 7.3162% FY2026 SBC/revenue × (1 − 24% tax)`.
- Income on excess assets included in outside adjusted income but excluded from the DCF:
  `$153.926 million × 2.5% FY2026 cash yield × (1 − 24%) = $2.925 million`.

This gives basis differences of $141.526 million in period 1 and $142.772 million in period 2. Future non-GAAP adjustments are not published, so unidentified differences remain in the margin residual.

### Scale

Scale is:

`(consensus revenue − O2 revenue) × O2 net margin`.

It accounts for $32.880 million in period 1 and $66.239 million in period 2. `[D]`

### Margin

Margin is the residual required to make the bridge add exactly. It captures different operating-margin, tax, interest and any unidentified accounting assumptions:

- Period 1: $159.392 million.
- Period 2: $225.760 million. `[D]`

Consensus therefore assumes materially stronger profitability than O2 even after removing its different accounting basis. Because FICO supplied no FY2027 guidance and the underlying customer contracts were unresolved, this is an outside forecast disagreement, not a confirmed error.

## Method-bearing outside fair values

### Morningstar: $720

Morningstar uses a proprietary DCF methodology. The current FICO analysis, as reproduced publicly, assigns a $720 fair value, a narrow moat and high uncertainty. It forecasts approximately 5% annual revenue growth over five years, little further Scores margin expansion and Software segment margin reaching roughly 36% by FY2031. It says the $720 value is equivalent to about 19 times its FY2027 GAAP EPS estimate. [S5, S6]

The useful disagreement is the moat treatment. Morningstar applies a narrow moat to its central company forecast; this valuation applies:

- A structural/outcome-dependent Scores moat in O1.
- A weaker oligopoly moat in O2.
- No company-wide terminal moat in O3.
- No going-concern moat in O4.

Morningstar’s moat assessment is an analyst judgment. The primary adoption evidence does not show that a terminal Scores moat survives in every future. Its FICO-specific discount rate, detailed cash flows, reinvestment, scenario weights and share count were not publicly available, so the $720 cannot be reproduced convention by convention.

Morningstar’s concern about nonmortgage Scores revenue is a driver inside the existing operating outcomes, not a separate cause requiring another outcome.

### Fundamentalytics: approximately $1,400

Fundamentalytics states a more reproducible method:

- $949 million starting FCFF after SBC, with after-tax interest added back.
- Growth of 7.7% and 15.4% in the next two years, returning toward 20% by year five.
- Five-year explicit horizon.
- 2.5% long-term growth.
- 8.5% firm discount rate.
- Cash added and debt and other claims subtracted. [S7]

Changing one convention at a time produces:

1. Reducing the discount rate from 9.32% to 8.5%, while temporarily retaining owner cash flow, raises weighted value from $499.37 to $585.38.
2. Reducing perpetual growth from 3.5% to 2.5% lowers it to $534.75.
3. Converting to FCFF and subtracting opening debt lowers it to $430.38.
4. Moving the terminal point from period 10 to period 5, while retaining the model’s outcome-specific terminal returns, lowers it to $372.57.

The remaining difference from approximately $372.57 to Fundamentalytics’ approximately $1,400 is principally its single-path $949 million starting FCFF and high five-year cash-flow growth. It cannot be completed exactly because years 3–4, the post-year-5 transition, other claims and the share denominator are not fully disclosed.

Its model also assigns weight to “management guidance,” although FICO supplied no FY2027 guidance. Its historical “strong moat” score is based on profitability, cash conversion and past pricing power; those results do not by themselves establish a barrier that survives VantageScore entry. No DCF assumption is changed.

### Sell-side targets

S&P Global reported a $814.95 mean 12-month target from 21 analysts, while recent named targets included $650, $720, $770, $800, $820, $901 and $925. [S4, S11]

These are 12-month price objectives rather than disclosed intrinsic-value methods. Their cash-flow basis, terminal horizon, discount rate, outcome weights and share counts are unavailable, so they cannot be bridged or used to alter the DCF.

## Outcome and probability check

No outside source supplied primary evidence for a missing cause:

- Bespoke or preferred mortgage pricing determines price and market share within O1/O2/O3.
- Weak nonmortgage Scores growth changes the scale of those outcomes but is not a separate business structure.
- AI disruption of Software remains a condition affecting Software growth and margin; no primary evidence showed displacement sufficient to create a distinct outcome.
- Forecast repurchases are prohibited by the constant-share convention and are excluded from the valuation.
- A financing failure remains separately represented by O4.

The probabilities and resolved-by events therefore remain unchanged.

## Limitations

- LSEG estimates are dynamic. The figures here are the page values retrieved on the valuation date.
- LSEG does not explicitly label every forecast series as non-GAAP; the classification is derived from the exact match between its FY2026 actuals and FICO’s non-GAAP reconciliation.
- The gap basis assumes future SBC remains at FY2026’s 7.3162% of revenue and applies the model’s 24% tax rate. Unpublished analyst adjustments remain in the margin residual.
- Period-weighted operating results assign zero revenue and net income to O4 because that outcome has a recovery valuation rather than an operating schedule.
- The publicly available Morningstar extract omits FICO-specific discount-rate, reinvestment and share-count inputs.
- Fundamentalytics rounds its displayed value and does not disclose enough intermediate years and claims to reproduce the final approximately $1,400 value.
- Sell-side target methods were unavailable; secondary summaries were used only to establish their dates and dispersion.

## Source register

**S1 — Fair Isaac Corporation, Form 10-K for the year ended September 30, 2026**, filed November 6, 2026. Locations: cover page, common shares outstanding on October 23, 2026; pages 57–60, financial statements; debt and share-repurchase notes. Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

**S2 — Fair Isaac Corporation, “FICO Announces Earnings of $8.12 per Share for Fourth Quarter Fiscal 2026,” Exhibit 99.1 to Form 8-K**, November 4, 2026. Locations: outlook, release lines 111–113; statements of income and diluted shares, lines 191–215; non-GAAP reconciliation, lines 258–296. Retrieved November 24, 2026. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm).

**S3 — Fair Isaac Corporation, “Stock Information — Estimates,” data supplied by LSEG.** Locations: analyst disclaimer, lines 69–95; adjusted EPS estimates, lines 138–167; net-income estimates, lines 397–425; sales estimates, lines 483–510; LSEG attribution, line 626. Retrieved November 24, 2026. [FICO investor relations](https://fico.gcs-web.com/stock-information).

**S4 — StockAnalysis, “Fair Isaac Stock Forecast & Analyst Price Targets,” using S&P Global Market Intelligence and TipRanks.** Locations: consensus target, lines 113–117; recent analyst actions, lines 148–158; financial forecasts and data-source statement, lines 159–250. Updated and retrieved November 24, 2026. [StockAnalysis](https://stockanalysis.com/stocks/fico/forecast/).

**S5 — Morningstar, “Fair Value Estimate” and “Morningstar Equity Research Methodology.”** Locations: proprietary DCF definition; methodology page 3, projection of cash flows and scenario analysis. Retrieved November 24, 2026. [Fair Value Estimate](https://www.morningstar.com/investing-terms/fair-value-estimate), [methodology PDF](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf).

**S6 — Morningstar/StockVane, current Fair Isaac analyst note and valuation extract.** Locations: Morningstar section, $720 fair value, narrow moat, high uncertainty; “Fair value” section, five-year revenue growth, segment margins and FY2027 GAAP EPS multiple. Retrieved November 24, 2026. The full Morningstar report was subscriber-only; StockVane is a secondary reproduction. [Morningstar report index](https://www.morningstar.com/company-reports/1499270-fair-isaac-pricing-to-value-getting-more-complicated-lowering-our-fair-value-estimate?listing=0P00007ODZ), [public reproduction](https://www.stockvane.com/quote/fico/valuation/).

**S7 — Fundamentalytics, “FICO Stock (Fair Isaac): Fair Value, Revenue & Market Cap.”** Locations: valuation, lines 282–342; growth inputs, lines 312–315 and 455–457; moat score, lines 357–384; model dated November 11, 2026. Retrieved November 24, 2026. [Fundamentalytics](https://fundamentalytics.com/stocks/fico/).

**S8 — Fannie Mae, “Credit Score Models and Reports Initiative.”** Locations: September application adoption, optional score-model selection and FICO 10T delivery status. Retrieved November 24, 2026. [Fannie Mae](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models).

**S9 — Freddie Mac, Form 10-Q for the quarter ended September 30, 2026.** Locations: page 20, 94% Classic FICO and 6% VantageScore use; page 36, availability and aligned pricing. Retrieved November 24, 2026. [Freddie Mac filing](https://www.freddiemac.com/investors/financials/pdf/10q_3q26.pdf).

**S10 — Rocket Companies, “Rocket Companies Announces Third Quarter 2026 Results,”** October 29, 2026. Location: company highlights, VantageScore as preferred model for eligible loans. Retrieved November 24, 2026. [Rocket release](https://ir.rocketcompanies.com/news-and-events/press-releases/press-release-details/2026/Rocket-Companies-Announces-Third-Quarter-2026-Results/default.aspx).

**S11 — Benzinga, “Fair Isaac Stock Price, Quote, News & History.”** Location: recent analyst actions dated October 26 through November 24, 2026. Data aggregator; used only for target dates and dispersion. Retrieved November 24, 2026. [Benzinga](https://www.benzinga.com/quote/fico).

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | FICO-hosted LSEG’s FY2026 “actual” net income and EPS equal FICO’s non-GAAP $988.300m/$42.99 rather than primary-source GAAP $834.967m/$36.32; quality: issuer-hosted data vendor checked against SEC reconciliation [S2, S3] | Confirmed—applied to consensus diagnostic | **$0.00** |
| C2 | Outside discrepancy | Outside basic share figures near 21.38m are not comparable with the model’s diluted 21.559m; the 10-K reports 21.380929m basic shares and the earnings release reports 21.559m quarterly diluted shares [S1, S2] | Rejected | — |
| C3 | Outside discrepancy | Rebased LSEG adjusted consensus income materially exceeds O2, but estimates are broad and FICO withheld FY2027 guidance while contracts remained unresolved; quality: institutional consensus checked against primary management disclosure [S2, S3] | Rejected | — |
| C4 | Outside discrepancy | Morningstar’s $720 DCF, 5% five-year growth and company-wide narrow moat differ from the outcome-weighted model, but its company inputs are incomplete and primary adoption evidence does not establish a moat in every outcome; quality: professional research, partly available through a secondary reproduction [S5, S6, S8–S10] | Rejected | — |
| C5 | Outside discrepancy | Fundamentalytics’ approximately $1,400 automated DCF uses 8.5%, five years and high single-path FCFF growth, including a guidance input despite no FY2027 guidance; quality: transparent automated model [S2, S7] | Rejected | — |
| C6 | Outside discrepancy | S&P Global’s $814.95 average target and recent $650–$925 named targets disclose neither an intrinsic-value method nor aligned cash-flow, rate, horizon and share-count assumptions; quality: sell-side/data aggregation [S4, S11] | Rejected | — |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | LSEG adjusted consensus, rebased | **2,622.539** | **964.906** | **$44.76** |
| 1 | Probability-weighted model, O4 operating figures zero | **2,438.230** | **661.296** | **$30.67** |
| 1 | O2 Open Duopoly, most likely | **2,492.675** | **631.109** | **$29.27** |
| 2 | LSEG adjusted consensus, rebased | **2,795.690** | **1,028.510** | **$47.71** |
| 2 | Probability-weighted model, O4 operating figures zero | **2,506.004** | **673.007** | **$31.22** |
| 2 | O2 Open Duopoly, most likely | **2,515.098** | **593.738** | **$27.54** |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | **333.797** | **141.526** = 138.601 after-tax SBC + 2.925 excess-asset income | **32.880** | **159.392** |
| 2 | **434.772** | **142.772** = 139.848 after-tax SBC + 2.925 excess-asset income | **66.239** | **225.760** |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Fundamentalytics approximately $1,400 DCF | Owner-CF discount rate 9.32% → 8.5%; diagnostic value $585.38 | **+$86.02** | — |
| Fundamentalytics approximately $1,400 DCF | Perpetual growth 3.5% → 2.5%; diagnostic value $534.75 | **$(50.63)** | — |
| Fundamentalytics approximately $1,400 DCF | Owner cash flow → FCFF, subtract opening debt; ten-year horizon retained; diagnostic value $430.38 | **$(104.37)** | — |
| Fundamentalytics approximately $1,400 DCF | Explicit horizon 10 years → 5 years while retaining outcome terminal returns; diagnostic value $372.57 | **$(57.80)** | — |
| Fundamentalytics approximately $1,400 DCF | Replace outcome paths with $949m starting FCFF and disclosed high-growth path | — | Exact years 3–4, post-year-5 fade, other claims and share denominator |
| Morningstar $720 DCF | Proprietary DCF, 5% five-year revenue CAGR, narrow moat and high uncertainty | — | FICO-specific discount rate, detailed cash flows, reinvestment, scenario weights, horizon and share count |
| Sell-side 12-month targets | None | — | Targets are not disclosed intrinsic-value methods |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| — | No outcome changed | — | — | Refute-stage sensitivities remain operative |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Standard Endures | 0.35 | **$910.92** |
| O2 | Open Duopoly | 0.45 | **$394.91** |
| O3 | Score Displacement | 0.15 | **$18.91** |
| O4 | Leveraged Restructuring | 0.05 | **$0.00** |
|  | **Probability-weighted fair value** | **1.00** | **$499.37** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C1 | Diagnostic only—all outcomes | 1.00 → 1.00 | **$499.37 → $499.37** |