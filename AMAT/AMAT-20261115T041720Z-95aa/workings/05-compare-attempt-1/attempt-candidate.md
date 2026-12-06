# AMAT — Compare

## Conclusion

No outside discrepancy is adopted. The refuted outcome probabilities and values remain unchanged, with a probability-weighted scenario value of **$249.05 per share**.

Current consensus and Morningstar assume a substantially faster 2027–29 expansion than the highest-probability W2 path. Applied Materials’ primary evidence supports the existence of that upside mechanism—more than 30% 2027 WFE growth, expected outperformance, earlier customer orders, capacity expansion and 2030 margin targets—but does not provide a full-year 2027 company revenue forecast, a ten-year owner-cash path or evidence requiring a probability change.

The material disagreements are therefore retained as diagnostics:

- Date-aligned consensus net income exceeds W2 by **$3.14 billion in period 1** and **$6.68 billion in period 2**.
- Morningstar’s **$570** fair value depends on materially higher FY2029 earnings than even W1. Applying its disclosed 19× FY2029 earnings convention to W1’s period-3 EPS produces **$438.12**, leaving **$131.88 per share** unexplained by disclosed inputs.
- Public broker commentary about stronger order visibility is not supported by a disclosed backlog or contract figure. Price targets and market-multiple changes remain outside the DCF.

All calculations are reproduced in [05-compare-amat.ps1](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261115T041720Z-95aa/workings/05-compare-amat.ps1:1).

## Alignment to this run

The valuation date remains **November 14, 2026**. Period 1 ends November 14, 2027; period 2 ends November 14, 2028. Schedule amounts are USD millions except per-share data.

The comparison retains:

- **798 million diluted shares**, constant.
- The model’s owner-cash definition and inclusion of SBC expense.
- The ten-period DCF, terminal fade and **9.56% equity hurdle**.
- The Refute-stage outcome values after separately valuing the refundable investment-tax-credit receivable.

### Consensus inputs

The principal annual consensus source is StockAnalysis’s S&P Global Market Intelligence data, updated November 13, 2026:

