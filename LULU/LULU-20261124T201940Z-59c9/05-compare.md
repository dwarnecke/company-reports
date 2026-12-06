# LULU compare — valuation date November 24, 2026

The outside review produces no supported correction. The outcome set, probabilities, and values remain unchanged, leaving probability-weighted fair value at **$100.29 per share**.

Dollar figures are USD millions unless stated otherwise. “Sourced” means reported by the cited source; “derived” means arithmetic; “judgment” means a forecast or analytical classification. Calculations are reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261124T201940Z-59c9/workings/05-compare-consensus.ps1:1), which uses `[decimal]` arithmetic and passes `100 / 1.10 / 1.10 = 82.644628099174`.

## Evidence hierarchy and fact alignment

Sources were ranked as follows:

1. **Primary filings and company releases:** used to settle share count, debt, cash, guidance, margins, and historical results.
2. **Named independent analyst research with a disclosed process:** Morningstar. Its company-specific cash-flow schedule and discount rate remain proprietary.
3. **Original sell-side research:** potentially high quality, but no complete current report with assumptions was publicly available. UBS’s view was available only through a secondary excerpt.
4. **Consensus aggregators:** MarketScreener supplies detailed annual and quarterly estimates but does not identify contributors or disclose every accounting adjustment.
5. **Automated models and blogs:** MCH discloses its formulas but contains stale factual inputs; blogs, forums, and AI summaries were treated only as leads.

The primary-source anchors remain:

- **110.731 million diluted-share proxy, derived:** 105.594064 million common shares plus 5.115961 million exchangeable shares at August 28 and 0.021 million latest-quarter incremental dilution. It is not an exact November count.
- **No funded debt sourced** at August 2.
- **$361.777 million excess assets, derived/judgment**, after minimum-cash and geographic-availability adjustments.
- Management’s FY2026 revenue range was **$10.350–$10.500 billion sourced**, with approximately 30% tax and $9.48–$9.73 diluted EPS guidance.
- Q2’s reported 18.8% operating margin included a 5.6-point tariff-refund benefit, leaving approximately **13.2% normalized operating margin derived**.

Sources: [SEC, LULU Q2 FY2026 Form 10-Q, cover page, financial statements pp. 3–7, Notes 4, 6 and 9 pp. 10–15, and MD&A pp. 20–29](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), filed September 3 and retrieved November 24, 2026; [lululemon, “Second Quarter Fiscal 2026 Results,” outlook and margin reconciliation](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733), issued September 3 and retrieved November 24, 2026.

