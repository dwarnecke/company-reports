# Refutation findings and final tables

Sources were retrieved December 11, 2026. Effects are on unrounded probability-weighted USD per share and rounded here to five decimals.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The secured refinancing was charged late and the note refinancing used 365 days in a 366-day period. [Arrowhead Nov. 4 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/879407/000087940726000063/arwr-20261104.htm) · [FY26 10-K, Note 16](https://www.sec.gov/Archives/edgar/data/879407/000087940726000078/arwr-20260930.htm) | Confirmed | +$0.00188 |
| F2 | Calculation error | The perpetuity escalated interest on debt held flat by the borrowing schedule. [Model, Debt and terminal bridge](../02-model.md) | Confirmed | $0.00000 |
| F3 | Calculation error | The terminal bridge discarded finite federal tax savings on modeled balances remaining in B, R and L. [FY26 10-K, Note 13](https://www.sec.gov/Archives/edgar/data/879407/000087940726000078/arwr-20260930.htm) · [26 USC §172](https://uscode.house.gov/us/usc/119-120/t26/s172/) | Confirmed | $0.00000 |
| F4 | Calculation error | The pre-fade run omitted deferred revenue from the working-capital ratio lock. [Original model script](02-model-dcf.ps1) | Confirmed | $0.00000 |
| F5 | Assumption | Visirna's $6.8m of bank debt was included in operating liabilities. [FY26 10-K, F-5 and Note 15](https://www.sec.gov/Archives/edgar/data/879407/000087940726000078/arwr-20260930.htm) | Partly confirmed | −$0.00033 |
| F6 | Assumption | The opening capital bridge omitted the December CEO performance-award settlement and associated withholding. [SEC Form 4, Dec. 9, Table I and footnotes](https://www.sec.gov/Archives/edgar/data/879407/000142302926000003/xslF345X06/wk-form4_1796865193.xml) · [FY26 10-K, Note 10](https://www.sec.gov/Archives/edgar/data/879407/000087940726000078/arwr-20260930.htm) | Confirmed | −$0.03591 |
| F7 | Assumption | The operating asset roll included the separately reported $7.5m carrying value of an equity-method investment. [FY26 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/879407/000087940726000078/arwr-20260930.htm) | Confirmed | $0.00000 |
| F8 | Calculation error | Receivables and contract assets were calculated on $70m and $22m of already collected Novartis consideration. [FY26 10-K, Note 3, F-20–F-22](https://www.sec.gov/Archives/edgar/data/879407/000087940726000078/arwr-20260930.htm) | Confirmed | +$0.00571 |
| F9 | Assumption | The proposed merger of access branches would discard a persistent payer preference supported by observed access restrictions and Ionis's launch. [UHC commercial policy, pp. 2–3](https://www.uhcprovider.com/content/dam/provider/docs/public/prior-auth/drugs-pharmacy/commercial/r-z/PA-Med-Nec-Tryngolza.pdf) · [Ionis Q3 results, guidance table](https://www.sec.gov/Archives/edgar/data/874015/000114036126042598/ef20085128_ex99-1.htm) | Rejected | — |
| F10 | Assumption | The case for a class-wide moat and above-cost terminal return fails against the approved substitute and finite protection. [FDA orphan listing](https://www.accessdata.fda.gov/scripts/opdlisting/oopd/detailedIndex.cfm?cfgridkey=690119) · [FDA Ionis label, §§1–2](https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/218614s004lbl.pdf) | Rejected | — |
| F11 | Outside discrepancy | Zacks SCR's issuer-compensated analyst report shows a $105 pipeline DCF and higher near-term R&D with insufficient disclosure to identify a comparable value or prove a spending change. [Zacks SCR, Nov. 18, pp. 1, 5–6, 8](https://s27.q4cdn.com/906368049/files/News/2026/Zacks_SCR_Research_11182026_ARWR_Bautz.pdf) · [Arrowhead call, pp. 17–21](https://ir.arrowheadpharma.com/static-files/6d7774b7-bfa2-485b-93db-6919c11fb134) | Rejected | — |
| F12 | Outside discrepancy | Zacks SCR's issuer-compensated analyst report uses basic shares and its summary misstates September-quarter revenue relative to filed figures. [Zacks SCR, pp. 1 and 6](https://s27.q4cdn.com/906368049/files/News/2026/Zacks_SCR_Research_11182026_ARWR_Bautz.pdf) · [Arrowhead 10-K and 10-Q, statements of operations](https://www.sec.gov/Archives/edgar/data/879407/000087940726000078/arwr-20260930.htm) | Rejected | — |
| F13 | Outside discrepancy | MarketScreener and Stock Analysis, data aggregators, retain the September forecast labels after Arrowhead changed fiscal year-end to December. [MarketScreener, forecast tables](https://www.marketscreener.com/quote/stock/ARROWHEAD-PHARMACEUTICALS-26864651/finances/) · [Stock Analysis, forecast table](https://stockanalysis.com/stocks/arwr/forecast/) · [Arrowhead Nov. 12 8-K, Ex. 99.1](https://www.sec.gov/Archives/edgar/data/879407/000087940726000077/arwr-202611128kex991.htm) | Confirmed | $0.00000 |
| F14 | Outside discrepancy | MarketScreener's aggregated revenue and earnings imply a faster early recovery without matched analyst assumptions or public paid-volume evidence. [MarketScreener, annual and quarterly forecasts](https://www.marketscreener.com/quote/stock/ARROWHEAD-PHARMACEUTICALS-26864651/finances/) · [Arrowhead call, pp. 17–21](https://ir.arrowheadpharma.com/static-files/6d7774b7-bfa2-485b-93db-6919c11fb134) | Rejected | — |
| F15 | Outside discrepancy | H.C. Wainwright's obesity upside, relayed by AI-assisted Investing.com coverage, lacks pivotal or licensed economics for an additional launch path. [Investing.com, Dec. 8](https://www.investing.com/news/analyst-ratings/hc-wainwright-reiterates-buy-on-arrowhead-pharma-stock-at-120-target-93CH-5073589) · [Arrowhead, Dec. 3 interim report](https://arrowheadpharma.com/en-us/newsroom/arrowhead-pharmaceuticals-presents-interim-clinical-data-aro) | Rejected | — |
| F16 | Outside discrepancy | S&P Global's one-year target aggregate, distributed by Stock Analysis, has undisclosed model inputs and a different time basis. [Stock Analysis, Price Target and Data Sources](https://stockanalysis.com/stocks/arwr/forecast/) | Rejected | — |
| F17 | Outside discrepancy | The near-term scenarios in Merlintrader's self-published research already map to access, label, patent and funding events in the outcome tree. [Merlintrader, §§1, 9–13](https://www.merlintrader.com/arrowhead-pharmaceuticals-stock-hub/) | Rejected | — |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| A | $15.51 | $15.45 |
| B | $0.00 (−$4.57) | $0.00 (−$3.59) |
| C | $49.08 | $49.09 |
| R | $0.00 (−$5.52) | $0.00 (−$5.08) |
| L | $0.00 (−$5.47) | $0.00 (−$4.56) |
| D | $0.00 (−$2.70) | $0.00 (−$2.71) |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Consensus, rebased | 301.79 | −747.87 | −4.98 |
| P1 | Weighted model | 185.08 | −751.84 | −5.01 |
| P1 | Competitive Access | 196.84 | −776.09 | −5.17 |
| P2 | Consensus, rebased estimate | 681.74 | −382.68 | −2.55 |
| P2 | Weighted model | 284.12 | −568.35 | −3.78 |
| P2 | Competitive Access | 340.25 | −599.91 | −3.99 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +28.2168 | Not computable, partner and non-operating adjustments unavailable | −413.7761 | Not computable separately, basis + margin = +441.9929 |
| P2 | +217.2274 | Not computable, partner and non-operating adjustments unavailable | −602.1014 | Not computable separately, basis + margin = +819.3288 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 18.50 | 13.04 | 15.02 | 17.38 |
| B | 0.00 | 0.00 | 0.00 | 0.00 |
| C | 60.34 | 40.37 | 48.36 | 54.78 |
| R | 0.00 | 0.00 | 0.00 | 0.00 |
| L | 0.00 | 0.00 | 0.00 | 0.00 |
| D | 0.00 | 0.00 | 0.00 | 0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Competitive Access | 0.50 | 15.45 |
| B | Persistent Step Therapy | 0.25 | 0.00 |
| C | Cardiovascular Expansion | 0.07 | 49.09 |
| R | Label Setback | 0.10 | 0.00 |
| L | Patent Impairment | 0.05 | 0.00 |
| D | Financial Restructuring | 0.03 | 0.00 |

Weighted fair value **$11.16 per share**. Printed inputs yield $11.1613 and the full-precision model yields $11.1634789351.

