# Compare

The outside check produces **no supported correction**. Vertiv’s corrected probability-weighted fair value remains **$148.70 per share D**, with unchanged outcomes, probabilities, and sensitivities.

Outside forecasts generally assume faster revenue and earnings growth than the model’s most likely outcome. Current published valuations range from **$51.90 to $254 per share S**, but the dispersion primarily reflects different discount rates, terminal conventions, earnings bases, horizons, and forecast vintages. None supplies primary evidence that disproves the corrected operating paths.

`S` denotes sourced, `D` derived, and `J` judgment. USD amounts are millions unless stated otherwise. Calculations use `[decimal]` arithmetic and repeated-multiplication discounting in [05-compare-consensus-bridges.ps1](C:/Users/Dylan/projects/company-reports/VRT/VRT-20261124T202027Z-4589/workings/05-compare-consensus-bridges.ps1). All linked sources were retrieved on **2026-11-24**.

## Source quality

Sources were ranked as follows:

1. **Primary evidence:** Vertiv’s SEC filings and furnished earnings release. These settle reported figures, guidance, share count, debt, and working capital.
2. **Professional outside research:** Morningstar’s analyst report. Its accessible report is dated October 13, 2025, so it is methodologically useful but stale.
3. **Sell-side research:** Current calls from Bernstein, JPMorgan, Baird, and Evercore. Only secondary summaries or target aggregations were accessible; the underlying models were not.
4. **Consensus aggregators:** S&P Global via StockAnalysis, QDD Research, The Right Trader, and FindBillion. Their estimate definitions and analyst sets differ.
5. **Independent and automated valuations:** JLPascual, MCH Analysis, StockHub, InsightDCF, and an investor pitch. Their disclosed conventions are useful diagnostics but not primary evidence.

No post-valuation-date filing can be incorporated because the valuation and retrieval dates are both November 24, 2026.

## Outside operating views

### Consensus

