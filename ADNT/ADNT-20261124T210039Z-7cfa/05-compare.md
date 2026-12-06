# ADNT — Stage 5: Compare

**Valuation date:** 24 November 2026  
**Security:** Adient plc ordinary shares, NYSE: ADNT  
**Units:** US$ millions except per-share amounts  
**Evidence labels:** **S** sourced, **D** derived, **J** judgment. Untagged arithmetic-table figures are derived from the cited inputs.

## Conclusion

Outside research does not establish a change to the Refute-stage outcomes, probabilities, or valuation. The probability-weighted fair value remains **$23.34 per share [D]**, comprising:

- A — Program renewal: 0.60 probability, $38.90 per share.
- B — Buyer squeeze: 0.35 probability, $0.00 per share, unfloored $(14.56).
- C — Financial restructuring: 0.05 probability, $0.00 per share, unfloored $(27.54).

The outside values span **$10.94 to $85.54 [S]**, but the endpoints are automated outputs with either stale inputs or only two successful models. The strongest outside disagreement is Morningstar’s **$48 [S]** narrow-moat DCF. Its Adient-specific WACC, forecast, RONIC, fade period, share count, and balance-sheet adjustments are not disclosed, preventing a numerical bridge. Primary evidence supports switching friction during an active vehicle program, but not protected returns beyond period 10.

One factual correction is applied without changing value: the model’s first four purchase-accounting-amortization amounts are replaced by the calendar-weighted run-off disclosed in the 10-K. Total D&A is unchanged, so net income, owner cash flow, every sensitivity, and fair value are unchanged.

The calculation is reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261124T210039Z-7cfa/workings/05-compare-consensus.ps1).

## Outside-source quality and alignment

Primary filings and management guidance control factual disputes; they are adjudicators, not outside valuations.

| Rank | Source and date | Quality and alignment with this run |
|---:|---|---|
| 1 | Morningstar, 16 November 2026 analyst note and current $48 screen | Highest-quality outside analysis located: named analyst, bottom-up DCF, explicit moat framework. It uses FCFF/WACC, generally a five-to-ten-year explicit period followed by a moat-dependent fade. Adient-specific inputs are unavailable; uncertainty is “Very High.” |
| 2 | S&P Global/TipRanks through StockAnalysis, updated 10 November 2026 | Broad analyst cohort and fiscal consensus. Useful for expectations, but the published FY2027 net-income and adjusted-EPS fields use incompatible bases. Targets are 12-month price forecasts with no methods disclosed. |
| 3 | QDD Research, 20 November 2026 | Timely aggregator with FY2027–29 sales, EBITDA and normalized EPS. It reports 74.8 million outstanding shares, while this run deliberately holds a 76.300629 million diluted proxy constant. |
| 4 | UBS through Investing.com, 5 November 2026 | Sell-side view, but only a secondary, AI-assisted and editor-reviewed summary was available. The actual UBS report and target method were unavailable. |
| 5 | ATLAS, 5 November 2026; GLS Equity, 16 November 2026 | Automated models. ATLAS labels its comparable-multiple estimate low confidence and uses stale or internally inconsistent fundamentals. GLS averages only two of nine models. |

No direct full sell-side report was publicly accessible. This limits examination of analyst tax, pension, restructuring, minority-interest, and share-count assumptions.

## Outside views

### Morningstar: $48 DCF and narrow moat

