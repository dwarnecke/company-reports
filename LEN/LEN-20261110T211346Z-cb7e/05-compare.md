# LEN — Compare

No valuation, outcome, or probability changes are warranted. The corrected probability-weighted value remains **$85.29 per LEN share**.

Outside research exposes a real near-term disagreement: FactSet consensus assumes materially lower earnings conversion than O2, the highest-probability outcome. Current filings make that disagreement worth monitoring, but they do not establish that O2’s twelve-month recovery path is wrong. Outside estimates therefore remain diagnostics, not model inputs.

Two nonvaluation corrections are adopted:

- The earlier Berkshire ownership figure was superseded: Berkshire held **28.438 million Class A and 0.568 million Class B shares** after its October 2 purchases, not the earlier 26.034 million Class A figure.
- Berkshire’s acquisition of Taylor Morrison is added as an omitted competitor-capital topic. No primary evidence yet quantifies its effect on Lennar’s prices, costs, volumes, or margins.

Figures are USD millions except per-share amounts. **F** denotes sourced fact, **D** a derived calculation, and **J** a judgment. Sources were retrieved November 10, 2026, approximately 19:20–19:55 CST. Reproducible calculations are in [05-compare-diagnostics.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261110T211346Z-cb7e/workings/05-compare-diagnostics.ps1).

## Outside coverage and quality

| Rank | Source class | Available evidence and use |
|---:|---|---|
| 1 | Primary filings | Lennar’s Q3 Form 10-Q and earnings release settle reported shares, margins, one-offs, Financial Services earnings, and guidance. Berkshire and Taylor Morrison filings settle ownership and the competitor acquisition. |
| 2 | Professional research | Morningstar articles were accessible, but its full company report and detailed valuation schedule were not. Its margin forecast is a topic, not an adopted assumption. |
| 3 | Consensus aggregator | Finanzen.net displayed FactSet revenue, net-income and EPS estimates. Definitions and individual analyst models were inaccessible. MarketScreener, Twelve Data and QDD demonstrate material provider dispersion. |
| 4 | Educational research | The Henry Fund report provides unusually detailed DCF conventions, but it is student research dated April 22, before Lennar’s Q2 and Q3 reports. |
| 5 | Automated valuation sites | LocalAlpha, SweetValueLab, Simply Wall St, Faircurve and MarketFairValue disclose parts of their methods but use incompatible or incompletely disclosed cash-flow, leverage and discount conventions. |
| 6 | Practitioner, trade and social discussion | Useful for identifying land-bank fees, incentives, Millrose transactions, housing recovery and Berkshire activity. None supplies evidence sufficient to set an outcome assumption directly. |

No complete current sell-side report was accessible. FactSet supplies estimate aggregates but not analyst assumptions, normalization schedules, or valuation models; this remains the main outside-coverage gap.

## Consensus alignment