For one internally consistent revenue series, QDD reports FY2026–28 sales of **$14,611m, $19,390m, and $23,542m S**. Its EPS series is explicitly normalized and therefore is not used as GAAP net income. [QDD Research, “Vertiv Holdings Co Stock Report,” estimates table lines 92–111](https://www.qddresearch.com/us/vrt/), retrieved 2026-11-24.

FindBillion separately reports annual net-income consensus of **$2,650m, $3,600m, and $4,600m S** for FY2026–28. It does not disclose the contributing analysts, update timestamp, or adjustment policy, making it the weakest input in the consensus comparison. [FindBillion, “Vertiv Holdings Co Net Income Analysis,” lines 35–43](https://www.findbillion.com/en/usstock/VRT/netIncome), retrieved 2026-11-24.

The annual inputs were rebased using the model’s day convention:

- Period 1: `FY2026 × 37/365 + FY2027 × 328/365`
- Period 2: `FY2027 × 37/365 + FY2028 × 328/365`
- EPS: rebased net income divided by **392.682064m shares**

This daily interpolation is a diagnostic limitation: annual consensus does not reveal seasonality, while the corrected model uses Q4 guidance for Period 1’s remaining 2026 days.

Other aggregators illustrate the dispersion:

- StockAnalysis’s S&P Global feed gives FY2026/FY2027 revenue of **$14.72bn/$19.59bn S** and EPS of **$7.19/$9.91 S**. [StockAnalysis, “Financial Forecast,” lines 165–204](https://stockanalysis.com/stocks/vrt/forecast/), retrieved 2026-11-24.
- The Right Trader gives FY2026–28 EPS of **$7.18, $9.76, and $12.80 S**. [The Right Trader, “EPS forecasts,” lines 93–113](https://therighttrader.com/earnings-calendar/vrt), retrieved 2026-11-24.
- QDD’s rebased normalized EPS would be **$9.41 D** and **$11.96 D** for Periods 1 and 2, versus **$8.92 D** and **$11.46 D** derived from FindBillion’s nominal net-income series. This demonstrates that “consensus EPS” and “consensus net income” do not share a consistent accounting basis.

Primary evidence confirms FY2026 guidance at **$14,650m revenue, $6.29 GAAP EPS, and $7.15 adjusted EPS S**. Thus the aggregators cluster around management’s current adjusted basis, not necessarily the model’s GAAP net-income basis. [Vertiv, “Vertiv Reports Strong Third Quarter 2026,” FY2026 guidance lines 20–25 and reconciliation lines 603–607](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/q32026exhibit991vrt10282026.htm), retrieved 2026-11-24.

### Net-income gaps

Consensus exceeds O1, the most likely outcome, by **$427.1m D** in Period 1 and **$650.5m D** in Period 2.

The decomposition uses:

- **Basis:** $0 J because the chosen outside series is labelled net income and EPS is recomputed using the model’s share count. This is not independently verifiable because FindBillion does not disclose adjustments.
- **Scale:** consensus-minus-O1 revenue multiplied by O1’s net margin.
- **Margin:** the residual needed to complete the identity. Because the outside accounting basis is incompletely disclosed, this residual may contain an unidentified basis component.

Period 1 scale is **$110.0m D**: `$652.9m revenue difference × 16.855% O1 net margin`. The **$317.1m D** residual reflects consensus’s implied 18.53% margin versus O1’s 16.86%.

Period 2 scale is **$244.6m D**: `$1,381.9m × 17.702%`. The **$405.9m D** residual reflects consensus’s implied 19.46% margin versus O1’s 17.70%.

There is no primary company forecast beyond FY2026 that establishes the consensus growth or margin path. The difference is therefore future uncertainty already represented by O1–O4, not evidence for changing the model.

## Sell-side views and outcomes

S&P Global’s current aggregation contains 32 analysts, an average 12-month target of **$326.89 S**, and a **$200–$416 S** range. Current individual targets include Baird at $200, JPMorgan at $240, Evercore at $275, and Bernstein at $376. The targets do not disclose a consistent valuation date, cash-flow basis, horizon beyond “one year,” share count, or discount rate. [StockAnalysis, “Stock Price Forecast” and “Latest Forecasts,” lines 119–163](https://stockanalysis.com/stocks/vrt/forecast/), retrieved 2026-11-24.

JPMorgan’s cited concern is that higher rates may accelerate maturation of the AI capital-spending cycle; it already assumes AI-related sales slow from 2028 and did not change earnings estimates. That is a condition within O2 or O3, not a distinct outcome. [Investing.com, “JPMorgan grows wary on AI-exposed industrials,” lines 55–70](https://ca.investing.com/news/stock-market-news/jpmorgan-grows-wary-on-aiexposed-industrials-lowers-price-targets-4950577), retrieved 2026-11-24.

Bernstein’s optimistic case cites Q3 revenue, EPS, margin, orders, and raised guidance. The secondary article is AI-assisted, so the facts were checked against Vertiv’s release. Vertiv reported **$4,313m revenue, 55% organic growth, 25.2% adjusted margin, and more than 100% organic order growth S**, all of which the research and refute stages already incorporated. [Investing.com, “Bernstein raises Vertiv stock price target to $376,” lines 35–44](https://www.investing.com/news/analyst-ratings/bernstein-raises-vertiv-stock-price-target-to-376-on-strong-results-93CH-4984451), and [Vertiv Q3 release, lines 4–28](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/q32026exhibit991vrt10282026.htm), retrieved 2026-11-24.

Neither side identifies a missing cause. The strong-demand view conditions O1, competitive diffusion and later-cycle slowing condition O2, timing digestion conditions O3, and execution risk conditions O4.

## Working-capital objection

JLPascual argues that unusually high cash conversion reflects customer-advance float and gives a **$254 S 12-month fair value**, primarily from **27× $9.40 NTM EPS**, with a seven-year DCF range of $135–$234 at 9%–11% WACC. [JLPascual, “Is Vertiv Holdings a Buy, Hold or Sell?”, lines 27–40](https://jlpascual.com/research/VRT/), retrieved 2026-11-24.

The customer-advance concern is factually supported. Vertiv reported **$4,120.5m current deferred revenue S**, up from $1,814.7m, and a **$2,312.9m S** nine-month cash inflow from deferred revenue. [Vertiv Q3 2026 Form 10-Q, balance sheet and deferred-revenue note, lines 185–207 and 563–570](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24.

It does not require a correction: the model classifies customer advances as operating funding, includes them in net working capital, and forecasts progressively higher working-capital balances. O1’s working-capital ratio rises from 1% to 6%; O2 reaches 8%, while O3 and O4 model more severe normalization. The outside concern is already charged through owner cash flow.

## Moat comparison

Morningstar classified Vertiv as a **narrow-moat company S** and assigned a **$119 S** fair value in its October 13, 2025 report. Its definition requires normalized excess returns for at least ten years, while its report also identifies liquid cooling as Vertiv’s most data-center-specific and vulnerable product category. [Morningstar, “Powering Artificial Intelligence,” pp. 17–21, especially lines 843–860, 919–939, and 984–999](https://www.morningstar.com/content/cs-assets/v3/assets/blt9415ea4cc4157833/bltb6fe3761e21015ff/68ece02b1ec73e7791cfa083/Powering_AI.pdf), retrieved 2026-11-24.

This does not establish a universal moat beyond Period 10. It is consistent with keeping separate outcomes:

- O1/O3: customer captivity, engineering know-how, and service scale survive.
- O2/O4: those barriers cease protecting broad equipment returns.

Morningstar’s report is too old to settle current probabilities, and its proprietary DCF does not disclose Vertiv’s discount rate, share count, explicit horizon, or return on new capital.

## Outside fair values and convention bridges

The accessible outside valuations are not on a uniform basis:

- **MCH Analysis:** $223 DCF and $248 blended fair value; five-year forecast, 9% WACC, and 30× terminal FCF. The terminal value is 85% of enterprise value. [MCH Analysis, “Vertiv Holdings Co Research,” lines 268–305](https://www.mchanalysis.com/research/vrt-research-2026.html), retrieved 2026-11-24.
- **StockHub:** $193 base DCF; ten years, 11% discount rate, 2.5% terminal growth, and 25% starting growth fading linearly. It labels confidence low. [StockHub, “VRT Fair Value Estimate,” lines 18–35](https://stockhubweb.com/stocks/VRT), retrieved 2026-11-24.
- **InsightDCF:** $51.90; ten-year FCFF model with evolving WACC, a proprietary moat score, industry mean reversion, and return-linked terminal reinvestment. The actual WACC path and company forecast are not exposed. [InsightDCF, “VRT DCF Valuation,” lines 25–40](https://www.insightdcf.com/dcf/VRT), retrieved 2026-11-24.
- **JLPascual:** $254 twelve-month value from 27× $9.40 NTM EPS; seven-year DCF only as a cross-check.
- **Stale investor pitch:** $97.96 base DCF using 11.04% WACC, 2.5% growth, eight periods, $1,257.9m cash, $3,145.3m debt, and 380.78m shares. [“Vertiv Pitch,” DCF table p. 12, lines 688–733](https://static1.squarespace.com/static/631f7351b5d58c346d747a4b/t/69668793efb29e51248e757b/1768327059163/Vertiv%2BPitch.pdf), retrieved 2026-11-24.

The bridge mechanically changes conventions while preserving this run’s operating drivers. Substituting WACC for the model’s equity discount rate or applying an enterprise terminal multiple to owner cash flow is intentionally diagnostic and is not applied to the valuation.

## Corrections

No outside discrepancy is supported strongly enough by primary evidence to change an outcome, probability, forecast assumption, or per-share value.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Low-quality aggregators QDD and FindBillion imply P1/P2 revenue and net income above O1, but their accounting bases and analyst sets differ and no primary forecast beyond FY2026 settles the difference. | Rejected | $0.0000/share |
| C2 | Outside discrepancy | Medium-quality S&P Global target aggregation spans $200–$416, while secondary Bernstein/JPMorgan reports express opposite cycle views; targets lack comparable cash-flow, share-count, and discount-rate methods. | Rejected | $0.0000/share |
| C3 | Outside discrepancy | Lower-medium-quality JLPascual says cash conversion relies on customer advances; the Q3 10-Q confirms the advances, but the model already treats them as operating funding and forecasts their normalization. | Rejected; already modeled | $0.0000/share |
| C4 | Outside discrepancy | High-quality but stale Morningstar research assigns a narrow moat and flags cooling’s demand concentration; it neither proves nor disproves a moat beyond Period 10 and fits the existing moat-survival/moat-failure outcomes. | Rejected | $0.0000/share |
| C5 | Outside discrepancy | Independent and automated DCFs range from $51.90 to $223 because of disclosed differences in rates, terminal methods, horizons, and forecast bases; no primary evidence supports replacing this run’s conventions or drivers. | Rejected | $0.0000/share |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-24 | Outside consensus, rebased | $18,905.6 D | $3,503.7 D | $8.92 D |
| P1 ending 2027-11-24 | Probability-weighted model | $16,746.7 D | $2,627.8 D | $6.69 D |
| P1 ending 2027-11-24 | O1 most likely outcome | $18,252.6 D | $3,076.6 D | $7.83 D |
| P2 ending 2028-11-24 | Outside consensus, rebased | $23,121.1 D | $4,498.6 D | $11.46 D |
| P2 ending 2028-11-24 | Probability-weighted model | $18,779.5 D | $2,940.2 D | $7.49 D |
| P2 ending 2028-11-24 | O1 most likely outcome | $21,739.2 D | $3,848.1 D | $9.80 D |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1, consensus minus O1 | +$427.1 D | $0.0 J; same nominal net-income line, adjustment policy undisclosed | +$110.0 D | +$317.1 D residual |
| P2, consensus minus O1 | +$650.5 D | $0.0 J; same nominal net-income line, adjustment policy undisclosed | +$244.6 D | +$405.9 D residual |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| StockHub $193 base DCF | `r` 9.32% → 11.00%; value becomes $114.39 | −$34.31 D | — |
| StockHub $193 base DCF | Then `g` 4.00% → 2.50%; value becomes $107.60 | −$6.79 D | Starting-growth path, cash-flow definition, share count |
| MCH $223 DCF | `r` 9.32% → 9.00%; value becomes $157.72 | +$9.02 D | — |
| MCH $223 DCF | Then 10-year perpetuity → five-year forecast and 30× P5 owner cash flow; value becomes $221.97 | +$64.25 D | MCH’s FCFF forecast, share count, enterprise-to-equity bridge |
| JLPascual $254 12-month value | Replace DCF with 27× stated $9.40 NTM EPS; diagnostic value $253.80 | +$105.10 D | Twelve-month time roll, adjusted-EPS basis, downside-case weighting |
| Stale $97.96 investor-pitch DCF | `r` 9.32% → 11.04%; value becomes $113.77 | −$34.93 D | — |
| Stale $97.96 investor-pitch DCF | Then `g` 4.00% → 2.50%; value becomes $107.08 | −$6.68 D | — |
| Stale $97.96 investor-pitch DCF | Then explicit horizon 10 → 8 years; value becomes $105.20 | −$1.89 D | — |
| Stale $97.96 investor-pitch DCF | Then shares 392.682m → 380.78m; value becomes $108.49 | +$3.29 D | Old operating forecast, FCFF/owner-cash-flow difference, dated cash and debt |
| Morningstar $119, October 2025 | Proprietary DCF method disclosed, but no model convention can be changed precisely | N/A | Discount rate, horizon, cash-flow schedule, terminal `R`, share count |
| InsightDCF $51.90 | Ten-year FCFF and return-linked reinvestment disclosed only conceptually | N/A | Annual WACC path, moat score, industry fade, cash flows, share count |
| Current sell-side targets | No consistent method disclosed | N/A | Cash-flow basis, discount rate, horizon, terminal method, share count |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None changed | — | — | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated standard | 0.45 J | $215.08 D |
| O2 | Competitive diffusion | 0.30 J | $111.01 D |
| O3 | Order digestion | 0.15 J | $94.64 D |
| O4 | Execution breach | 0.09 J | $49.03 D |
| O5 | Financial distress | 0.01 J | $0.00 D |
|  | **Probability-weighted fair value** | **1.00** | **$148.70 D** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| None | — | No change | No change |