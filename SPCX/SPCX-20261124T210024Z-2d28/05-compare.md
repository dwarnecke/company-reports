# SPCX — Compare stage

**Valuation date:** November 24, 2026  
**Units:** USD millions except per-share amounts, percentages, and shares  
**Corrected probability-weighted fair value:** **$28.72 per share**, up from the refute-stage $20.02.

One outside discrepancy produced a correction. SpaceX’s official Q3 webcast transcript supplied quantitative Q1 2027 revenue guidance that the earlier stages missed. Analyst consensus itself remains excluded from the DCF.

## Conclusion

SpaceX guided Q1 2027 company revenue to **$33–$37 billion**. The midpoint annualizes to $140 billion, materially above the refute model’s $80.5–$83 billion period-one revenue for O1–O4. Management also targeted a $100 billion annual revenue run rate by December 2026 and expected substantially more compute capacity during 2027.

I use the annualized midpoint as a conservative, flat quarterly anchor for the 12 months ending November 24, 2027. This is a judgment, not annual company guidance. It avoids importing the much steeper sell-side quarterly ramp into the DCF.

The correction raises period-one revenue to $140 billion in O1–O4, preserves the existing Space and Connectivity estimates, and assigns the residual to SI, where management described the capacity ramp. Existing segment growth rates, operating ratios, fade, terminal assumptions and probabilities remain unchanged.

O5 remains at $51.5 billion because its distinct cause is contract loss, demand erosion and moat failure. O6 remains a restructuring recovery outcome.

## Outside-source ranking and alignment

| Rank | Source | Quality and alignment |
|---:|---|---|
| 1 | SpaceX filings, earnings release and official webcast transcript | Primary evidence controlling reported figures and guidance. The Q3 transcript is management’s edited transcript but is hosted on SpaceX IR. |
| 2 | Morningstar, June 2026 full valuation report | Institutional research with disclosed scenarios, WACC and valuation components. It predates Q3, subsequent contracts and the November valuation date. |
| 3 | KGI, July 13, 2026 full report | Sell-side research with operating forecasts and disclosed SOTP multiples. Its revenue forecasts predate and conflict with later primary guidance. The UBS valuation quoted by KGI is secondary rather than the original UBS report. |
| 4 | Aswath Damodaran, June 2, 2026 valuation | Transparent independent expert valuation with published operating and terminal assumptions. It predates Q3 and uses FCFF, a different discount-rate path and a different share count. |
| 5 | MarketScreener consensus | Data aggregator sourcing FactSet, Morningstar and S&P Capital IQ. Useful for consensus diagnostics, but contributor identities, basis adjustments and dispersion are not disclosed. |
| 6 | Other aggregators, blogs and AI summaries | Used only as leads. None supplied primary evidence requiring another change. |

Sources were retrieved November 24, 2026:

- Space Exploration Technologies Corp., [SpaceX Third Quarter 2026 Webcast Transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf), pp. 2–3 and 7–8. The cited locations cover the 2027 capacity discussion, December 2026 run-rate objective, Q4 capital spending and Q1 2027 revenue guidance.
- Space Exploration Technologies Corp., [SpaceX Reports Third Quarter 2026 Results](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Reports-Third-Quarter-2026-Results.pdf), consolidated and segment results, pp. 1 and 7–9.
- Space Exploration Technologies Corp., [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), financial statements and Note 18, pp. 5–9 and 31–33.
- MarketScreener/Surperformance, [SpaceX financial calendar and estimates](https://au.marketscreener.com/quote/stock/SPACEX-SPACE-EXPLORATION--209670354/calendar/?iSubCodezb=209671326), annual and quarterly forecast tables and data-provider attribution.
- Morningstar, [One Small Step for SpaceX, One Giant Leap of Faith for Investors](https://d1e00ek4ebabms.cloudfront.net/production/uploaded-files/OneSmallStepForSpaceX_060826-1ff7873c-8c12-4540-b45a-60f3a9051851.pdf), scenario, component-valuation, explicit-horizon and WACC sections.
- Aswath Damodaran, [SpaceX: Post-prospectus valuation](https://pages.stern.nyu.edu/~adamodar/pdfiles/blog/SpaceXpostprospectus.pdf), valuation input and output tables.
- KGI, [Space X: 歷經坎坷，星辰大海](https://www.kgi.com.hk/zh-cn/-/media/files/kgishk/research-reports/hk-quarterly/2026-07-13-spacex.pdf), pp. 7–9.

## Applied correction

Management’s sourced Q1 range is $33–$37 billion. The compare-stage period-one anchor is derived as:

`(($33B + $37B) / 2) × 4 = $140B`

The transcript also says management would be surprised if compute capacity were below 13 GW by the end of 2027. The CEO’s separate $500 billion–$1 trillion end-2027 annual-revenue aspiration is not used: other executives described it as unusually aggressive, and primary evidence does not establish that operating path.

| ID | Refute P1 Space / Connectivity / SI | Corrected P1 Space / Connectivity / SI | Corrected total |
|---|---:|---:|---:|
| O1 | 8,000 / 25,000 / 50,000 | 8,000 / 25,000 / 107,000 | 140,000 |
| O2 | 7,500 / 24,000 / 50,000 | 7,500 / 24,000 / 108,500 | 140,000 |
| O3 | 7,500 / 23,000 / 50,000 | 7,500 / 23,000 / 109,500 | 140,000 |
| O4 | 7,500 / 24,000 / 50,000 | 7,500 / 24,000 / 108,500 | 140,000 |

This is an assumption correction, not adoption of analyst revenue. The subsequent model still uses the weigh-stage outcome-specific growth paths.

Corrected operating results include:

| ID | P1 revenue | P1 net income | P2 revenue | P2 net income | Value |
|---|---:|---:|---:|---:|---:|
| O1 | 140,000.0 | 14,786.9 | 186,450.0 | 18,260.9 | $48.32 |
| O2 | 140,000.0 | 16,200.6 | 165,230.0 | 13,720.9 | $15.06 |
| O3 | 140,000.0 | 17,423.1 | 183,215.0 | 20,842.4 | $74.90 |
| O4 | 140,000.0 | 16,200.6 | 165,230.0 | 13,720.9 | $14.50 |
| O5 | 51,500.0 | 1,663.2 | 47,500.0 | (2,382.0) | $4.30 |

All figures in this table are derived from the corrected model. The reproducible decimal calculation is in [05-compare-audit.ps1](/C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261124T210024Z-2d28/workings/05-compare-audit.ps1).

## Consensus comparison

MarketScreener reports annual 2027 revenue of $181.863 billion and net income of $55.449 billion, with quarterly forecasts that permit alignment to the run’s November 24 period ends. Its series continues reported GAAP revenue, net income and EPS, so I treat it as GAAP consensus, but the aggregator does not disclose individual contributors or adjustment policies.

Period-one consensus was rebased as:

- 37/92 of Q4 2026;
- Q1–Q3 2027;
- 55/92 of Q4 2027.

Period two uses the same day-weighting convention for Q4 2027 and Q4 2028. Q4 2028 was derived as the annual forecast less Q1–Q3 forecasts. Consensus EPS was recalculated using the run’s constant **12,811.991424 million** diluted shares rather than the aggregator’s implied share count.

O2 and O4 tie as the most likely outcomes at 0.25 each and have identical standalone operating schedules. O2 is shown as the modal schedule; O4 differs only in valuation convention.

Consensus net income is much higher than the modal outcome:

- P1 consensus net margin: **34.72%**, versus modal **11.57%**.
- P2 consensus net margin: **39.95%**, versus modal **8.30%**.

Primary Q3 results do not establish sustainable margins near consensus. Q3 net income of $4.404 billion included $873 million of interest income, $1.025 billion of other income and a $390 million income-tax benefit, while SI generated only $431 million of operating income and required $16.444 billion of capital spending. These are sourced figures from the Q3 release and 10-Q.

The basis adjustment below estimates excluded after-tax interest income as:

`$873M × 4 × (1 − 25%) = $2,619M`

This is derived using the model’s tax convention. The forecast treatment of Bitcoin and affiliate fair-value movements is not disclosed by the aggregator and is therefore not separately computable. The residual is classified as margin, as required, but includes any undisclosed tax or other-income difference.

The scale component is:

`(consensus revenue − modal revenue) × modal net margin`

Neither consensus revenue nor consensus profitability enters the DCF.

## Other outside views

### Morningstar

Morningstar’s June analysis assigned a $63 fair value using three scenarios: approximately $41 “No Go,” $70 “MVP” and $154 “Moonshot,” weighted 43%, 50% and 7%. It used a 9.3% WACC and a longer explicit multi-stage horizon.

Its evidence on launch execution, orbital-compute uncertainty and capital intensity is already represented by O1–O3, O5 and O6. Its scenarios cannot be mapped one-for-one without turning better or worse versions of the same cause into separate outcomes. The analysis also predates Q3 guidance and subsequent capacity agreements. No probability or operating assumption is changed.

### Damodaran

Damodaran estimated $97.83 per share using:

- first-year revenue of approximately $38.8 billion;
- a discount rate beginning at 8.37% and fading to 8.25%;
- 4.56% terminal growth;
- approximately 15% terminal return on capital;
- 13,301.95 million shares;
- a 38.1% period-ten operating margin.

The revenue starting point predates later primary guidance. The universal 15% terminal return and 38.1% operating margin are not established by current segment economics. The refute stage’s outcome-specific moat test remains controlling. The convention differences are shown diagnostically in the bridge and do not change the model.

### KGI and UBS

KGI forecast 2027 revenue of $89.636 billion and net income of $16.654 billion, then valued SpaceX at approximately $227 per share using segment SOTP multiples. Its report also summarized a $210 UBS base case. Both are older than SpaceX’s Q1 guidance.

KGI’s capital-intensity and financing concerns are relevant, but are already included in O5 and the separate O6 restructuring outcome. Segment multiples cannot be supported by primary company evidence and are not imported into the DCF.

## Closing tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | MarketScreener consensus indicated that P1 revenue was understated; **aggregator quality**. SpaceX’s **primary-quality** Q3 transcript, pp. 7–8, confirms Q1 2027 revenue guidance of $33–$37B and a $100B December 2026 annual run-rate objective. The $35B quarterly midpoint is annualized as a conservative P1 anchor. | Confirmed; applied | **+$8.70** |
| C2 | Outside discrepancy | MarketScreener implies 34.72% and 39.95% P1/P2 net margins; **aggregator quality**. SpaceX’s primary Q3 release shows that reported net income included material interest, other income and a tax benefit, while SI remained capital-intensive. No primary evidence establishes the consensus margins. | Rejected | $0.00 |
| C3 | Outside discrepancy | Morningstar’s $63 value and 43%/50%/7% scenario weights use a longer horizon and 9.3% WACC; **institutional full-report quality**. The report predates Q3 guidance, and its scenarios do not map to distinct causes without duplicating tails already represented by the outcomes. | Rejected | $0.00 |
| C4 | Outside discrepancy | Damodaran’s $97.83 valuation uses an 8.37%→8.25% discount path, 4.56% terminal growth, 15% terminal return, 38.1% P10 margin and 13,301.95M shares; **transparent independent-expert quality**. Primary evidence does not establish its terminal economics, and the filed share evidence supports retaining the run’s 12,811.991M approximation. | Rejected | $0.00 |
| C5 | Outside discrepancy | KGI’s $227 SOTP and its secondary summary of UBS’s $210 base case apply high segment sales/EBITDA multiples; **sell-side full-report quality for KGI, secondary quality for UBS**. Later primary guidance invalidates KGI’s revenue starting point, while no primary evidence supports adopting the valuation multiples. | Rejected | $0.00 |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1: Nov. 25, 2026–Nov. 24, 2027 | Rebased outside consensus | 169,031.8 | 58,689.7 | $4.5808 |
| P1 | Probability-weighted model | 124,150.0 | 13,837.5 | $1.0800 |
| P1 | Most likely outcome, O2/O4 | 140,000.0 | 16,200.6 | $1.2645 |
| P2: Nov. 25, 2027–Nov. 24, 2028 | Rebased outside consensus | 308,869.2 | 123,379.8 | $9.6300 |
| P2 | Probability-weighted model | 152,137.3 | 13,400.8 | $1.0460 |
| P2 | Most likely outcome, O2/O4 | 165,230.0 | 13,720.9 | $1.0709 |

### Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1, consensus less modal outcome | 42,489.1 | 2,619.0 | 3,359.5 | 36,510.5 |
| P2, consensus less modal outcome | 109,658.9 | 2,619.0 | 11,928.0 | 95,111.9 |

### Bridge

Effects are sequential within each outside method and are diagnostic only.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Morningstar $63 | Change flat `r` from 9.32% to 9.30% | **+$0.11**, to $28.83 | — |
| Morningstar $63 | Replace the ten-year outcome schedules with its 2026–44 multi-stage scenario horizon | — | Detailed annual segment schedules, scenario-to-outcome mapping, contemporaneous cash and share count |
| Damodaran $97.83 | Change discounting from flat 9.32% to 8.37% fading linearly to 8.25%, with 8.25% terminal rate | **+$7.40**, to $36.12 | — |
| Damodaran $97.83 | Then change terminal `g` from 4.00% to 4.56% | **+$2.42**, to $38.54 | — |
| Damodaran $97.83 | Then change each outcome’s terminal `R` to 15% | **+$3.28**, to $41.82 | — |
| Damodaran $97.83 | Then change shares from 12,811.991M to 13,301.950M | **−$1.54**, to $40.28 | — |
| Damodaran $97.83 | Replace remaining operating path and FCFF/capital-structure conventions | — | Segment revenue, margins, reinvestment and financing cannot be isolated without replacing the outcome model |
| KGI $227 | Apply 24× Space sales, 30× Connectivity EBITDA and 28× SI EBITDA SOTP multiples | — | Segment EBITDA/D&A allocation, valuation-date net-debt bridge and internally consistent forward-period definitions |
| UBS $210, as summarized by KGI | Apply the summarized UBS segment multiples | — | Original UBS report, complete assumptions and segment schedules were not inspected |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $57.76 | $41.32 | $38.86 | $28.41 |
| O2 | $17.79 | $13.08 | $10.68 | $10.18 |
| O3 | $93.61 | $62.05 | $67.75 | $41.31 |
| O4 | $16.85 | $12.73 | $9.88 | $9.53 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 0.20 | $48.32 |
| O2 | Connectivity core | 0.25 | $15.06 |
| O3 | Terrestrial SI | 0.15 | $74.90 |
| O4 | Tesla combination | 0.25 | $14.50 |
| O5 | Moat erosion | 0.10 | $4.30 |
| O6 | Financial restructuring | 0.05 | $0.00 |
| **Weighted conclusion** |  | **1.00** | **$28.72** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C1 | O1 | 0.20 → 0.20 | $32.23 → $48.32 |
| C1 | O2 | 0.25 → 0.25 | $14.16 → $15.06 |
| C1 | O3 | 0.15 → 0.15 | $41.08 → $74.90 |
| C1 | O4 | 0.25 → 0.25 | $13.76 → $14.50 |