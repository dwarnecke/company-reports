# HONA compare stage

No outside discrepancy is adopted. The corrected outcome values and probabilities remain unchanged, and the probability-weighted scenario value remains **$145.45 per share**.

Outside consensus is more optimistic than O2 for periods 1 and 2, but the disagreement concerns future revenue and margins rather than a filing error. Primary evidence supports stronger 2027 output as possible—not sufficiently certain to replace the existing outcome distribution. Several external fair-value services also use stale pre-spin debt, basic rather than diluted shares, adjusted earnings, or undisclosed cash-flow definitions; none supplies evidence that corrects the model.

Calculations are reproduced in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/HONA/HONA-20261110T211346Z-79b6/workings/05-compare-consensus-bridge.ps1). Values are USD millions except ratios and per-share amounts.

## Outside-source coverage and quality

Sources were ranked as follows:

1. **Primary company and regulatory evidence:** SEC filings, issuer releases, presentations and official event materials. These decide factual disputes and model changes.
2. **Sell-side work:** potentially useful for identifying questions, but the full Jefferies, BMO, JPMorgan, RBC and other reports were unavailable. Only summaries, ratings and conference questions could be reviewed.
3. **Consensus aggregators:** S&P Global data reproduced by Simply Wall St and Zacks estimates. Useful for dated diagnostics, but accounting and adjustment conventions are incompletely disclosed.
4. **Licensed quantitative and automated valuation services:** Morningstar quantitative data through Market Matters, StockHub, Fair Value Calculator, QDD and ATLAS. Their output quality depends on whether the underlying spin balance sheet and cash-flow definition were updated.
5. **Blogs, AI summaries and forums:** treated only as leads.

