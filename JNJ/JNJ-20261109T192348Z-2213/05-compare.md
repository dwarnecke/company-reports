# JNJ comparison

One outside discrepancy is confirmed and applied: the refute model omitted J&J’s remaining opioid-settlement payments. Adding the approximately `$900 million` obligation lowers the probability-weighted scenario value from **$130.22 to $129.99 per share**. Outcome definitions and probabilities remain unchanged.

Valuation date: **2026-11-09**. Security: **Johnson & Johnson common stock, par value $1.00, NYSE: JNJ**. Constants retained from the corrected model: `r = 9.27%`, diluted shares `2,446.310266 million`, excess assets `$6,052 million`, and `L = 37.169519%`. All financial schedules are USD millions except per-share values.

`[F]` means sourced fact, `[D]` derived amount, and `[J]` judgment. Sources were retrieved or rechecked on **2026-11-09 at approximately 14:50 CST**. Outside price targets and the market quotation were excluded from the DCF.

## Outside-source coverage and quality

| Rank | Source | Quality and date alignment | Relevant evidence and limitation |
|---:|---|---|---|
| 1 | [J&J Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm) and [Janssen Settlement Agreement](https://nationalopioidsettlement.com/wp-content/uploads/2022/07/Janssen-agreement-03302022-FINAL2-Exhibit-G-as-of-7.20.22.pdf) | Primary filing and executed legal agreement; current to the valuation date | The 10-Q, MD&A “Liquidity and capital resources,” p. 51, discloses about `$0.9bn` of remaining opioid payments. Settlement Exhibit M, pp. M-1–M-2, schedules remaining annual payments through June 2031 but allows offsets and adjustments. |
| 2 | [Morningstar, “Johnson & Johnson Earnings: Steady Growth and Good Near-Term Visibility”](https://www.morningstar.com/stocks/johnson-johnson-earnings-steady-growth-good-near-term-visibility) and [“Why This Popular Core Stock Is a Sell”](https://www.morningstar.com/stocks/why-this-popular-core-stock-is-sell) | Analyst research; higher-quality secondary source, dated July 15 and April 23, 2026 | Public material states a `$190` fair value, wide moat, an estimated `7.2%` cost of capital, and mid-teens or better ROIC. The full valuation model is inaccessible and predates the July talc agreement and Q3 filing. |
| 3 | [World Market Atlas, “Johnson & Johnson—Detailed DCF Model,” November 7, 2026](https://world-market-atlas.eu/api/dcf-report?report=jnj-2026-11-07) | Transparent independent research; current and fully inspectable | Ten-year FCFF, `8.5%` WACC, mid-year timing, `2.5%` terminal growth, `13%` terminal ROIC and `$135.57` base value. Pages 15–28 disclose the claims and valuation bridge. Its assumptions remain author judgments. |
| 4 | [Simply Wall St analyst forecasts](https://simplywall.st/stocks/us/pharmaceuticals-biotech/nyse-jnj/johnson-johnson/future) and [StockAnalysis forecast](https://stockanalysis.com/stocks/jnj/forecast/) | Consensus aggregators; current, but underlying analyst models are undisclosed | Simply Wall St supplies FY2026–28 revenue and “earnings” from 18–21 analysts. StockAnalysis identifies S&P Global as its source and independently shows FY2026 revenue of `$101.22bn` and FY2027 revenue of `$107.75bn`. Precise GAAP/adjusted conventions are opaque. |
| 5 | [Fundamentalytics JNJ valuation](https://fundamentalytics.com/stocks/jnj/) | Automated research, updated November 1, 2026 | Approximately `$180` value using `$21.1bn` cash flow “after stock-based pay,” `8.5%` discounting and `2.5%` terminal growth. This cash-flow convention conflicts with the policy’s owner-cash bridge. |
| 6 | [MCH Analysis JNJ research](https://www.mchanalysis.com/research/jnj-research-2026.html) | Low-quality house/automated model despite transparent arithmetic | Five-year FCFF, `8.5%` WACC, `19×` exit multiple and `$210` DCF. It labels stale `$96.4bn` revenue and `$100.2bn` guidance as current, versus actual TTM `$99.335bn` and current guidance midpoint `$101.2bn`. |

No complete, current sell-side report was publicly accessible. Public analyst pages exposed ratings and price targets but not their cash-flow schedules; those price targets were not used.

## Confirmed correction: remaining opioid settlements

World Market Atlas identified `$9.9 billion` of talc and opioid claims, which exposed that the refute model’s working-capital schedule contained talc payments but no opioid payments.

J&J’s Q3 filing states that approximately `$0.9 billion` remains payable for opioid settlements. `[F]` The national agreement’s Exhibit M shows annual payments through June 2031, although its stated maximum payments are subject to credits, offsets, incentives and acceleration. `[F]`

Because the company discloses only the aggregate remaining balance, the correction uses:

| Period | P1 | P2 | P3 | P4 | P5 | P6–P10 | Total |
|---|---:|---:|---:|---:|---:|---:|---:|
| Opioid cash payment | 180 | 180 | 180 | 180 | 180 | 0 | **900** |

The timing is a labeled judgment. `[J]` It preserves the agreement’s annual-payment pattern and J&J’s current aggregate balance without substituting Exhibit M’s pre-adjustment maximums.

Because the liability was previously accrued, these payments do not reduce forecast net income again. They are working-capital/liability run-off in the owner-cash bridge. At `L = 37.169519%`, each `$180 million` payment is funded by:

- Owners: `(1 − L) × $180 = $113.094865 million`. `[D]`
- Net borrowing: `L × $180 = $66.905135 million`. `[D]`

Across the `$900 million`, owners fund `$565.474327 million` before the resulting incremental interest. `[D]`

| Outcome | Refute value | Corrected value | Change |
|---|---:|---:|---:|
| O1 Portfolio Renewal | $179.2405 | **$179.0126** | −$0.2279 |
| O2 Managed Transition | $112.8286 | **$112.6007** | −$0.2279 |
| O3 Erosion Dominates | $68.8614 | **$68.6698** | −$0.1915 |
| O4 Liability Constraint | $92.0377 | **$91.8121** | −$0.2256 |
| O5 Financial Distress | $0.0000 | **$0.0000** | $0.0000 |
| **Probability-weighted** | **$130.2167** | **$129.9937** | **−$0.2229** |

O3’s P7–P10 IM-margin reduction is mechanically revised from `0.6541` to `0.629436` percentage points so its owner-cash margin remains exactly `15.0%`. This is a continuation of refute finding R3, not a new economic assumption.

The partition assignments remain intact:

| Modeled path | P7–P10 owner-cash margin | P7–P10 MedTech margin | Assignment |
|---|---:|---:|---|
| O1 | 23.2151% | 17.9858% | O1 |
| O2 | 18.9307% | 15.4246% | O2 residual |
| O3 | 15.0000% | 11.0168% | O3 |
| O4 | 18.4675% | 14.2213% | O4 by prior liability test |
| O5 | 10.0663% | 6.9336% | O5 by prior distress test |

## Consensus rebase

Simply Wall St reports the following annual analyst aggregates:

| Fiscal period | Revenue | Earnings/net-income proxy | Analysts |
|---|---:|---:|---:|
| FY2026 | 101,222 | 16,558 | 21 |
| FY2027 | 107,749 | 23,793 | 21 |
| FY2028 | 116,507 | 27,392 | 18 |

The precise GAAP-versus-adjusted definition of “earnings” is not disclosed. I treat it as a reported-net-income proxy because the FY2026 amount incorporates the already-reported nine-month talc charge, but this classification remains a limitation. J&J itself says it cannot provide forward GAAP guidance because litigation, transaction and other special items cannot be predicted with reasonable certainty. See the [Q3 earnings release, guidance table and forward-GAAP limitation](https://www.investor.jnj.com/investor-news/news-details/2026/Johnson--Johnson-reports-Q3-2026-results-raises-2026-guidance/default.aspx).

The rebase removes the nine months already elapsed at the valuation date:

- Q4 revenue proxy: `101,222 − 74,771 = 26,451`. `[D]`
- Q4 net-income proxy: `16,558 − 10,979 = 5,579`. `[D]`
- P1 revenue: `26,451 × 55/98 + 107,749 × 309/364 = 106,313.19`. `[D]`
- P1 net income: `5,579 × 55/98 + 23,793 × 309/364 = 23,328.98`. `[D]`
- P2 revenue: `107,749 × 55/364 + 116,507 × 311/364 = 115,823.82`. `[D]`
- P2 net income: `23,793 × 55/364 + 27,392 × 311/364 = 26,998.70`. `[D]`

P2 includes 366 days because its twelve-month interval crosses February 29, 2028. Every EPS figure below uses the run’s fixed `2,446.310266 million` shares rather than an outside consensus share count.

## Net-income gap decomposition

The gap is consensus minus O2, the highest-probability outcome.

“Basis” includes only the amount independently supportable: income on the `$6.052 billion` of excess financial assets that reported earnings include but the model removes before separately adding those assets to equity. It is estimated as `$243.2904 million` pre-tax times one minus O2’s tax rate.

“Scale” is the revenue gap at O2’s modeled net margin. “Margin” is the exact residual. It therefore includes true operating-margin disagreement plus unidentified differences involving litigation, acquired IPR&D, restructuring and analyst normalization. Those individual components are not computable from the aggregate consensus source.

| Period | Consensus minus O2 NI | Basis | Scale | Margin/residual | Sum check |
|---|---:|---:|---:|---:|---:|
| P1 | 2,040.21 | 201.32 | 200.94 | 1,637.94 | 2,040.21 |
| P2 | 4,053.91 | 199.50 | 1,010.39 | 2,844.02 | 4,053.91 |

The P2 disagreement is therefore mostly margin or accounting basis, not revenue scale. The aggregate consensus does not disclose enough detail to establish which. It is not adopted.

## Outside valuation diagnostics

World Market Atlas is the most reproducible outside valuation. Its operating forecast is not radically different from O2—FY2027 revenue `$107.1bn`, FY2028 `$113.0bn`, IM margin rising from `32.5%` to `33.5%`, and MedTech margin from `14.5%` to `17.0%`—but its valuation conventions differ materially:

- FCFF/WACC rather than owner cash/equity hurdle.
- `8.5%` WACC rather than `9.27%` equity hurdle.
- Mid-year rather than period-end discounting.
- `13%` terminal ROIC rather than outcome terminal returns of `6.9525%–9.27%`.
- `$16.7bn` upfront legal, transaction and pension claims.
- `2,448.6 million` shares.

Each convention is tested separately in the Bridge table. None is applied.

The `13%` terminal return would add `$5.67` to the weighted value, but primary evidence does not establish a companywide structural moat that survives beyond P10. J&J’s [2025 Form 10-K, Item 1, “Patents,” pp. 2–3](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm) says DARZALEX’s licensed U.S. patent families expire in 2029, TREMFYA’s composition family is projected to expire in 2031, STELARA faces continued biosimilar launches, and competition exists in every product line. `[F]` The outside terminal assumption is therefore rejected.

Morningstar’s lower `7.2%` cost of capital alone would add `$57.78` to the weighted owner-cash value. That is purely diagnostic: Morningstar uses an undisclosed enterprise valuation, while this run’s policy fixes the common equity hurdle as Treasury plus implied ERP. Morningstar’s wide-moat judgment also cannot be converted into a terminal return without its product-level cash flows, moat duration and reinvestment schedule.

Fundamentalytics’ `$21.1bn` starting cash flow subtracts SBC despite SBC already being expensed in net income, adds after-tax interest, and does not disclose policy-equivalent acquisition, license and other reinvestment. Its fair value cannot be reconciled to owner cash without inventing those missing amounts.

MCH’s model is rejected because it combines stale inputs with a `19×` terminal multiple, estimated `19%` incremental ROIC and a five-year horizon. Its share count and rate can be isolated diagnostically, but the exit multiple cannot be translated into the run’s terminal-growth/return convention without changing several assumptions simultaneously.

The complete reproducible arithmetic is in [05-compare-outside.ps1](C:/Users/Dylan/projects/company-reports/JNJ/JNJ-20261109T192348Z-2213/workings/05-compare-outside.ps1:1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | World Market Atlas, an independent detailed report, p. 16, included opioid claims that the refute model omitted. J&J’s primary Q3 2026 10-Q, MD&A “Liquidity and capital resources,” p. 51, confirms approximately `$0.9bn` remains payable; the Janssen Settlement Agreement, Exhibit M, schedules annual payments through June 2031. Apply `$180m` in P1–P5 as an estimated timing schedule. | Confirmed | Yes | O1 `−$0.23`; O2 `−$0.23`; O3 `−$0.19`; O4 `−$0.23`; O5 `$0.00`; weighted `−$0.22`, estimates |
| C2 | Outside discrepancy | World Market Atlas, transparent independent research, uses `8.5%` WACC, mid-year timing, `2.5%` terminal growth, `13%` terminal ROIC and `2,448.6m` shares. These are author conventions rather than primary facts; `13%` terminal ROIC lacks a surviving structural moat in J&J’s filings, and policy fixes `r`. | Rejected | No | Rate: O1 `+$24.17`, O2 `+$13.89`, O3 `+$6.73`, O4 `+$10.70`, O5 `$0.00`, weighted `+$16.56`. Mid-year: `+$8.00`, `+$4.99`, `+$3.00`, `+$4.05`, `$0.00`, weighted `+$5.78`. `g=2.5%`: `−$3.80`, `−$1.84`, `+$0.55`, `$0.00`, `$0.00`, weighted `−$2.16`. `RONIC=13%`: `+$6.75`, `+$5.51`, `+$2.83`, `+$5.68`, `$0.00`, weighted `+$5.67`. Shares: `−$0.17`, `−$0.10`, `−$0.06`, `−$0.09`, `$0.00`, weighted `−$0.12`; all diagnostics |
| C3 | Outside discrepancy | Morningstar analyst research states a `$190` fair value, wide moat, `7.2%` estimated cost of capital and mid-teens or better ROIC. The public articles do not disclose full cash-flow schedules, horizon, terminal growth or shares and predate the latest talc agreement and Q3 filing. The primary patent record does not support automatically extending excess returns beyond P10. | Unresolved | No | Rate-only diagnostic: O1 `+$84.69`; O2 `+$48.51`; O3 `+$22.44`; O4 `+$36.47`; O5 `$0.00`; weighted `+$57.78`. Moat-life and product-forecast effects cannot be computed from the public report |
| C4 | Outside discrepancy | Simply Wall St’s analyst aggregate, a data aggregator, has rebased P1/P2 revenue of `$106.313bn/$115.824bn` and net income of `$23.329bn/$26.999bn`, above O2. The source does not disclose product drivers, legal-item treatment or a consistent GAAP/adjusted basis; J&J does not give forward GAAP guidance. | Unresolved | No | A valuation effect cannot be computed from only two aggregate periods. P1 consensus NI exceeds O2 by `$2.040bn`; P2 by `$4.054bn` |
| C5 | Outside discrepancy | Fundamentalytics, an automated low-quality source, values J&J near `$180` from `$21.1bn` cash flow after SBC with after-tax interest added back, `8.5%` discounting and `2.5%` terminal growth. Its starting cash flow conflicts with the required owner-cash bridge and omits a reproducible other-reinvestment/net-borrowing reconciliation. | Rejected | No | Policy-equivalent total effect cannot be computed. Isolated rate and growth diagnostics are weighted `+$16.56` and `−$2.16`, respectively |
| C6 | Outside discrepancy | MCH Analysis, a low-quality house model, reports `$210` from five-year FCFF and a `19×` exit multiple, using stale `$96.4bn` revenue, stale `$100.2bn` guidance, `2.42bn` shares and estimated `19%` incremental ROIC. Current primary figures are `$99.335bn` TTM revenue and `$101.2bn` guidance midpoint. | Rejected | No | Rate diagnostic: O1 `+$24.17`, O2 `+$13.89`, O3 `+$6.73`, O4 `+$10.70`, O5 `$0.00`, weighted `+$16.56`. Share-count diagnostic: `+$1.95`, `+$1.22`, `+$0.75`, `+$1.00`, `$0.00`, weighted `+$1.41`. Exit-multiple effect is not recomputable under the run’s terminal convention |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-08 | Reported-NI consensus proxy, rebased | 106,313.19 | 23,328.98 | $9.5364 |
| P1 ending 2027-11-08 | Probability-weighted model | 105,766.10 | 21,137.37 | $8.6405 |
| P1 ending 2027-11-08 | O2 Managed Transition | 105,319.09 | 21,288.77 | $8.7024 |
| P2 ending 2028-11-08 | Reported-NI consensus proxy, rebased | 115,823.82 | 26,998.70 | $11.0365 |
| P2 ending 2028-11-08 | Probability-weighted model | 112,262.20 | 22,928.58 | $9.3727 |
| P2 ending 2028-11-08 | O2 Managed Transition | 110,938.58 | 22,944.79 | $9.3793 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1, consensus minus O2 | 2,040.21 | 201.32 estimated excess-asset income | 200.94 | 1,637.94 residual |
| P2, consensus minus O2 | 4,053.91 | 199.50 estimated excess-asset income | 1,010.39 | 2,844.02 residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Remaining opioid-settlement payments | O1–O4; O5 remains floored | **Missing from the refute cash schedule; confirmed and applied.** Q3 10-Q discloses `$0.9bn`; settlement Exhibit M extends through 2031. | Reduces weighted value by `$0.22`; no probability change |
| Pasritamig plus JNJ-9401 prostate-cancer data | O1–O3 | **Absent because announced on the valuation date.** J&J reported 73% PSA50 response in 11 of 15 patients at the recommended Phase 1 regimen; it explicitly calls the findings preliminary and based on a small population. [J&J release, November 9, 2026](https://www.jnj.com/media-center/press-releases/johnson-johnson-reports-73-psa-response-rate-with-investigational-pasritamig-based-immunotherapy-combination-in-advanced-prostate-cancer), study results and limitations. | Supports investigation of O1 but is insufficient to change probability or product revenue before Phase 3 confirmation, approval and launch evidence |
| FY2028 consensus acceleration | O1/O2 | **Absent and under-argued.** Aggregate consensus implies 8.1% FY2028 revenue growth and 15.1% net-income growth, but supplies no product or margin bridge. | Would raise near-term scale and margin; effect beyond P2 cannot be computed |
| Morningstar wide moat and high product expectations | O1–O3 and terminal | **Under-argued relative to this run.** Morningstar cites drug IP and device switching costs; filings show material IP is time-boxed and device switching evidence is outcome-dependent. | A `13%` terminal RONIC analog adds `$5.67` weighted, but lacks primary support and is not adopted |
| DARZALEX/TREMFYA patent duration and replacement | O1–O3 | Already weighed. DARZALEX licensed U.S. families expire in 2029; TREMFYA composition protection is projected through 2031; later FASPRO portfolios are not quantified in the filing. | Stronger protected replacement raises O1; faster erosion raises O3 |
| MedTech execution, Abiomed, PFA and OTTAVA | O1–O3 | Already weighed. Q3 call questions and competitor evidence addressed temporary versus structural weakness. | Sustained platform growth and ≥15% later MedTech margin support O1; persistent weakness supports O3 |
| Orthopaedics separation and stranded costs | All operating outcomes | Already weighed. No Form 10 or final capital structure is available; WMA likewise treats current inclusion as temporary. | Final terms could redistribute debt, stranded costs and shares; no current probability change |
| Talc participation and reserve schedule | O4/O5; conditions O1–O3 | Already weighed and corrected in refute. Proposed settlement remains conditional on 95% participation. | Failure or materially larger claims can trigger O4/O5 |
| Sail option, contingent consideration and pension proxy | O1–O4 | WMA subtracts `$3.329bn` of Sail/contingent consideration and a `$3.5bn` pension proxy upfront. Sail is already represented through other reinvestment; the pension amount is WMA’s author assumption. | Adding these amounts upfront without unwinding existing reinvestment would double count; not adopted |
| US pricing, CMS negotiation and tariff agreement | O1–O4 | Already weighed. Detailed MFN terms remain confidential and CMS pricing is product-specific. | Conditions price/mix and margins inside each outcome; not a separate outcome |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| World Market Atlas `$135.57` base | `r: 9.27% → 8.50%`, cash flows unchanged | **+$16.56 weighted** | — |
| World Market Atlas | Period-end → mid-year discounting | **+$5.78 weighted** | — |
| World Market Atlas | Outcome terminal growth `3%/3%/2%/2.5% → 2.5%` | **−$2.16 weighted** | — |
| World Market Atlas | Outcome terminal RONIC `9.27%/8.343%/6.9525%/6.9525% → 13%` | **+$5.67 weighted** | — |
| World Market Atlas | Shares `2,446.310266m → 2,448.6m` | **−$0.12 weighted** | — |
| World Market Atlas | Explicit horizon `10 years → 10 years` | **$0.00** | — |
| World Market Atlas | Upfront `$16.7bn` claims bridge | — | Cannot reconcile without unwinding the run’s timed talc/opioid payments, Sail reinvestment and the outside report’s `$3.5bn` pension proxy |
| Morningstar `$190` | `r: 9.27% → 7.20%` as a rate-only diagnostic | **+$57.78 weighted** | — |
| Morningstar | Wide-moat life and mid-teens/20% ROIC | — | Full horizon, terminal growth, product cash flows, reinvestment and shares are not public |
| Fundamentalytics `~$180` | `r: 9.27% → 8.50%` | **+$16.56 weighted** | — |
| Fundamentalytics | Outcome terminal growth → `2.5%` | **−$2.16 weighted** | — |
| Fundamentalytics | `$21.1bn` cash-flow starting basis | — | Cannot reproduce under owner cash because policy-equivalent other reinvestment and net borrowing are absent and SBC treatment differs |
| MCH `$210` exit-multiple DCF | `r: 9.27% → 8.50%` | **+$16.56 weighted** | — |
| MCH | Shares `2,446.310266m → 2,420m` | **+$1.41 weighted** | — |
| MCH | Ten-year Gordon terminal → five-year `19×` exit multiple | — | Would simultaneously change horizon, cash-flow basis, terminal economics and capital bridge |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Portfolio Renewal | 36.0% | **$179.01** |
| O2 | Managed Transition | 46.0% | **$112.60** |
| O3 | Erosion Dominates | 10.0% | **$68.67** |
| O4 | Liability Constraint | 7.5% | **$91.81** |
| O5 | Financial Distress | 0.5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100.0%** | **$129.99** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| C1 | O1 | 36.0% → 36.0% | $179.24 → **$179.01** |
| C1 | O2 | 46.0% → 46.0% | $112.83 → **$112.60** |
| C1 | O3 | 10.0% → 10.0% | $68.86 → **$68.67** |
| C1 | O4 | 7.5% → 7.5% | $92.04 → **$91.81** |
| C1 | O5 | 0.5% → 0.5% | $0.00 → **$0.00** |
| **C1 combined** | **Weighted** | **100.0% → 100.0%** | **$130.22 → $129.99** |