Morningstar currently assigns Adient a **$48 fair value** with **Very High uncertainty [S]**. Its named analyst describes Adient and Lear as the top two seating suppliers, estimates roughly 20% global share, and argues that global JIT delivery and the disruption of replacing an incumbent create switching costs. [Morningstar, “Small-Value Moat Stocks,” Adient row](https://www.morningstar.com/best-investments/small-value-moat-stocks); [David Whiston, “Adient Has Moved Its Debt Maturities to 2031 and 2033,” Business Strategy and Outlook](https://www.morningstar.com/company-reports/1510793-adient-has-moved-its-debt-maturities-to-2031-and-2033), 16 November 2026; retrieved 24 November 2026. **[S]**

Morningstar’s framework uses FCFF discounted at WACC, with a five-to-ten-year explicit forecast, a moat-dependent fade and a perpetuity in which new investment earns WACC. A narrow moat requires normalized excess returns for at least ten years. [Morningstar, *Equity Research Methodology*, pp.2–7](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf), 29 September 2022; retrieved 24 November 2026. **[S]**

Primary evidence supports an active-program barrier:

- Adient supplies JIT or in-sequence seats, and product-development decisions lock in material, plant-conversion, quality and technical requirements. [Adient FY2026 Form 10-K, Item 1 pp.5–6](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm). **[S]**
- Programs generally last for a vehicle life cycle. **[S]**

But the same filing says a customer may cancel a program without cause, awards contain no firm volume or price commitment, and contracts may require annual price reductions. It characterizes automotive components as highly competitive, with competition based on price, technology, quality, delivery and service. [Adient FY2026 Form 10-K, Item 1A pp.16–17 and Note 2 p.69](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm). **[S]**

The European Commission also found new-contract switching and tender volatility in an adjacent seat-component market, although that component evidence cannot be transferred mechanically to complete seats. [European Commission, Case M.10738 — Lear/IG Bauerhin, recitals 88–92 pp.22–23](https://ec.europa.eu/competition/mergers/cases1/202329/M_10738_9302304_1005_3.pdf), 24 April 2023; retrieved 24 November 2026. **[S/limitation]**

The evidence therefore supports the run’s **time-boxed program-captivity moat**, not Morningstar’s terminal narrow moat. Morningstar’s $48 endpoint is **$24.66 above** the corrected valuation, but that difference cannot be attributed among WACC, operating forecasts, fade, RONIC, shares or hidden assets from public information. **[D]**

### Sell-side targets

S&P Global’s 12-analyst cohort had a mean target of **$25.09**, median **$23**, and range **$17–48**, updated 10 November 2026. Recent individual targets included JPMorgan $23, Citi $27, Morgan Stanley $19 and Barclays $22. [StockAnalysis, “Adient Stock Forecast,” Price Target and Latest Forecasts](https://stockanalysis.com/stocks/adnt/forecast/), checked 24 November 2026. **[S]**

These are 12-month price forecasts rather than stated intrinsic-value methods. The mean is $1.75 above the model and the median $0.34 below it, but neither difference is evidence about cash flow or probability. **[D]**

A secondary summary says UBS reduced its target to **$22**, expected FY2027 EPS of **$2.82**, and observed that the shares traded at 3.5 times FY2027 EBITDA guidance. It did not say that 3.5 times was the target methodology. [Investing.com, “UBS lowers Adient stock price target on industry headwinds,” lines describing target, multiple and EPS](https://in.investing.com/news/stock-market-news/ubs-lowers-adient-stock-price-target-on-industry-headwinds-93CH-5684374), 5 November 2026; retrieved 24 November 2026. **[S/secondary]**

Applying 3.5 times to management’s $912.5 FY2027 EBITDA-guidance midpoint, subtracting this run’s $1,498 pro-forma conventional net debt and dividing by 76.300629 million shares gives **$22.22 [D]**. This is a diagnostic application of the cited trading multiple, not a reconstruction of UBS’s target method.

UBS’s discussion of asset sales, restructuring, repurchases and deleveraging does not create a new causal outcome. Those actions already condition A or B, while constant shares are a valuation-policy convention.

### Automated fair values

ATLAS reports **$10.94**, based on comparable-company multiples with low confidence. Its page shows revenue growth of negative 1.0%, a negative 1.3% net margin and $355 million of free cash flow despite being dated after Adient’s FY2026 release. [ATLAS, “Adient Stock Price, Forecast & Fair Value,” fair-value methodology and key numbers](https://www.atlas-stocks.com/stocks/ADNT), 5 November 2026; retrieved 24 November 2026. **[S]**

Adient’s primary FY2026 figures were instead $15,168 revenue, positive 4.4% growth, a $17 GAAP net loss, and $222 of company-defined free cash flow. [Adient FY2026 earnings release, pp.1 and 10–15](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf). **[S]** ATLAS therefore appears to mix stale or inconsistent periods; its selected peers, multiples and share basis are also undisclosed.

GLS reports **$85.54**, the simple average of only two successful models: a $94.55 automated DCF and a $76.54 “10 Cap” value. Seven other models produced no positive output. GLS itself assigns Adient a weak 3.1/10 moat score. [GLS Equity, “Adient plc: Fair Value, Margin of Safety and Wheel Score,” valuation-model table](https://glsequity.com/stocks/adnt/), data as of 16 November 2026; retrieved 24 November 2026. **[S]**

The 10 Cap method capitalizes owner earnings at 10%, while the DCF forecast, growth and discount inputs are not disclosed. Adient’s FY2027 guidance also says company-defined free cash flow will fall to approximately $100 million or more after FY2026 timing benefits, making simple capitalization of trailing $222 particularly unsuitable. [Adient FY2026 earnings release, outlook p.2](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf). **[S]**

## Consensus comparison

### Inputs and rebasing

QDD’s normalized consensus is:

| Fiscal year ending September | Revenue | EBITDA | Normalized EPS |
|---|---:|---:|---:|
| FY2027 | $14,897 | $907 | $2.70 |
| FY2028 | $15,228 | $971 | $3.58 |
| FY2029 | $15,328 | $992 | $4.26 |

Source: [QDD Research, Adient estimates table](https://www.qddresearch.com/int/adnt/), 20 November 2026; retrieved 24 November 2026. **[S]**

The fiscal-year estimates are converted to this run’s annual periods using:

- Period 1: `310/365 × FY2027 + 55/365 × FY2028`.
- Period 2: `310/365 × FY2028 + 55/365 × FY2029`.
- Net income: rebased normalized EPS × **76.300629 million** fixed diluted shares.

The separate StockAnalysis/S&P FY2027 table reports $136.47 million net income alongside $2.71 adjusted EPS. Those figures imply only 50.36 million shares, versus 74.790776 actual shares outstanding and this run’s 76.300629 diluted proxy. StockAnalysis explicitly says its EPS is non-GAAP adjusted. [StockAnalysis, Financial Forecast rows and methodology note](https://stockanalysis.com/stocks/adnt/forecast/); [Adient FY2026 Form 10-K, cover page and balance sheet](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm). **[S/D]** The reported net-income field is therefore not mixed with the adjusted-EPS series below.

Management’s FY2027 guidance is $14.8–15.0 billion revenue and $900–925 adjusted EBITDA. Consensus FY2027 revenue of $14.897 billion and EBITDA of $907 million fall inside those ranges. [Adient FY2026 earnings release, outlook p.2](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf). **[S]**

The probability-weighted model rows assign zero operating revenue and income to C because C is modeled as a creditor-recovery outcome rather than a going-concern income statement. They consequently are not conditional-going-concern averages.

### Net-income gaps

Consensus is adjusted/normalized, while model net income expenses purchase-accounting amortization. Adient defines adjusted net income as excluding purchase-accounting amortization, related tax effects and specified exceptional items. It does not provide a forward GAAP reconciliation because doing so would require unreasonable effort. [Adient FY2026 earnings release, pp.2 and 9](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf). **[S]**

The filed amortization run-off is FY2027–31: $41, $34, $34, $33 and $33. [Adient FY2026 Form 10-K, Note 6 p.71](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm). **[S]**

For the gap table:

- **Basis** adds the gross calendar-weighted amortization excluded from normalized consensus.
- Because no forward tax reconciliation exists, any difference in analysts’ tax treatment remains in the margin residual.
- **Scale** equals the revenue gap multiplied by outcome A’s net margin.
- **Margin** is the exact remainder, including operating-margin, tax, financing, minority-interest and other normalization differences.

In P1, the $39.95 basis adjustment is more than the total $26.84 gap and is partly offset by a negative $13.31 margin residual. In P2, basis is $34.00 and the margin residual becomes positive $10.19. This changing residual does not establish a persistent model error.

## Applied balance-sheet correction

The old A and B schedules used purchase-accounting amortization of $45, $40, $35 and $30 in periods 1–4. Calendar-weighting the filed fiscal run-off gives:

| Period | Old amount | Corrected amount | Difference |
|---|---:|---:|---:|
| P1 | $45.00 | $39.95 | $(5.05) |
| P2 | $40.00 | $34.00 | $(6.00) |
| P3 | $35.00 | $33.85 | $(1.15) |
| P4 | $30.00 | $33.00 | $3.00 |

All are **D** from the filed fiscal schedule. P5 extends partly into undisclosed FY2032, so the later schedule remains a judgment.

Total D&A in the model is unchanged. Lower amortization increases the intangible balance and causes an equal reduction in PP&E through the depreciation split; total operating assets, net income, owner cash flow and all valuations remain unchanged. The operating balance sheet continues to balance.

## Possibilities review

No outside view establishes a missing outcome:

- Morningstar’s JIT and switching-cost thesis supports the live-program barrier already present in A; it does not establish a separate cause or structural terminal moat.
- Morningstar’s electric/autonomous-vehicle seating-content opportunity is an upside condition inside program renewal, not a separate causal future.
- Consensus’s FY2027 revenue decline and higher adjusted EPS are variations in scale and margin inside A or B.
- UBS’s asset-sale, restructuring, buyback and deleveraging possibilities are financing or capital-allocation choices inside A or B.
- ATLAS and GLS provide valuation formulas, not evidence for a distinct operating path.
- No outside source provided primary evidence of an active strategic-sale process, activist campaign or alternative refinancing outcome.

Probabilities therefore remain 0.60, 0.35 and 0.05. **[J]**

## Evidence register

- **P1 — Adient plc, [Form 10-K for the year ended 30 September 2026](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), filed 13 November 2026.** Relevant locations: Item 1 pp.5–6; competition pp.16–17; outstanding shares cover page; revenue recognition p.69; intangible amortization p.71; debt pp.74–76. Retrieved 24 November 2026.
- **P2 — Adient plc, [“Adient reports fourth quarter and full-year 2026 results; Provides FY2027 outlook”](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf), 4 November 2026.** Relevant locations: FY2026 results p.1; FY2027 guidance p.2; non-GAAP definitions and reconciliations pp.9–15. Retrieved 24 November 2026.
- **O1 — QDD Research, [Adient plc stock report](https://www.qddresearch.com/int/adnt/), 20 November 2026.** Relevant locations: key data and FY2027–29 estimates tables. Retrieved 24 November 2026.
- **O2 — StockAnalysis, [“Adient Stock Forecast”](https://stockanalysis.com/stocks/adnt/forecast/).** Relevant locations: target table; latest forecasts; financial forecast; non-GAAP note; S&P/TipRanks source statement. Updated 10 November and checked 24 November 2026.
- **O3 — Morningstar, [Adient analyst note](https://www.morningstar.com/company-reports/1510793-adient-has-moved-its-debt-maturities-to-2031-and-2033), 16 November 2026; [current small-value moat screen](https://www.morningstar.com/best-investments/small-value-moat-stocks); [Equity Research Methodology](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf), pp.2–7.** Retrieved 24 November 2026.
- **O4 — Investing.com, [“UBS lowers Adient stock price target on industry headwinds”](https://in.investing.com/news/stock-market-news/ubs-lowers-adient-stock-price-target-on-industry-headwinds-93CH-5684374), 5 November 2026.** Secondary, AI-assisted and editor-reviewed report. Retrieved 24 November 2026.
- **O5 — ATLAS, [“Adient Stock Price, Forecast & Fair Value”](https://www.atlas-stocks.com/stocks/ADNT), 5 November 2026.** Relevant locations: fair-value method, confidence and key numbers. Retrieved 24 November 2026.
- **O6 — GLS Equity, [“Adient plc: Fair Value, Margin of Safety and Wheel Score”](https://glsequity.com/stocks/adnt/), data as of 16 November 2026.** Relevant locations: nine-model table and methodology notes. Retrieved 24 November 2026.

## Required tables

| Findings: ID | Type | Finding and source quality | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | StockAnalysis/S&P’s medium-quality FY2027 table mixes $136.47 net income with $2.71 adjusted EPS, figures that do not reconcile to either primary outstanding shares or this run’s diluted count (O2, P1). | **Confirmed; applied to consensus diagnostic by deriving NI from adjusted EPS** | $0.00 |
| C2 | Outside discrepancy | Medium-quality QDD consensus produces normalized NI above A by $26.84 in P1 and $46.07 in P2, but company guidance supports the revenue/EBITDA scale and supplies no forward GAAP reconciliation proving A’s margins or taxes wrong (O1, P2). | Rejected | $0.00 |
| C3 | Outside discrepancy | High-quality Morningstar values ADNT at $48 and assigns a narrow moat, but primary contract terms establish only cancellable, price-reducing program captivity rather than protected returns beyond period 10 (O3, P1). | Rejected | $0.00 |
| C4 | Outside discrepancy | The adjusted-consensus basis check exposed that the model’s $45/$40/$35/$30 amortization split conflicts with the filed FY2027–31 run-off of $41/$34/$34/$33/$33 (P1 Note 6). | **Confirmed; applied to operating-balance-sheet split** | $0.00 |
| C5 | Outside discrepancy | The secondary UBS summary reports a $22 target and a 3.5× trading multiple but does not state a target method; neither a target nor an observed multiple establishes different operating drivers (O4). | Rejected | $0.00 |
| C6 | Outside discrepancy | Low-quality ATLAS gives $10.94 from comparable multiples, but its dated page uses stale or inconsistent revenue, margin and FCF data versus FY2026 primary results (O5, P2). | Rejected | $0.00 |
| C7 | Outside discrepancy | Low-quality GLS gives $85.54 by averaging only a $94.55 automated DCF and $76.54 10 Cap result; model inputs are undisclosed and trailing FCF conflicts with management’s timing-reversal guidance (O6, P2). | Rejected | $0.00 |
| C8 | Outside discrepancy | QDD’s 74.8 million outstanding-share figure agrees with the primary 74.790776 million count, but differs from the run’s 76.300629 diluted proxy because of definition and the constant-share policy, not a factual model error (O1, P1). | Rejected | $0.00 |
| C9 | Outside discrepancy | S&P’s $25.09 mean, $23 median and $17–48 range are methodless 12-month targets rather than intrinsic-value estimates and therefore cannot change cash-flow assumptions or probabilities (O2). | Rejected | $0.00 |

| Consensus: Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 24 Nov 2027 | Consensus normalized | $14,946.88 | $216.13 | $2.83 |
| P1 ending 24 Nov 2027 | Model outcome A | $14,930.25 | $189.29 | $2.48 |
| P1 ending 24 Nov 2027 | Model probability-weighted | $14,149.91 | $167.51 | $2.20 |
| P2 ending 24 Nov 2028 | Consensus normalized | $15,243.07 | $280.97 | $3.68 |
| P2 ending 24 Nov 2028 | Model outcome A | $15,122.29 | $234.90 | $3.08 |
| P2 ending 24 Nov 2028 | Model probability-weighted | $14,096.18 | $145.50 | $1.91 |

| Gaps: Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | $26.84 | $39.95 | $0.21 | $(13.31) |
| P2 | $46.07 | $34.00 | $1.88 | $10.19 |

| Bridge: Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $48 DCF | Owner-FCFE at 9.32% → FCFF discounted at company WACC | N/C | Adient-specific WACC, capital weights and debt-value adjustments are undisclosed. |
| Morningstar $48 DCF | `R = r` after P10 → narrow-moat RONIC and Stage-II fade | N/C | Adient RONIC, reinvestment rate, growth and fade duration are undisclosed; terminal moat is also rejected on primary evidence. |
| Morningstar $48 DCF | Ten explicit periods → Morningstar five-to-ten-year Stage I plus Stage II | N/C | Company forecast and exact stage lengths are unavailable. |
| UBS $22 target | Hypothetical application of the cited 3.5× observation to $912.5 EBITDA, less $1,498 net debt | $(1.12), to $22.22 | UBS did not identify 3.5× as its target method; actual method, timing and balance-sheet adjustments are unavailable. |
| ATLAS $10.94 comparables | DCF → peer-multiple valuation | N/C | Selected peers, multiple, normalization, share count and period are undisclosed; published fundamentals are stale/inconsistent. |
| GLS $94.55 DCF component | Replace the run’s scenario DCF with GLS automated DCF | N/C | Forecast cash flows, discount rate, growth, debt and share inputs are undisclosed. |
| GLS $76.54 10 Cap component | Capitalize automated owner earnings at 10% | N/C | Maintenance capex, normalized owner earnings and other reinvestment inputs are undisclosed. |

| Sensitivities: ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | **$44.11** | **$34.78** | **$33.80** | **$44.81** |
| B | $0.00 *(unfloored $(16.87))* | $0.00 *(unfloored $(12.81))* | $0.00 *(unfloored $(16.32))* | $0.00 *(unfloored $(25.11))* |
| C | $0.00 *(unfloored $(28.84))* | $0.00 *(unfloored $(26.32))* | Not applicable | Not applicable |

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Program renewal | 0.60 | **$38.90** |
| B | Buyer squeeze | 0.35 | **$0.00** |
| C | Financial restructuring | 0.05 | **$0.00** |
|  | **Probability-weighted fair value** | **1.00** | **$23.34** |

| Change log: Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C1 | Diagnostic only | No outcome change | No valuation change |
| C4 | A | 0.60 → 0.60 | $38.90 → $38.90 |
| C4 | B | 0.35 → 0.35 | $0.00 → $0.00 *(unfloored $(14.56) → $(14.56))* |