- FY2027 revenue **$47.87 billion**, EPS **$19.19**.
- FY2028 revenue **$57.83 billion**, EPS **$24.71**.
- Thirty-two analysts contributed to FY2027 revenue. [StockAnalysis, “Applied Materials Stock Forecast,” Financial Forecast and Data Sources](https://stockanalysis.com/stocks/amat/forecast/).

Yahoo Finance supplies the current-quarter stub: Q1 FY2027 revenue **$11.08 billion** and normalized EPS **$4.35**, with 23 revenue and 24 EPS estimates. Its FY2027 and FY2028 figures differ from the S&P series by less than 0.5%, but are not averaged into it. [Yahoo Finance, “AMAT Analysis,” Revenue Estimate and Earnings Estimate tables](https://finance.yahoo.com/quote/AMAT/analysis/).

QDD Research supplies only the final 14-day FY2029 stub used in period 2: revenue **$65.824 billion** and normalized EPS **$29.55**. Its underlying provider is not identified, making this a lower-quality aggregator input. [QDD Research, “Applied Materials Inc,” Estimates and Valuation, 2027–29 rows](https://www.qddresearch.com/us/amat/).

The EPS series is treated as normalized/non-GAAP because FY2026 EPS is presented as $12.89, matching Applied’s non-GAAP figure rather than its $12.62 GAAP figure. This is an inference. Applied’s reconciliation excludes acquisition charges, strategic-investment marks and discrete tax items but does not add back SBC expense. [Applied Materials, FY2026 earnings release, pp. 8 and 12–15](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm).

### Date and share-count rebasing

Twenty days of the 98-day Q1 FY2027 had elapsed by the valuation date. Period 1 also includes 14 days after FY2027, represented by 14/91 of an average FY2028 quarter. Applied confirms that Q1 is a 14-week quarter. [Applied Materials, Q4 FY2026 presentation, p. 23, “Business Outlook”](https://ir.appliedmaterials.com/static-files/bbcd46e8-4188-4b4b-918b-f572dcfb232d).

Derived period-1 consensus:

\[
47{,}870-\frac{20}{98}(11{,}080)+\frac{14}{91}\left(\frac{57{,}830}{4}\right)
=\mathbf{47{,}833.01}
\]

\[
(19.19\times798)-\frac{20}{98}(4.35\times798)
+\frac{14}{91}\left(\frac{24.71\times798}{4}\right)
=\mathbf{15{,}363.60}
\]

\[
15{,}363.60/798=\mathbf{\$19.25}
\]

Period 2 removes the FY2028 stub already included in period 1 and adds 14/91 of an average FY2029 quarter:

\[
57{,}830-\frac{14}{91}\left(\frac{57{,}830}{4}\right)
+\frac{14}{91}\left(\frac{65{,}824}{4}\right)
=\mathbf{58{,}137.46}
\]

The corresponding derived net income is **$19,867.13 million**, or **$24.90 per share**.

These are diagnostics, not adopted forecasts.

## Net-income gap diagnosis

The consensus-minus-W2 gap is divided into basis, scale and margin:

1. **Basis.** FY2026 interest and other income was $724 million. The non-GAAP reconciliation identifies a $296 million unrealized strategic-investment gain and $4 million realized loss, leaving a derived **$432 million recurring-income proxy**. The DCF removes income earned by separately valued assets. Applying W2’s 13.0% and 13.5% tax rates produces basis differences of **$375.84 million** and **$373.68 million**. [Applied Materials, FY2026 earnings release, Consolidated Statements of Operations and GAAP/non-GAAP reconciliation, pp. 8 and 12–15](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm).

2. **Scale.** The revenue difference is multiplied by W2’s modeled net margin for the applicable period.

3. **Margin.** This is the exact residual. It includes the higher operating profitability implicit in normalized consensus and any basis differences that cannot be isolated. Acquisition normalization is not separated because the modeled consolidated margin does not identify whether future acquisition amortization is included.

The decomposition adds exactly in both periods.

## Outside operating disagreement

### Consensus versus the representative paths

Consensus is above both the probability-weighted model and W2 in both periods. Period-1 consensus revenue of **$47.83 billion** even exceeds W1’s **$45.01 billion** period-1 revenue.

Primary evidence establishes strong near-term conditions:

- Management expects 2027 WFE demand to grow more than 30% and Applied to outperform.
- Major customers are providing rolling eight-quarter forecasts and placing orders earlier.
- Applied is tracking more than 20 fab ramps and line expansions in 2027.
- More than ten additional major projects were added to its tracker for the third consecutive quarter.
- Applied plans to double systems output from Q4 FY2026 levels by 2028. [Applied Materials, Q4 FY2026 prepared remarks, pp. 1 and 4, “2027 Outlook” and “Scaling for Growth”](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6).

But management’s numerical company guidance extends only through Q1: revenue **$11.1 billion ± $500 million**, EPS **$4.35 ± $0.20**, 50.8% gross margin and approximately 13% tax. [Applied Materials, prepared remarks, pp. 5–6, “Q1 Business Outlook”](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6). The current Q1 consensus is essentially at that midpoint. There is no primary full-year FY2027 revenue, net-income or EPS forecast supporting the remaining consensus path.

### Morningstar

Morningstar’s November 13 stock note reports:

- **$570** fair value;
- wide moat and high uncertainty;
- 40% Applied growth in 2027 and another large 2028 increase;
- revenue doubling around FY2029;
- 54% gross margin and 40% operating margin by 2030;
- a 19× FY2029 earnings valuation reference. [Morningstar, “Applied Materials Earnings: Raising Fair Value Estimate; the Acceleration Is Here,” Key Metrics and earnings discussion](https://www.morningstar.com/stocks/applied-materials-earnings-raising-fair-value-estimate-acceleration-is-here).

Management’s 2030 share and margin targets support this as the W1 mechanism, not as an established representative path. The refuted model’s W1 reaches only **$55.94 billion** of period-3 revenue and **$23.06 EPS**, versus Morningstar’s stated revenue-doubling path of approximately **$68.89 billion** and an EPS of **$30.00** implied by $570/19.

Morningstar’s general methodology uses a proprietary enterprise DCF, an explicit five-to-ten-year forecast and a separate fade period that can last 10–15 years or more for wide-moat companies. Multiples are normally supporting cross-checks. [Morningstar, “Equity Research Methodology,” pp. 3–6](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf). Its company-specific WACC, fade duration, reinvestment, share count and balance-sheet adjustments are not published in the accessible note, preventing a complete convention-by-convention bridge.

Morningstar’s wide-moat label also does not require a model correction. Its cited intangible assets and services stickiness correspond to the model’s structural Semiconductor Systems IP/process-knowledge moat and AGS installed-base access. The model does not use time-boxed tool-switching costs to support terminal excess returns.

### Analyst and news topics

Reuters highlighted AI equipment demand, customer requests for earlier delivery, WFE growth above 30% and China’s 25% Q4 revenue share. Each is already represented in W1/W2 or the China outcomes. [Reuters, “Applied Materials forecasts quarterly revenue above estimates,” paragraphs 41–60](https://au.investing.com/news/stock-market-news/applied-materials-forecasts-quarterly-revenue-above-estimates-on-strong-ai-chip-demand-4767288).

A Benzinga summary attributed to JPMorgan a statement that AMAT was almost fully booked for calendar 2027 following a private callback. No company filing, release or published contract/backlog figure verifies that claim. It remains an outside lead and does not change W1’s probability. The same article attributes broker target reductions to sector-multiple compression, which is unrelated to owner cash and excluded. [Benzinga, “These Applied Materials Analysts Slash Price Targets,” analyst takeaways](https://www.benzinga.com/news/26/11/63253947/these-applied-materials-analysts-slash-price-targets-despite-strong-q3-raised-fy-outlook-on-30-wfe-growth).

DRAM represented **33% of Q4 Semiconductor Systems revenue**, while China represented **25% of consolidated Q4 revenue**. These primary facts preserve the importance of memory cyclicality, localization and export controls, but do not create a distinct non-overlapping outcome beyond W3/W5 or provide a new probability. [Applied Materials, FY2026 earnings release, Semiconductor Systems and geographic tables, pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm).

## Coverage and quality

| Source | Quality | Use | Limitation |
|---|---|---|---|
| Applied filings, releases and prepared remarks | Primary | All decisions and verification | Company targets remain forward-looking |
| Morningstar | Independent fundamental equity research | Outside operating thesis, moat and fair value | Company-specific DCF inputs inaccessible |
| S&P Global data through StockAnalysis | Institutional consensus via aggregator | FY2027–28 consensus | Individual forecasts and definitions unavailable |
| Yahoo Finance and QDD Research | Data aggregators | Q1 and FY2029 timing stubs | Analyst populations and source provenance differ |
| Reuters | News | Leads and contemporaneous consensus context | Not a forecast model |
| Benzinga broker summaries | Trade press | Analyst topics | Full broker reports and callback records inaccessible |
| Fundamentalytics, QuantHub and Investing.com site models | Blog/AI/aggregator | Coverage-gap identification only | Full models or methods inaccessible/undisclosed |

Full Barclays, KeyBanc, RBC, Morgan Stanley, TD Cowen, JPMorgan and Needham reports were not publicly accessible. Only ratings, targets or short press summaries were available. Their price targets were not used.

Fundamentalytics’ inaccessible page describes an approximately **$240** DCF using free cash flow after SBC; QuantHub’s inaccessible page preview describes a **$117.82** blended DCF/comparables result using an 11% rate and 11× terminal multiple; Investing.com publishes **$317.52** without a replicable method. Missing horizons, terminal metrics, blend weights, share counts and cash-flow schedules prevent a valid bridge.

## Source register

Sources were retrieved November 14, 2026, CST:

- **Applied Materials**, [FY2026 earnings release](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm), pp. 2–15; results, segment/geography tables, statements and reconciliation; **23:27**.
- **Applied Materials**, [Q4 FY2026 prepared remarks](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6), pp. 1–6; 2027 outlook, scaling and Q1 guidance; **23:28**.
- **Applied Materials**, [Q4 FY2026 presentation](https://ir.appliedmaterials.com/static-files/bbcd46e8-4188-4b4b-918b-f572dcfb232d), p. 23, Business Outlook; **23:31**.
- **StockAnalysis/S&P Global Market Intelligence**, [AMAT Forecast](https://stockanalysis.com/stocks/amat/forecast/), Financial Forecast and Data Sources; **23:28**.
- **Yahoo Finance**, [AMAT Analysis](https://finance.yahoo.com/quote/AMAT/analysis/), Revenue Estimate and normalized Earnings Estimate tables; **23:31**.
- **QDD Research**, [AMAT report](https://www.qddresearch.com/us/amat/), Estimates and Valuation, 2027–29 rows; **23:30**.
- **Morningstar**, [November 13 AMAT stock note](https://www.morningstar.com/stocks/applied-materials-earnings-raising-fair-value-estimate-acceleration-is-here), Key Metrics and earnings discussion; **23:28**.
- **Morningstar**, [Equity Research Methodology](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf), pp. 3–6; **23:32**.
- **Reuters**, [November 13 earnings report](https://au.investing.com/news/stock-market-news/applied-materials-forecasts-quarterly-revenue-above-estimates-on-strong-ai-chip-demand-4767288), paragraphs 41–60; **23:32**.
- **Benzinga**, [November 13 analyst summary](https://www.benzinga.com/news/26/11/63253947/these-applied-materials-analysts-slash-price-targets-despite-strong-q3-raised-fy-outlook-on-30-wfe-growth), analyst takeaways; **23:32**.
- **Fundamentalytics**, [AMAT valuation page](https://fundamentalytics.com/stocks/amat/valuation/), search preview only; full page inaccessible; **23:33**.
- **QuantHub**, [AMAT briefing](https://www.briefing.quanthub.ai/stocks/AMAT), search preview only; full page inaccessible; **23:33**.
- **Investing.com**, [AMAT earnings analysis](https://www.investing.com/news/stock-market-news/applied-materials-earnings-analysis-questions-answered-and-next-catalysts-93CH-5026406), Questions Answered/Unanswered; **23:32**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | S&P/Yahoo/QDD consensus implies period-1 revenue/net income of $47,833m/$15,364m and period-2 revenue/net income of $58,137m/$19,867m, materially above W2. AMAT guides only Q1 and gives qualitative annual/WFE direction, not a complete annual or ten-year owner-cash path. | **Unresolved** | No | W1–W5 and weighted: **cannot compute** a supported DCF correction because consensus omits segment drivers, reinvestment, financing and terminal economics. |
| **C2** | Outside discrepancy | Consensus uses normalized EPS and includes recurring interest/other income, while the model removes income from separately valued assets. The identified basis difference is $375.84m in period 1 and $373.68m in period 2; this is a convention difference, not a model error. | **Rejected as a correction; retained diagnostically** | No | W1–W5 and weighted: **$0.00** model effect. |
| **C3** | Outside discrepancy | Morningstar’s $570 value assumes 40% 2027 growth, another large 2028 increase, revenue doubling around FY2029 and 2030 margins at management targets. Primary evidence supports W1’s mechanism but not achievement or a higher probability. | **Unresolved** | No | W1–W5 and weighted supported correction: **cannot compute**. Partial weighted diagnostic: W1 path **+$132.46**; then 19× W1 period-3 EPS **+$56.62**; **$131.88** remains unexplained. |
| **C4** | Outside discrepancy | Morningstar calls AMAT wide-moat based on intangible assets and switching costs. The model already recognizes structural IP/process knowledge and AGS access, while excluding time-boxed switching costs from terminal support. No primary evidence requires reclassification. | **Rejected** | No | W1–W5 and weighted: **$0.00**. |
| **C5** | Outside discrepancy | Analysts and Reuters emphasize earlier orders, stronger visibility, supplier limits and cleanroom constraints. AMAT confirms eight-quarter forecasts, earlier orders and capacity gating; these are already conditions within W1/W2 and the modeled capex paths. | **Rejected as a new discrepancy** | No | W1–W5 and weighted: **$0.00**. |
| **C6** | Outside discrepancy | Outside commentary emphasizes DRAM cyclicality, China and export controls. Primary data confirm 33% Q4 Semiconductor Systems DRAM mix and 25% consolidated China mix. W3 and W5 already isolate the distinct localization and compliance mechanisms. | **Rejected as an omitted outcome** | No | W1–W5 and weighted: **$0.00**. |
| **C7** | Outside discrepancy | Fundamentalytics (~$240), QuantHub ($117.82) and Investing.com ($317.52) publish materially different site-model values, but their complete models are inaccessible or their methods undisclosed. | **Unresolved coverage gap** | No | W1–W5 and weighted: **cannot compute**; horizon, cash-flow definition, terminal metric, blend weights and share count are missing. |
| **C8** | Outside discrepancy | Public broker summaries attribute target reductions to sector-multiple compression despite stronger operating estimates. Market multiples and price targets are not owner-cash evidence. | **Rejected** | No | W1–W5 and weighted: **$0.00**. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| **1: ending 2027-11-14** | Composite normalized consensus, date/share rebased | **47,833.01** | **15,363.60** | **$19.25** |
| **1: ending 2027-11-14** | Probability-weighted model | **42,598.23** | **12,356.01** | **$15.48** |
| **1: ending 2027-11-14** | W2 — highest-probability outcome | **42,116.13** | **12,219.27** | **$15.31** |
| **2: ending 2028-11-14** | Composite normalized consensus, date/share rebased | **58,137.46** | **19,867.13** | **$24.90** |
| **2: ending 2028-11-14** | Probability-weighted model | **45,334.45** | **12,724.33** | **$15.95** |
| **2: ending 2028-11-14** | W2 — highest-probability outcome | **45,173.59** | **13,186.06** | **$16.52** |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| **1** | **+3,144.33** | **+375.84** — recurring interest/other-income proxy after 13% tax | **+1,658.65** — revenue gap at W2 net margin | **+1,109.83** — exact residual |
| **2** | **+6,681.08** | **+373.68** — recurring interest/other-income proxy after 13.5% tax | **+3,784.12** — revenue gap at W2 net margin | **+2,523.27** — exact residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 2027 WFE growth above 30% and AMAT outperformance | W1 / W2 | Primary evidence already weighed; company gives no full-year revenue number | Already embedded; no change |
| Eight-quarter forecasts and earlier orders | W1 / W2 | Primary evidence already weighed; forecasts/orders are not disclosed backlog or enforceable contracts | Supports near-term visibility but no supported probability change |
| “Almost fully booked” for CY2027 | W1 | **Under-argued/unverified:** attributed to a JPMorgan callback; absent from public primary evidence | Would strengthen W1, but cannot be adopted without a disclosed order or backlog figure |
| Supplier and cleanroom constraints | W1 / W2 / W4 | Primary evidence already weighed as the gating factor on shipment growth | Faster relief favors W1; persistent limits reduce W1/W2 revenue timing |
| Double systems output by 2028; 2030 margin targets | W1 | Primary capacity commitment and management targets already weighed | Full achievement is W1’s mechanism; not a probability change |
| Morningstar revenue doubling around FY2029 | W1 | Outside forecast; more aggressive than W1’s $55.94bn period-3 revenue | Would require higher W1 revenue, margin and reinvestment; no complete primary-supported schedule |
| DRAM concentration and memory cycle | Conditions W1–W4 | Q4 Systems mix of 33% is verified; subsegment cash flows are not separately disclosed | A memory downturn would modify paths across outcomes, not create a separate non-overlapping outcome |
| China localization and export controls | W3 / W5 | China mix and regulatory exposure already weighed | No new mechanism or probability evidence |
| U.S. data-center slowdown or new regulatory impediments | Conditions W1 / W2 / W4 | Morningstar topic; primary evidence contains generic demand/regulatory risks but no observable slowdown forecast | Would reduce W1/W2 operating paths; no adoption |
| Sector multiple compression and broker target cuts | None | Outside market-valuation topic, not owner-cash evidence | Rejected; no DCF effect |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $570 | Replace the probability-weighted operating mix with the existing W1 DCF path | **+$132.46 → $381.50** | This is an operating-path diagnostic, not an adoption |
| Morningstar $570 | From W1 DCF, replace the DCF output with 19× W1 period-3 EPS of $23.06 | **+$56.62 → $438.12** | Period 3 ends 14 days after FY2029; the multiple is a diagnostic |
| Morningstar $570 | Apply 19× to probability-weighted period-3 EPS of $16.66 | **+$67.49 → $316.53** | Alternative diagnostic, not sequential with the W1 row |
| Morningstar $570 | Remaining difference after W1 and the disclosed 19× convention | **+$131.88 unexplained** | Company-specific WACC, Stage-II moat life, cash flows, share count and adjustments are unavailable; $570/19 implies $30.00 FY2029 EPS |
| Fundamentalytics approximately $240 | DCF of free cash flow after SBC | — | Full page inaccessible; discount rate, horizon, shares, reinvestment and terminal method unavailable |
| QuantHub $117.82 | Blended DCF/comparables; preview states 11% rate and 11× terminal multiple | — | Full page inaccessible; terminal metric, horizon and blend weights unavailable |
| Investing.com $317.52 | Site fair-value model | — | Method, horizon, discount rate and cash-flow definition undisclosed |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **W1** | **Co-innovation leadership** | **28%** | **$381.50** |
| **W2** | **Durable incumbency** | **47%** | **$232.87** |
| **W3** | **China localization** | **16%** | **$146.06** |
| **W4** | **Global displacement** | **7%** | **$111.21** |
| **W5** | **Compliance exclusion** | **2%** | **$81.23** |
| **Probability-weighted** |  | **100%** | **$249.05** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| *(No adopted discrepancies)* | — | **W1–W5 unchanged** | **W1–W5 and weighted value unchanged** |