# Refutation tables

Sources retrieved December 16, 2026. The preceding stories are in `03-refute-futures-before-search.md`. Exact calculation outputs are in the audit, runoff, sensitivity, schedule-delta and consensus CSVs, and the rechecked outcome array is in `03-refute-outcomes-check.json`.

| ID | Type | Finding and source | Disposition | Weighted effect per share |
|---|---|---|---|---:|
| F1 | Calculation error | P1 treats the benchmark as already blended inside the 2027 asset-yield term, then weights that term a second time, as reproduced by `03-refute-recompute.ps1`. | Confirmed, applied | +$0.00 |
| F2 | Assumption | The earlier possibilities missed a voluntary solvent portfolio runoff and return of capital, a mechanism executed in 2026 by [ARI, Definitive Proxy](https://www.sec.gov/Archives/edgar/data/1467760/000119312526363807/d119099ddefm14a.htm) and [Liquidating Trust, November 12 release](https://www.sec.gov/Archives/edgar/data/1467760/000119312526458415/d896886dex991.htm). | Confirmed, applied | +$0.67 |
| F3 | Assumption | A separate dominant-lender outcome is unsupported by the [PGIM December 4 transaction](https://www.pgim.com/us/en/institutional/about/newsroom/press-releases/pgim-provides-464pt8m-in-financing-for-multifamily-portfolio-across-seven-us-markets), which demonstrates present competition rather than exclusivity or franchise loss. | Rejected | — |
| F4 | Assumption | The objection that the full-cycle fade presumes an unexplained margin recovery is unsupported by the cost and liability rolls, traced to [Ladder Q3 10-Q, Notes 3–6](https://www.sec.gov/Archives/edgar/data/1577670/000157767026000055/ladr-20260930.htm). | Rejected | — |
| F5 | Assumption | A weak recent quarter and slow deployment leave annual volume uncertain, but do not set a binding cap on P1 originations in [Ladder Q3 10-Q and October investor presentation](https://s2.q4cdn.com/455099226/files/content_files/Ladder-Capital-Investor-Presentation-2026-10-27.pdf#page=13). | Rejected | — |
| F6 | Outside discrepancy | [MarketScreener, data aggregator, projected income statement](https://www.marketscreener.com/quote/stock/LADDER-CAPITAL-CORP-15724814/finances/) uses the historical net-interest sales presentation, so gross model revenue must be aligned for the comparison. | Confirmed, applied to diagnostics | +$0.00 |
| F7 | Outside discrepancy | [KBW, sell-side as reported by Investing.com](https://au.investing.com/news/stock-market-news/keefe-bruyette-cuts-ladder-capital-stock-price-target-on-deployment-timing-93CH-4765806) identifies slower deployment and conduit upside, with insufficient primary evidence for a new case or altered inputs. | Rejected | — |
| F8 | Outside discrepancy | [S&P Global/TipRanks through StockAnalysis, aggregated one-year price targets](https://stockanalysis.com/stocks/ladr/forecast/) lack comparable forecast cash flows, share assumptions and discount rates. | Rejected | — |
| F9 | Outside discrepancy | [SignalEdge, secondary estimates and model](https://signaledge.tech/stocks/ladr/analysts) reports substantially higher 2028 revenue than MarketScreener and lacks a public basis bridge for the estimate. | Rejected | — |

| Finding | ID | Probability before → after | Per-share value before → after |
|---|---|---|---|
| F1 | A | 0.60 → 0.60 | $0.00 → $0.00 |
| F1 | B | 0.15 → 0.15 | $0.00 → $0.00 |
| F1 | C | 0.20 → 0.20 | $0.00 → $0.00 |
| F2 | A | 0.60 → 0.50 | $0.00 → $0.00 |
| F2 | E | 0.00 → 0.10 | — → $6.72 |
