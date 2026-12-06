## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Period 1 operating income applied the sales splice before replacing the same Q4 earnings contribution. [Original DCF](02-model-dcf.ps1), [Walmart Q3 FY27 guidance](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000168/earningspresentationfy27.htm) | Confirmed, applied | +$0.02 |
| F2 | Assumption | The evidence for seller adoption, rival delivery, supplier remedies and refinancing does not warrant merging the outcomes or changing their probabilities. [Walmart Q3 FY27 release](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000168/earningsreleasefy27q3.htm), [Kroger Q3 FY26 release](https://www.thekrogerco.com/ir-feed-item/kroger-reports-third-quarter-2026-results-and-updates-guidance-for-2026/), [FTC PepsiCo dismissal](https://www.ftc.gov/news-events/news/press-releases/2025/05/ftc-dismisses-lawsuit-against-pepsico) | Rejected | $0.00 |
| F3 | Assumption | Costco's broader capital denominator lowers the cited comparison yet still supports the scale of the terminal return assumptions. [Costco FY26 10-K](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm) | Rejected | $0.00 |
| F4 | Assumption | The audit produced no primary evidence that requires changing period-5 or period-10 scale, mature reinvestment or available excess assets. [Research size estimates](01-research-outcomes.md), [Walmart Q3 FY27 10-Q](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000174/wmt-20261031.htm) | Rejected | $0.00 |
| F5 | Assumption | Mexico's enacted deduction rules are real but the parent has yet to quantify an effect on cash taxes that would justify an override. [Mexico DOF decree](https://sidof.segob.gob.mx/notas/5803758), [Walmart Q3 FY27 10-Q](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000174/wmt-20261031.htm) | Rejected | $0.00 |
| F6 | Outside discrepancy | MarketScreener's public aggregator forecasts imply higher P2 revenue and net income but disclose insufficient basis detail to replace the model's drivers. [MarketScreener financials](https://www.marketscreener.com/quote/stock/WALMART-INC-4841/finances/) | Rejected | $0.00 |
| F7 | Outside discrepancy | Morningstar's independent analyst coverage implies a higher long-run margin than A, an operating outcome already represented by B. [Morningstar Nov. 25 note](https://www.morningstar.com/stocks/walmart-earnings-review-grocery-share-gains-and-e-commerce-drive-solid-quarter) | Rejected | $0.00 |
| F8 | Outside discrepancy | Moschovakis Capital's independent commentary assumes a lower capex rate than Walmart's latest guide and uses a multiple-based return measure. [Moschovakis report pp. 3–5](https://moschovakiscapital.com/wp-content/uploads/2026/11/WMT_research.pdf#page=5), [Walmart guidance](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000168/earningspresentationfy27.htm) | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A Store Network | $42.83 | $42.85 |
| B Commerce Platform | $53.98 | $54.00 |
| C Delivery Parity | $32.34 | $32.36 |
| D Supplier Terms Reset | $32.97 | $32.99 |
| E Liquidity Restructuring | $0.00 | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, Dec. 4, 2027 | Consensus rebased | 779.72 | 24.84 | $3.13 |
| P1 | Probability-weighted going-concern model | 779.00 | 24.60 | $3.10 |
| P1 | Most likely, A | 779.00 | 24.60 | $3.10 |
| P2, Dec. 4, 2028 | Consensus rebased | 816.04 | 27.67 | $3.49 |
| P2 | Probability-weighted going-concern model | 809.97 | 26.35 | $3.32 |
| P2 | Most likely, A | 810.47 | 26.52 | $3.34 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +0.236 | Not computable | +0.023 | Not separately computable. Basis + margin = +0.213. |
| P2 | +1.149 | Not computable | +0.182 | Not separately computable. Basis + margin = +0.967. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $50.45 | $37.21 | $37.07 | $41.98 |
| B | $64.28 | $46.43 | $47.00 | $50.12 |
| C | $37.64 | $28.39 | $27.26 | $31.88 |
| D | $38.31 | $28.94 | $27.48 | $31.86 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Store Network | 0.55 | $42.85 |
| B | Commerce Platform | 0.25 | $54.00 |
| C | Delivery Parity | 0.15 | $32.36 |
| D | Supplier Terms Reset | 0.04 | $32.99 |
| E | Liquidity Restructuring | 0.01 | $0.00 |

Weighted fair value **$43.24 per share**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.55 → 0.55 | $42.83 → $42.85 |
| F1 | B | 0.25 → 0.25 | $53.98 → $54.00 |
| F1 | C | 0.15 → 0.15 | $32.34 → $32.36 |
| F1 | D | 0.04 → 0.04 | $32.97 → $32.99 |