The selected FactSet series, displayed in Finanzen.net’s “Schätzungen” table, reports the following November fiscal-year estimates: FY2026 revenue **$31,428.99**, net income **$1,165.01**, EPS **$4.81**; FY2027 **$31,663.79**, **$1,152.64**, and **$4.99**; FY2028 **$33,038.91**, **$1,343.35**, and **$6.01**. These are sourced facts about the estimates, not company facts. [Finanzen.net/FactSet, “Lennar Aktie Schätzungen,” FY2026–28 table](https://www.finanzen.net/schaetzungen/lennar).

Period rebasing is derived as:

- P1 ending November 10, 2027 = `20/365 × FY2026 + 345/365 × FY2027`.
- P2 ending November 10, 2028 = `20/365 × FY2027 + 346/366 × FY2028`; P2 contains the 2028 leap day.
- Consensus EPS is recomputed as rebased net income divided by the model’s fixed **237.9 million** shares.

FactSet’s annual net-income/EPS combinations imply **242.206 million**, **230.990 million**, and **223.519 million** shares in FY2026–28. Recomputing EPS on 237.9 million shares removes that outside buyback convention.

Provider dispersion is material. MarketScreener shows FY2027 revenue/net income of approximately **$32.054 billion/$1.154 billion** and FY2028 **$34.011 billion/$1.508 billion**; Twelve Data shows FY2027 revenue **$32.05 billion** and EPS **$5.22**; QDD shows **$32.014 billion/$5.18**. These are not averaged because their contributor sets and normalization definitions are opaque. [MarketScreener, projected income statement](https://www.marketscreener.com/quote/stock/LENNAR-CORPORATION-13379/finances/), [Twelve Data, LEN analysis](https://twelvedata.com/markets/536979/stock/nyse/len/analysis), [QDD Research, estimates and revisions](https://www.qddresearch.com/us/len/).

### What explains the earnings disagreement

O2’s corrected net margins are **4.605%** in P1 and **4.359%** in P2, versus rebased FactSet margins of **3.644%** and **4.044%**. O2 is below consensus revenue in both periods, so its P1 earnings advantage comes entirely from margin conversion.

Current primary evidence does not settle that disagreement:

- Q3 home-sales gross margin was **15.8%**, and Q4 guidance is **15.5%–16.0%** with Homebuilding SG&A of **8.7%–9.0%**. O2 P1 uses 15.8% and 9.0%, respectively. [Lennar Q3 FY2026 release, guidance table](https://www.sec.gov/Archives/edgar/data/920760/000162828026062287/ex991-2026831x8kq3.htm).
- Q3 Financial Services operating earnings were **$130.316 million**, including a **$39.2 million** one-time litigation benefit. Normalized quarterly earnings were therefore about **$91.116 million**, while Q4 guidance is **$90–$95 million**. O2 P1 models approximately **$440.6 million** of annual Financial Services operating earnings, versus **$360–$380 million** from annualizing that guidance. The improvement is prospective but not disproved. [Lennar Q3 Form 10-Q, segment MD&A and table, pp. 31–41](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).
- FactSet does not disclose whether its net income excludes technology marks, the litigation benefit, or other one-offs. The model excludes recurring credit for those items. A quantified accounting-basis adjustment is consequently not supportable.

The consensus gap remains unresolved and is not adopted.

## Outside valuation disagreements

### Morningstar

Morningstar’s February article projected gross margin reaching **26% by FY2028**, assigned no economic moat, and showed a **$159** fair value. The no-moat view creates no model discrepancy. The margin claim does: O2 has 15.6% home gross margin in P2 and even O1 has only 17.5%. However, the accessible article does not define whether “gross margin” is consolidated or home-sale margin, and the full model is inaccessible. The forecast also predates Q2 and Q3 results and the latest 15.5%–16.0% guidance. It is therefore unresolved, not adopted. [Morningstar Canada, “4 Warren Buffett Stocks to Buy,” Lennar section](https://global.morningstar.com/en-ca/stocks/4-warren-buffett-stocks-buy-berkshires-new-13f).

### Henry Fund

The April 22 Henry Fund report values Lennar at **$93.98** using a five-year explicit DCF, **9.86% WACC**, **2.0%** continuing NOPLAT growth, **11.72%** continuing ROIC, and **260.3 million** shares. It also assumes shares decline toward 202 million through buybacks. Its appendix adds **$10.869 billion** of long-term investments, subtracts **$6.139 billion** of debt and **$197.9 million** of NCI, and applies negative $1.590 billion “excess cash.” [Henry Fund, “Lennar Corporation,” p. 16 and DCF appendix](https://henryfund.tippie.uiowa.edu/sites/henryfund.tippie.uiowa.edu/files/2026-04/LEN-S26_0.pdf).

The report cannot be aligned directly with this run:

- Its WACC discounts pre-financing cash flow, whereas this run discounts owner cash after interest at the equity hurdle.
- Its 260.3 million valuation count is stale and internally differs from the report’s 215.77 million summary-page count. Lennar subsequently reported 207.876 million Class A plus 30.024 million Class B shares outstanding and a 237.756 million quarterly diluted average. [Lennar Q3 Form 10-Q, cover and Note 6 p. 19](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).
- Its asset adjustment cannot be reconciled to the current filing, which reports only **$696.2 million** of Lennar Other assets, including **$363.4 million** of unconsolidated investments.
- Its FY2026 EPS forecast of $7.47 predates the subsequent deterioration and current FactSet estimate of $4.81.

Its conventions are tested below only as diagnostics.

### Automated valuations

LocalAlpha’s $76.44 DCF uses starting FCF of $1.078 billion, 5.3%/4.5% stage growth, a 9% rate, 2.5% terminal growth and $4.3 billion net debt. Its reported-FCF basis omits the policy’s full working-capital and net-borrowing bridge. Its “narrow moat” label is also unsupported by its own displayed 8% ROIC versus 9% discount rate. [LocalAlpha, “2-Stage DCF Workbench”](https://www.localalpha.io/stocks/LEN).

Other automated outputs span materially different values because their conventions differ:

- SweetValueLab: $93.27 five-year perpetuity DCF, 8.57% WACC; its ten-year version is $76.05. [SweetValueLab, valuation section](https://sweetvaluelab.com/stocks/len).
- Simply Wall St: $90.88 two-stage FCFE as of June 18, but no accessible discount rate, terminal convention, or share count. [Simply Wall St, “Lennar Stock After Recent Slide and DCF Fair Value Check,” DCF section](https://simplywall.st/stocks/us/consumer-durables/nyse-len/lennar/news/lennar-len-stock-after-recent-slide-and-dcf-fair-value-check/amp).
- Faircurve: $66.43 from simulated forward EV/EBITDA, not a cash-flow DCF. [Faircurve, LEN methodology and valuation](https://faircurve.io/research/LEN).
- MarketFairValue’s accessible page is dated August 15 and uses a ten-year FCF model, approximately 10.1% required return and a 15% blanket safety deduction. [MarketFairValue, LEN DCF inputs](https://marketfairvalue.com/stocks/len-fair-value/).

None provides primary evidence for changing this model.

## Ownership and competitor corrections

The earlier 26.034 million Berkshire Class A figure was correct at September 30 but was no longer the latest figure. Purchases on October 1–2 raised ownership to **28.438 million Class A and 0.568 million Class B shares**. This is a secondary-market ownership transfer, not new issuance or a Lennar cash flow, so the diluted share count and valuation are unchanged. [Berkshire Hathaway/Lennar Form 4 filed October 5, Table I and footnotes 1 and 3](https://www.sec.gov/Archives/edgar/data/920760/000119312526414744/xslF345X06/ownership.xml).

The previous topic table omitted Berkshire’s July 24 acquisition of Taylor Morrison for approximately **$6.8 billion equity value and $8.5 billion enterprise value**, followed by integration with Berkshire’s site-built operations. This introduces a better-funded rival, but the filing provides no evidence of changed Lennar pricing, supplier terms, share, or margins. It is added as competitive pressure inside O1–O3, with no probability change. [Taylor Morrison Form 8-K Exhibit 99.1, “Berkshire Hathaway Completes Acquisition of Taylor Morrison”](https://www.sec.gov/Archives/edgar/data/1562476/000119312526316037/d148123dex991.htm).

## Partition review

The ordered rule remains:

1. Assign qualifying default, restructuring, bankruptcy, or liquidation to O5.
2. If not O5, assign a qualifying land-bank/architecture event to O4.
3. If not O4, assign a qualifying demand reset to O3.
4. If not O3, assign O1 only when its margin, incentives, cash conversion, borrowing, volume and bulk-sale tests pass at the required endpoints.
5. Assign every residual future to O2.

Consensus revisions, mortgage rates, the Berkshire-backed competitor, and regulation are cross-cutting conditions. Morningstar’s 26% margin path would fall into O1 only if the observable O1 tests also passed. Berkshire ownership itself triggers no outcome. The partition remains mutually exclusive and exhaustive.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | FactSet consensus, aggregator quality, implies P1 revenue of $31,650.9m and NI of $1,153.3m versus O2 $30,589.1m/$1,408.6m. Current filed gross margin and SG&A support O2’s operating starting point, but Financial Services recovery and consensus normalization remain uncertain. | Unresolved | No | Cannot compute as a valuation correction: consensus supplies only two years and no reinvestment, financing, terminal, or normalization schedule. |
| C2 | Outside discrepancy | Morningstar, professional research, forecast 26% gross margin by FY2028 versus O2 15.6% and O1 17.5%. The accessible source does not define the margin or disclose the supporting schedule and predates current results. | Unresolved | No | Cannot compute by outcome or weighted value without a defined margin, SG&A, revenue, reinvestment and terminal path. |
| C3 | Outside discrepancy | Henry Fund, educational research, uses five explicit years, 9.86% WACC, 2% growth, 11.72% continuing ROIC and 260.3m shares. Current filings reject its share count and asset classification as current model inputs. | Rejected | No | No correction. Weighted convention diagnostics: rate −$5.36; growth −$1.52; horizon −$14.77; RONIC +$4.73; shares −$7.34. Per-outcome “corrections” are not computable because its FCFF/WACC and asset basis are incompatible with owner cash/equity discounting. |
| C4 | Outside discrepancy | Automated valuations from LocalAlpha, SweetValueLab, Simply Wall St, Faircurve and MarketFairValue use reported FCF, WACC, net debt, multiples or blanket safety deductions rather than the policy owner-cash bridge. | Rejected | No | No supported correction. Individual convention diagnostics appear in the Bridge table; complete per-outcome effects cannot be computed from undisclosed cash-flow and terminal schedules. |
| C5 | Outside discrepancy | Berkshire’s latest Form 4 reports 28.438m Class A and 0.568m Class B shares after October 2, superseding the earlier 26.034m Class A figure. | Confirmed | Yes | O1–O5 and weighted value **$0.00 exact**; ownership transferred between investors and did not change Lennar’s shares or cash flow. |
| C6 | Outside discrepancy | Berkshire’s completed $8.5bn Taylor Morrison acquisition was absent from the prior topic table. It creates a better-funded competitor but provides no quantified Lennar operating effect. | Confirmed | Yes, topic mapping only | Model change O1–O5 and weighted **$0.00**. Economic effect remains unquantifiable pending observed pricing, share, supplier or margin changes. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending 2027-11-10 | FactSet consensus, date-rebased; D | $31,650.924 | $1,153.318 | $4.8479 |
| P1 | Probability-weighted model; D | 29,276.125 | 1,232.936 | 5.1826 |
| P1 | O2 Land-Light Continuity; D | 30,589.130 | 1,408.593 | 5.9209 |
| P2, ending 2028-11-10 | FactSet consensus, date-rebased; D | 32,968.507 | 1,333.101 | 5.6036 |
| P2 | Probability-weighted model; D | 27,883.321 | 1,117.465 | 4.6972 |
| P2 | O2 Land-Light Continuity; D | 29,829.837 | 1,300.192 | 5.4653 |

## Gaps

Gap is O2 net income less consensus. Scale equals `(O2 revenue − consensus revenue) × O2 net margin`. No quantified basis adjustment is supportable; margin is the exact residual and may therefore contain an unidentified consensus-basis component.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **+$255.275** | Not computable; $0 quantified | $(48.894) | **+$304.169** |
| P2 | **$(32.910)** | Not computable; $0 quantified | $(136.805) | **+$103.896** |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Volume-led margin recovery | O1; conditions O2 | Already weighed: Q3 margin, incentives, costs and management commentary | Already represented; no change |
| Land-bank maintenance fees and duration | O1/O2; conditions O4 | Already weighed from calls and Q3 filing | Already represented in margins, WC and architecture tests |
| Millrose completed-home purchases | O1/O2; O4 upon qualifying event | Already weighed from Millrose Q3 filing | No change without transaction-level Lennar economics |
| Millrose accounting and litigation | O4 | Already weighed | No qualifying Lennar architecture event established |
| Mortgage rates and affordability | O3; conditions O1/O2 | Already weighed | Cross-cutting condition; no standalone outcome |
| Technology savings | O1/O2 | Already weighed; amount remains unquantified | No change until savings appear in filed costs |
| Expanded bank capacity | O1–O5 | Already weighed | Already lowers O5 and supports operating financing |
| Federal housing deregulation | O1–O3 | Already weighed | Shared industry condition, not separate mechanism |
| Operating leadership change | O1/O2 | Already weighed | No quantified target or distinct mechanism |
| Peer demand and margin divergence | O1–O3 | Already weighed | Already conditions margin and probability judgments |
| Buybacks versus liquidity | O1–O3 financing | Already weighed | Share count remains fixed under policy |
| Construction quality | O1–O4 | Already weighed; public claim-frequency evidence absent | No separate outcome |
| Housing-shortage recovery | O1/O2 | Already weighed; market opportunity is not a moat | No standalone outcome |
| FactSet earnings-conversion gap | O2/O3 | **Under-argued outside basis:** definitions and normalization unavailable | Would lower O2 near-term margin if primary evidence later confirms it |
| Morningstar 26% FY2028 margin | O1 | **Under-argued:** definition and full schedule unavailable; predates latest filings | Would materially raise O1 earnings but cannot be quantified responsibly |
| Berkshire LEN purchases | None | **Earlier figure superseded:** latest Form 4 verified | Ownership signal only; no cash-flow or partition effect |
| Berkshire–Taylor Morrison acquisition | Conditions O1–O3 | **Previously missing; now verified** | Potential competitive erosion, but no quantified Lennar effect yet |
| Automated DCF/FCFE outputs | None | **Absent from earlier table; low-quality formulaic research** | Valuation diagnostics only; no outcome mechanism |

## Bridge

All effects are relative to the corrected **$85.2929** weighted value and change one convention at a time. They are diagnostics, not applied corrections. The five-year horizon calculation retains corrected P1–P5 owner cash and uses P6 cash with P5 ratios as the first perpetuity receipt.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Henry Fund | Discount at 9.86% instead of 9.39% | Value $79.93; **−$5.36** | FCFF/WACC is not the model’s owner-cash/equity basis |
| Henry Fund | Terminal growth 2.0% instead of 2.5% | $83.77; **−$1.52** | — |
| Henry Fund | Five explicit years instead of ten | $70.52; **−$14.77** | Exact Henry fiscal timing and interim cash-flow cells |
| Henry Fund | Terminal RONIC 11.72%; terminal reinvestment `g/RONIC × NOPAT` | $90.02; **+$4.73** | No structural moat supports adopting that excess return |
| Henry Fund | 260.3m shares instead of 237.9m | $77.95; **−$7.34** | — |
| Henry Fund | Its investment, debt, NCI and excess-cash adjustments | — | Current asset classifications cannot be reconciled to its appendix |
| LocalAlpha | 9.0% rate instead of 9.39% | $90.33; **+$5.04** | Starting reported FCF, growth path and net-debt bridge |
| SweetValueLab | 8.57% WACC instead of 9.39% equity hurdle | $96.64; **+$11.34** | WACC/FCF basis and model cash-flow cells |
| SweetValueLab | Five-year horizon | $70.52; **−$14.77** | Its 5-year FCF path and exit conventions |
| MarketFairValue | 10.1% rate instead of 9.39% | $77.46; **−$7.84** | Starting FCF/share count and stale August information set |
| MarketFairValue | Apply 15% blanket safety deduction | $72.50; **−$12.79** | The deduction is not an economic assumption |
| Morningstar | Full DCF method | — | Paywalled/inaccessible schedule, discount rate, share count and terminal assumptions |
| Simply Wall St | Two-stage FCFE | — | Discount rate, terminal convention and share count unavailable |
| Faircurve | Simulated forward EV/EBITDA | — | EBITDA multiple distribution cannot be translated into one DCF convention |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| C5 | O1–O5 | Unchanged | Unchanged; corrected ownership fact only |
| C6 | O1–O5 | Unchanged | Unchanged; competitor topic added without quantified model effect |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scale Flywheel | 25% | **$144.06** |
| O2 | Land-Light Continuity | 47% | **$75.01** |
| O3 | Demand Reset | 20% | **$58.08** |
| O4 | Architecture Reset | 6% | **$40.11** |
| O5 | Financial Failure | 2% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$85.29** |