The current Morningstar HONA analyst report was paywalled/inaccessible. Its public page identifies a DCF method and wide-moat conclusion but does not expose the HONA-specific discount rate, explicit forecast, terminal return or current analyst fair value. This is a coverage gap, not evidence for a model change. [Morningstar, “Honeywell Aerospace Earnings: Supply Chain Trouble Obscures Long Term Outlook,” October 29, 2026](https://www.morningstar.com/company-reports/1505572-honeywell-aerospace-earnings-supply-chain-trouble-obscures-long-term-outlook-shares-undervalued) (retrieved November 10, 2026, 19:34 CST).

## Consensus comparison

The most complete accessible consensus series is S&P Global’s data reproduced by Simply Wall St:

| Fiscal year | Revenue | Net income/“earnings” | Analysts |
|---|---:|---:|---:|
| 2026 | 18,449 | 2,345 | 16 |
| 2027 | 19,774 | 2,772 | 15 |
| 2028 | 21,291 | 3,170 | 14 |

The source labels the income measure “earnings” and warns that its data is normalized, so it is treated as an imperfect GAAP-net-income proxy. [Simply Wall St/S&P Global, HONA future estimates, lines 144–150 and data-source description lines 196–225](https://simplywall.st/stocks/us/capital-goods/nasdaq-hona/honeywell-aerospace/future) (updated November 8 and retrieved November 10, 2026, 19:34 CST).

The estimates were re-based by calendar days:

\[
P1=\frac{51}{365}(FY2026)+\frac{314}{365}(FY2027)
\]

\[
P2=\frac{51}{366}(FY2027)+\frac{315}{366}(FY2028)
\]

EPS is derived from the re-based income divided by the run’s 317.7 million diluted shares. It is not the aggregator’s reported EPS.

The probability-weighted model series includes O4 at its unconditional 2% probability. Because O4 is valued on a restructuring receipt rather than an operating statement, it contributes zero revenue and net income to that series. Conditional on the 98% operating outcomes, P1 revenue/net income would instead be $19,002/$2,410 million and P2 would be $20,124/$2,715 million.

### Gap against O2

Consensus net income exceeds O2 by $285 million in P1 and $381 million in P2.

No quantifiable basis adjustment is available. The model includes acquisition amortization, SBC, environmental expense, transaction expense, trademark payments and pension income, while the consensus source does not disclose which of these analysts adjust. A zero basis amount is used only to make the arithmetic add; any actual basis difference is embedded in the margin residual.

Scale is:

\[
(\text{Consensus revenue}-\text{O2 revenue})\times\text{O2 net margin}
\]

O2 net margins are 12.8218% in P1 and 13.6650% in P2.

- P1 scale explains $84 million of the $285 million gap; the remaining $201 million is margin and any undisclosed basis difference.
- P2 scale explains $147 million of the $381 million gap; the remaining $234 million is margin and any undisclosed basis difference.

This is consistent with the nature of the outside disagreement: consensus assumes both faster sales conversion and better earnings conversion than O2. It does not identify a historical accounting or arithmetic error.

Zacks provides a separate adjusted-EPS consensus—$7.89 for FY2026 and $8.96 for FY2027—and revenue of $18.50 billion/$19.91 billion, based on four estimates. EPS estimates fell from $8.44/$9.59 sixty days earlier. Because Zacks does not provide corresponding net income or a complete FY2028 series, it cannot supply the required P1/P2 GAAP bridge. [Zacks, HONA detailed estimates, sales lines 503–516, earnings lines 517–531 and revisions lines 556–578](https://stage.zacks.com/stock/quote/HONA/detailed-earning-estimates) (retrieved November 10, 2026, 19:34 CST).

## Primary-evidence test of the consensus disagreement

The latest primary evidence supports both sides of the distribution:

- Q3 revenue grew only 2%, constrained by castings, forgings, bearings and complex machining; aftermarket revenue grew 2% despite 12% order growth. [Honeywell Aerospace, Q3 earnings release](https://investor.honeywellaerospace.com/news-releases/news-release-details/honeywell-aerospace-reports-third-quarter-results-updates-2026) (results and end-market tables; retrieved November 10, 2026, 19:34 CST).
- The 10-Q says supplier execution, skilled labor, capacity, sub-tier supply and quality can continue limiting recovery, while alternate sources require engineering, qualification and customer approval. [Q3 10-Q, MD&A and supply-chain risk](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) (retrieved November 10, 2026, 19:34 CST).
- At the November 10 Baird conference, management said approximately 70 suppliers were critical or constrained and about 10 were directly metering growth. Management expected 2027 to look different as supplier output improved, but did not issue quantified 2027 revenue or EPS guidance. [Official HONA event listing](https://investor.honeywellaerospace.com/); [Baird conference transcript](https://stockanalysis.com/stocks/hona/transcripts/792234-baird-2026-global-industrial-conference/) (retrieved November 10, 2026, 19:34 CST).
- Management called a mid-23% adjusted margin a reasonable entry point for 2027 and expected volume, productivity and OE repricing to help. O2 P1 already models 23.16%; O1 models 23.80%.

Thus the consensus path is plausible inside O1/O2, but primary evidence does not support replacing the 30%/53% allocation or adopting consensus as the representative O2 path.

## Outside valuation diagnostics

### Morningstar quantitative valuation

Market Matters reproduces Morningstar’s November 4 quantitative fair value of $206.80, a wide-moat classification, 317.031836 million shares and FY2027 consensus revenue/profit of $20.015 billion/$2.744 billion. The method is a statistical model of Morningstar analyst ratings; its company-specific discount rate, cash-flow bridge and terminal assumptions are unavailable. [Market Matters/Morningstar, key data lines 142–204 and quantitative valuation lines 208–249](https://marketmatters.com.au/company/honeywell-aerospace-inc-hona-us/) (retrieved November 10, 2026, 19:34 CST).

The share count is filed basic shares, not diluted shares. Changing only the run’s denominator to that figure raises the weighted model value by $0.31, far short of explaining the outside-method difference. The remaining bridge cannot be reproduced.

### StockHub

StockHub’s October 16 base DCF was $58.80 per share, using 5.4% growth in years 1–5, a 9.0% discount rate, 2.5% terminal growth and a ten-year horizon. It used $17.92 billion of TTM revenue, preceding the Q3 filing. [StockHub, valuation assumptions lines 13–31 and financial inputs lines 76–90](https://stockhubweb.com/stocks/HONA) (retrieved November 10, 2026, 19:34 CST).

Convention-only diagnostics using the run’s cash flows are:

- 9.39% to 9.0% discount rate: **+$8.89 per share**.
- Ten-year explicit horizon: **$0.00**, because both methods use ten years.
- A uniform 2.5% terminal growth rate: **+$0.86**.

Those changes produce $154.34 and $146.31, respectively—not StockHub’s value. Its much lower result must therefore arise principally from an undisclosed cash-flow starting point, margin/reinvestment treatment, debt treatment or share basis. None can be adopted.

### Fair Value Calculator

Fair Value Calculator reports $168.21 from a blend of 24 models. It discloses a common 9.2% discount rate and, for its reverse-DCF illustration, a ten-year fade to 2% perpetual growth. [Fair Value Calculator, HONA valuation and methods](https://www.fairvalue-calculator.com/stock/HONA) (lines 30–88 and 460–508; retrieved November 10, 2026, 19:34 CST).

Changing only the model conventions gives:

- Discount rate from 9.39% to 9.2%: **+$4.20**.
- Uniform terminal growth of 2.0%: **−$5.00**.
- Ten-year explicit horizon: **$0.00**.

The service also reports only $58 million of net debt based on FY2025 data. HONA’s September 2026 filing reports $15.856 billion of debt and $1.558 billion of cash, or approximately **$14.298 billion net debt**. The outside balance sheet therefore predates the spin financing and cannot support a valuation correction. [Q3 10-Q, balance sheet p.6 and Note 9](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).

### Other external values

- ATLAS states that it blends a DCF with peer multiples but does not disclose the HONA cash-flow, rate, debt or terminal assumptions needed for a bridge.
- Morningstar’s analyst DCF is inaccessible; its generic methodology alone cannot be converted into HONA-specific conventions.
- Automated multi-model outputs and price targets are not used in the DCF.
- Sell-side targets were excluded entirely. Their changes were used only to identify supply recovery, past-due backlog, investment and margin conversion as disputed topics.

## New and revisited outside topics

The November 10 Baird discussion adds detail but not a new outcome mechanism:

- About 10 suppliers appear to be directly constraining current growth, within roughly 70 critical/constrained suppliers.
- Management reiterated the 6%–8% framework and identified mid-23% margins as a 2027 starting point.
- OE contract repricing begins contributing in 2027.
- Management said business-aviation flight hours generate approximately ten times the HONA revenue of an air-transport flight hour and forecast stronger fractional-aircraft growth. Public filings do not disclose the revenue base, contribution margin or contractual duration needed to model that claim separately.
- Management described approximately $90 billion of lifetime-value wins over four years and a new product selected on five platforms with more than $10 billion of wins, ramping near the decade’s end. Lifetime value is not backlog or signed period revenue, and certification, production and profitability remain unresolved.

These statements support the existing O1/O2 mechanisms but do not settle supplier execution, customer qualification, investment cost or cash conversion. No probability changes are made.

No new binding distribution agreement, default-placement arrangement, material acquisition, customer termination, regulatory action or credit event was found that requires a new outcome.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **S&P Global consensus through Simply Wall St—data aggregator, medium quality.** Re-based consensus exceeds O2 revenue/net income by $658M/$285M in P1 and $1,075M/$381M in P2. Primary evidence supports possible 2027 improvement but gives no quantified 2027 guidance and continues to show supplier constraints. | Unresolved | No | O2 and weighted effect **cannot be computed** without P3–P10 consensus cash flow, reinvestment and financing; O1/O3/O4 not directly affected |
| C2 | Outside discrepancy | **Zacks consensus—data aggregator, medium quality.** FY2026/FY2027 adjusted EPS is $7.89/$8.96, with material downward revisions, but Zacks does not disclose comparable net income, adjustment items or FY2028 estimates. | Unresolved | No | All outcomes and weighted effect **cannot be computed because accounting basis and later-period cash flows are missing** |
| C3 | Outside discrepancy | **Fair Value Calculator—automated multi-model service, low quality for this task.** It reports $58M net debt, while the Q3 filing shows approximately $14.298B. Its balance sheet is pre-spin and cannot support its $168.21 valuation as a comparable model. | Rejected | No | O1/O2/O3/O4 and weighted model effect **$0.00**; correcting the outside value is not computable |
| C4 | Outside discrepancy | **Market Matters/Morningstar quantitative—licensed aggregator, medium quality.** It uses 317.031836M issued/basic shares versus the run’s 317.7M diluted count. The 10-Q supports both figures but the policy requires diluted shares. | Rejected | No | If adopted diagnostically: O1 **+$0.4437**, O2 **+$0.3017**, O3 **+$0.0902**, O4 **+$0.0008**, weighted **+$0.3065**; applied effect $0.00 |
| C5 | Outside discrepancy | **Market Matters/Morningstar quantitative—licensed aggregator.** It reports FY2025 “profit” of $1.780B versus filed attributable net income of $2.687B. The outside basis is not disclosed, so the measures are not aligned. | Rejected | No | O1/O2/O3/O4 and weighted **$0.00** |
| C6 | Outside discrepancy | **StockHub—automated DCF, low quality.** Its $58.80 base uses stale $17.92B TTM revenue and an undisclosed cash-flow/debt basis. Its disclosed 9.0% rate and 2.5% terminal growth do not reproduce the outside value when applied to this run. | Rejected | No | Rate-only diagnostic: O1 +$13.86, O2 +$8.41, O3 +$1.82, O4 +$0.0001, weighted **+$8.89**. Growth-only: O1 −$4.72, O2 +$2.98, O3 +$4.61, O4 $0.00, weighted **+$0.86**. Applied effect $0.00 |
| C7 | Outside discrepancy | **Yahoo Finance/market-data aggregator, low quality for spin-period EPS.** It shows TTM net income of $2.03B but diluted EPS of $3.53; dividing the filed TTM income by 317.7M gives about $6.38. The aggregator appears to splice incomplete pre-spin per-share history. | Rejected | No | O1/O2/O3/O4 and weighted **$0.00** |
| C8 | Outside discrepancy | **Jefferies summary via TipRanks—sell-side summary, full report inaccessible.** It emphasizes more than $2B of past-due work, front-loaded R&D/supply investment and generational wins. Those mechanisms were already assigned to O1/O2/O3 and modeled through capex, working capital and margin paths. | Rejected as a new model discrepancy | No | O1/O2/O3/O4 and weighted **$0.00** |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-10 | S&P consensus, calendar re-based | **19,588.863** | **2,712.337** | **$8.537** |
| P1 ending 2027-11-10 | Probability-weighted model, O4 operating statement set to zero | 18,622.423 | 2,361.846 | $7.434 |
| P1 ending 2027-11-10 | O2 — highest-probability outcome | 18,931.360 | 2,427.336 | $7.640 |
| P2 ending 2028-11-10 | S&P consensus, calendar re-based | **21,079.615** | **3,114.541** | **$9.803** |
| P2 ending 2028-11-10 | Probability-weighted model, O4 operating statement set to zero | 19,721.584 | 2,661.053 | $8.376 |
| P2 ending 2028-11-10 | O2 — highest-probability outcome | 20,004.990 | 2,733.676 | $8.605 |

## Gaps

| Period | Net income gap: consensus − O2 | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **+285.001** | **0 calculational placeholder; not computable from consensus disclosures** | **+84.304**, using O2’s 12.8218% net margin | **+200.697 residual**, including any undisclosed basis difference |
| P2 | **+380.865** | **0 calculational placeholder; not computable from consensus disclosures** | **+146.847**, using O2’s 13.6650% net margin | **+234.018 residual**, including any undisclosed basis difference |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Ten suppliers directly metering output within about 70 critical/constrained suppliers | O1/O2/O3 | **New specificity from Baird; core supplier mechanism already weighed.** The 10-Q confirms the affected commodities and qualification delays. | Faster measurable throughput supports O1; expensive partial recovery O2; persistent customer damage O3. No quantified probability change supported. |
| Mid-23% margin starting point for 2027 | O1/O2 | **New management statement; model already spans it.** O2 P1 is 23.16%, O1 23.80%. | No operating-path change. |
| OE contract repricing beginning in 2027 | O1/O2 | **Already weighed; Baird reiterates it.** No contract-level price or expiry schedule is disclosed. | Successful price-cost recovery supports O1; delayed or concessionary renewal supports O2. |
| More than $2B of past-due work and front-loaded supplier/R&D investment | O1/O2/O3 | **Already weighed; emphasized by Jefferies.** | Improves O1 revenue if converted; raises O2 reinvestment and margin cost; persistent failure can contribute to O3. |
| Business-aviation revenue per flight hour and fractional-aircraft growth | O1/O2 | **Missing from the prior outside-topic table.** Management says revenue per business-aviation flight hour is about 10× air transport and expects stronger fractional growth, but segment revenue/margin exposure is absent. | Could raise aftermarket growth and mix in O1/O2; not computable without fleet, flight-hour and contribution-margin data. |
| $90B four-year lifetime wins; more than $10B across five new-product platforms | O1/O2 | **Prior table included $20B YTD wins; broader totals and five-platform claim are new.** These are lifetime values, not backlog or period revenue. | Supports late-period O1/O2 demand; certification, production cost and profitability prevent adoption as forecast revenue. |
| Tempe $500M facility and Department of War capacity framework | O1/O2 | **Already weighed and modeled.** The filed Tempe exhibit gives late-2028 opening and $15B of Control Systems wins. | Adds capacity in O1 but raises capex/start-up risk in O2. |
| Wide-moat, razor-and-blade aftermarket thesis | O1/O2/O3 | **Morningstar topic; primary evidence already weighed.** Certified installed systems support service demand, but OE/aftermarket unit margins are not disclosed. | Supports structural terminal returns in O1/O2; service failure or design-out remains O3’s erosion mechanism. |
| Lower E&PS margins than other businesses | O2/O3 | **Morningstar bear topic; already weighed.** Filed segment history shows E&PS margin volatility. | Persistent underperformance lowers O2 margin; program loss or displacement supports O3. |
| Negative equity and weak debt coverage | O4, condition in O1–O3 | **Aggregator topic already weighed against filed liquidity.** Debt is high, but $4B revolvers, no financial covenants and no present going-concern warning remain contrary evidence. | Only a qualifying credit event enters O4; current data do not change its 2% probability. |
| New partnership, distribution or default-placement agreement | None | **Absent.** No new binding agreement of this kind was found. | No effect. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect on weighted model | Not recomputable |
|---|---|---:|---|
| StockHub base DCF | Discount rate 9.39% → 9.0% | **+$8.89** | Starting owner cash, margins, debt treatment and shares |
| StockHub base DCF | Explicit horizon remains 10 years | **$0.00** | None for horizon |
| StockHub base DCF | O1/O2/O3 terminal growth → uniform 2.5% | **+$0.86** | StockHub terminal reinvestment and return on new capital |
| Fair Value Calculator disclosed common rate | Discount rate 9.39% → 9.2% | **+$4.20** | Its $168.21 blended value uses 24 models, not one reproducible DCF |
| Fair Value Calculator DCF convention | O1/O2/O3 terminal growth → uniform 2.0% | **−$5.00** | Starting FCF, terminal return and model-family weights |
| Fair Value Calculator DCF convention | Ten-year horizon | **$0.00** | Its non-DCF model components |
| Morningstar quantitative via Market Matters | Diluted shares 317.7M → issued/basic shares 317.031836M | **+$0.31** | Discount rate, cash-flow basis, horizon, terminal return and statistical-model coefficients |
| Morningstar analyst DCF | No HONA-specific convention available | — | Current analyst fair value, discount rate, explicit horizon, moat life and terminal return |
| ATLAS blended DCF/multiples | Method named but inputs absent | — | Cash flow, weights, discount rate, debt, horizon and terminal assumptions |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Installed-base unlock | 0.30 | **$210.53** |
| O2 | Costly capacity | 0.53 | **$143.15** |
| O3 | Franchise erosion | 0.15 | **$42.78** |
| O4 | Restructuring | 0.02 | **$0.40** |
| **Probability-weighted scenario value** |  | **1.00** | **$145.45** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| No outside discrepancy adopted | — | **No change** | **No change** |