The November 24 company release only scheduled Q3 results for December 8; it added no operating results. [lululemon, “announces third quarter fiscal 2026 earnings conference call”](https://corporate.lululemon.com/newsroom/press-releases/2026/11-24-2026-113020277), retrieved November 24, 2026.

## Outside views resolved

### Morningstar: product and margin recovery

Morningstar’s September 24 view assigned LULU a **$255 sourced fair value**, narrow moat, high uncertainty, and forecast a return to sales growth and operating margins of **20% or better** through product releases and global expansion. This is the highest-quality outside company-specific valuation found. Its cause maps directly to **W1 Product renewal**, rather than defining a missing outcome. [Morningstar, “Q4 2026 North America Market Outlook,” Consumer Cyclical—Lululemon, p. 22, data as of September 24](https://arc2.morningstar.com.au/Document/Preview/291853), retrieved November 24, 2026.

Morningstar defines a narrow moat as likely excess returns for at least ten years. Its DCF uses a five-to-ten-year explicit forecast, a moat-dependent fade stage, and a perpetuity in which return on new capital ultimately equals WACC. [Morningstar, “Equity Research Methodology,” pp. 2–6](https://s25.q4cdn.com/634000362/files/doc_downloads/1/Morningstar-Equity-Research-Methodology-2023-06-14.pdf), retrieved November 24, 2026.

The 20% margin forecast is not established by current primary evidence. LULU achieved a 19.9% FY2025 margin, demonstrating that such economics have existed, but normalized Q2 FY2026 margin was about 13.2%, while comparable sales fell in the Americas, China, and Rest of World. Those conflicting facts are already represented by W1’s 30% probability and W2/W3’s 65% combined probability. The outside view therefore changes neither assumptions nor probabilities.

Morningstar’s narrow-moat convention also does not support perpetual `R>r`; it expressly fades new-capital returns to WACC. That difference is shown in the diagnostic bridge, but the stage policy still requires `R>r` where an outcome’s moat lasts beyond period 10.

### UBS: fixed-cost deleverage

A September 4 secondary account of UBS research said restoring peak EBIT margins would be difficult because weak sales were causing fixed-cost deleverage. This is directionally supported by the company’s Q2 sales decline and higher marketing and operating expense, but the original UBS model and assumptions were unavailable. [Investing.com, “UBS cuts Lululemon stock price target on margin concerns to $106”](https://ca.investing.com/news/stock-market-news/ubs-cuts-lululemon-stock-price-target-on-margin-concerns-to-106-93CH-4828871), retrieved November 24, 2026.

That mechanism is already in W2’s lower margin and W3’s deeper margin compression. It supplies no new causal outcome and no primary evidence that the existing probabilities are wrong.

### Consensus

MarketScreener’s live table supplied the following fiscal estimates, all sourced:

- FY2026: revenue **$10,467**, EBIT **$1,504**, net income **$1,094**.
- FY2027: revenue **$10,341**, EBIT **$1,281**, net income **$941.6**.
- FY2028: revenue **$10,647**, EBIT **$1,344**, net income **$1,020**.

[MarketScreener, “Projected Income Statement: lululemon athletica Inc.,” annual and quarterly tables](https://www.marketscreener.com/quote/stock/LULULEMON-ATHLETICA-INC-40449575/finances/), retrieved November 24, 2026.

The estimates were rebased as follows:

- Period 1 equals `68/91 × FY2026 Q4 + FY2027 Q1–Q3 + 24/91 × FY2027 Q4`.
- Period 2 equals `67/91 × FY2027 Q4 + FY2028 Q1–Q3 + 26/91 × FY2028 Q4`. The 26-day component reflects the leap-year period.
- Published quarterly profiles were scaled to their annual control totals.
- Because FY2028 Q3 and Q4 estimates were not separately available, their annual residual was split according to FY2027’s Q3/Q4 mix. This is a timing judgment only; FY2028 annual totals remain exactly those published.
- Consensus EPS was recomputed using this run’s constant **110.731 million** shares.
- Probability-weighted model revenue and net income include W4 at zero, rather than conditioning on survival.

Consensus net income is below W2 by **$18.448 million in period 1** and **$21.669 million in period 2**. The basis decomposition shows why GAAP net income alone is misleading:

- Consensus net income exceeds EBIT taxed at the model’s 30% rate by $40.521 million and $54.231 million. This combines net other income and tax-basis differences; the aggregator does not permit those components to be separated reliably.
- On the model’s operating basis, consensus is below W2 by $58.969 million in period 1 and $75.900 million in period 2.
- The consensus is an aggregation of future judgments, not primary evidence. It therefore does not change the DCF or outcome probabilities.

### MCH automated valuation

MCH publishes a **$109 DCF sourced**, using a five-year forecast, 9% WACC, and 10× final-year cash-flow multiple; it then combines that DCF with scenario and Monte Carlo outputs for a $107 triangulated value. [MCH Analysis, “Lululemon Athletica Inc. Research,” DCF and model appendix](https://www.mchanalysis.com/research/lulu-research-2026.html), dated November 22 and retrieved November 24, 2026.

Its fact base conflicts with primary evidence:

- It uses **$11.6 billion guidance**, versus the company’s current $10.350–$10.500 billion range.
- It treats LULU as having **$620 million net debt**, although the filing reports no funded debt and substantial cash.
- It uses **115 million diluted shares**, versus the 110.731 million August-based proxy.
- Its detailed annual cash flows are rounded to whole billions, preventing an exact reconstruction.

Accordingly, its factual discrepancies are rejected. Its disclosed valuation conventions are nevertheless shown diagnostically below.

## Outcome resolution

No outside source identifies an additional cause:

- Morningstar’s product, marketing, and international recovery is W1.
- UBS’s fixed-cost deleverage is a condition within W2 or W3.
- Consensus lies between existing operating paths but has no independent causal thesis.
- MCH’s recovery and brand-loss cases correspond to W1 and W3.
- None provides primary evidence affecting W4 recoveries.

Probabilities continue to sum to 1.00, and no outcome value changes.

## Limitations

- Q3 FY2026 results were not available on the valuation date.
- The November share count and cash balance remain unknown; August disclosures are the latest primary evidence.
- MarketScreener does not disclose contributing analysts, estimate standardization, or the split between tax-rate and other-income assumptions.
- Morningstar does not publicly disclose its LULU-specific WACC, complete forecast, reinvestment schedule, fade duration, share count, or hidden-asset adjustments.
- The UBS view is a secondary excerpt, not the original report.
- The bridges change conventions mechanically and are not incorporated into the valuation.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Morningstar, a high-quality independent analyst source, values LULU at $255 using a narrow-moat DCF and forecasts 20%+ operating margins; current primary evidence establishes only a 13.2% normalized Q2 margin and all-region comparable-sales weakness, while the recovery cause already defines W1. | Rejected | — |
| C2 | Outside discrepancy | UBS, available only through a medium-quality secondary excerpt, expects fixed-cost deleverage to prevent restoration of peak margins; the mechanism is supported by Q2 results but is already modeled in W2 and W3. | Rejected | — |
| C3 | Outside discrepancy | MarketScreener, a medium-quality consensus aggregator, produces rebased consensus net income $18.448 million below W2 in period 1 and $21.669 million below in period 2; consensus is a future judgment and supplies no primary evidence requiring a probability or value change. | Rejected | — |
| C4 | Outside discrepancy | MCH, a low-quality automated model despite explicit formulas, reports a $109 five-year/9%/10× DCF but uses stale $11.6 billion guidance, $620 million net debt, and 115 million shares, all contradicted or superseded by primary evidence. | Rejected | — |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| Period 1 ending Nov. 24, 2027 | Rebased consensus | $10,362.636 derived | $939.485 derived | $8.4844 derived |
| Period 1 ending Nov. 24, 2027 | Probability-weighted model | $9,893.991 derived | $858.673 derived | $7.7546 derived |
| Period 1 ending Nov. 24, 2027 | Most likely outcome—W2 | $10,526.741 derived | $957.933 derived | $8.6510 derived |
| Period 2 ending Nov. 24, 2028 | Rebased consensus | $10,596.656 derived | $941.861 derived | $8.5058 derived |
| Period 2 ending Nov. 24, 2028 | Probability-weighted model | $10,040.014 derived | $866.733 derived | $7.8274 derived |
| Period 2 ending Nov. 24, 2028 | Most likely outcome—W2 | $10,753.681 derived | $963.530 derived | $8.7015 derived |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| Period 1 | $(18.448) derived, consensus minus W2 | +$40.521 derived: consensus NI less consensus EBIT taxed at 30%; combined other-income and tax basis | $(14.934) derived: $(164.105) revenue gap × 9.10% W2 net margin | $(44.035) derived residual |
| Period 2 | $(21.669) derived, consensus minus W2 | +$54.231 derived: consensus NI less consensus EBIT taxed at 30%; combined other-income and tax basis | $(14.069) derived: $(157.025) revenue gap × 8.96% W2 net margin | $(61.831) derived residual |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Morningstar $255 DCF | Replace the probability-weighted outcomes with the causally corresponding W1 product-renewal path | +$48.95, to $149.24 | Morningstar does not disclose scenario probabilities; W1 is a causal mapping |
| Morningstar $255 DCF | Fade W1 operating margin linearly from 13.5% in period 1 to the disclosed 20% floor in period 10 | +$30.78, to $180.02 | Exact annual margin timing is undisclosed; the linear path is a bridge judgment |
| Morningstar $255 DCF | Set terminal `R=r` immediately after period 10, matching its eventual perpetuity convention | $(13.60), to $166.42 | Morningstar’s intervening Stage II moat fade is undisclosed and therefore omitted |
| Morningstar $255 DCF | Remaining company-specific conventions | — | LULU-specific WACC, Stage II duration and RONIC, revenue, reinvestment, share count, and hidden assets; the unallocated difference to $255 is $88.58 |
| MCH $109 DCF | Change `r` from 9.32% to its disclosed 9.0% | +$4.63, to $104.91 | — |
| MCH $109 DCF | Replace the ten-year Gordon terminal with five years plus 10× period-5 owner cash flow | $(21.37), to $83.54 | — |
| MCH $109 DCF | Replace $361.777 million excess assets with its stated $620 million net debt | $(8.42), to $75.12 | The $620 million net-debt premise is contradicted by the filing |
| MCH $109 DCF | Replace 110.731 million shares with its 115 million shares | $(2.79), to $72.33 | The 115 million denominator is superseded by the August primary disclosure |
| MCH $109 DCF | Remaining forecast differences | — | Its revenue, margin, capex, working-capital and cash-flow lines are rounded; the unallocated difference to $109 is $36.67 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None—no outcome changed | — | — | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Product renewal | 0.30 judgment | $149.24 derived |
| W2 | Regional franchise | 0.40 judgment | $108.54 derived |
| W3 | Brand commoditization | 0.25 judgment | $48.40 derived |
| W4 | Formal retrenchment | 0.05 judgment | $0.00 derived |
| **Total** | **Probability-weighted value** | **1.00** | **$100.29 derived** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| None adopted | — | No change | No change |