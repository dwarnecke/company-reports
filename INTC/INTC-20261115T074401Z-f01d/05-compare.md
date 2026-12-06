# Intel Corporation (INTC) — Compare

Valuation date: **November 15, 2026**. Security: Intel Corporation common stock, Nasdaq Global Select Market, ticker INTC.

## Findings and corrections

The refute-stage value was **$16.3417 per share**. Two facts were wrong or incomplete:

- The model’s **5,378 million diluted-share proxy was too low**. Intel’s latest guidance calls for approximately **5,440 million Q4 diluted shares**, reflecting a full quarter of the August offering. I replaced the proxy with 5,440 million [S/J].
- The model’s NCI assumption—5.7% of positive consolidated income and zero during losses—ignored Intel’s explicit expectation of approximately **$1.1 billion of NCI in both 2027 and 2028**. I applied that guidance to periods 1 and 2 of O1–O4 [S/D]. O5 remains a separate claim-restructuring mechanism.

These corrections reduce the probability-weighted value to **$15.8688 per share**:

- Near-term NCI correction: **−$0.2899**
- Share-count correction: **−$0.1829**
- Total change: **−$0.4729**

No outcome or probability changed. Outside forecasts do not supply primary evidence for doing so.

### Consensus disagreement

MarketScreener’s quarterly series produces the following day-weighted consensus [D]:

- Period 1 revenue is **$67.397 billion**, only $397 million above O2’s $67.000 billion, but net income is **$6.606 billion** versus O2’s corrected $2.183 billion.
- Period 2 revenue is **$81.800 billion** versus O2’s $71.655 billion, while net income is **$12.137 billion** versus $3.974 billion.

The period-1 earnings disagreement is therefore almost entirely margin, not scale. Only **$13 million** of the $4.423 billion net-income gap is attributable to revenue at O2’s net margin. Period 2 has a larger scale component, but **$7.600 billion** of its $8.163 billion gap remains a margin/below-operating-line residual.

The consensus source has important limitations:

- Its Q4 2026 quarterly net-income estimate is **$979.5 million**, while Intel’s GAAP EPS guidance of $0.10 on 5.44 billion shares implies approximately **$544 million** [D].
- Its FY2026 annual estimate, less Intel’s filed YTD result, implies $847 million of Q4 net income—$132.5 million below its own quarterly estimate.
- Its 2027 quarterly estimates sum to $68.766 billion of revenue and $7.294 billion of net income, versus annual estimates of $69.132 billion and $7.350 billion.
- MarketScreener separately lists 49 recommendation analysts, but does not disclose how many contributors underlie each financial estimate or their methods.

Accordingly, the consensus margin recovery remains unresolved and is not adopted. Intel’s primary evidence is mixed: DCAI demand and recent margins are strong, but Q4 gross-margin guidance falls to 37.1%, the company expects roughly 10% lower PC units in 2027, supply remains constrained, and 2027 gross capex will rise strongly.

### NCI correction

Intel expects Q4 2026 NCI of approximately $250 million and approximately $1.1 billion in both 2027 and 2028. Rebased to the model periods [D]:

\[
P1\ NCI=250\times\frac{41}{91}+1{,}100\times\frac{324}{364}
=1{,}091.758\text{ million}
\]

\[
P2\ NCI=1{,}100\times\frac{40}{364}+1{,}100\times\frac{324}{364}
=1{,}100.000\text{ million}
\]

The prior modeled NCI and incremental deductions were:

| Outcome | Modeled P1 NCI | P1 addition | Modeled P2 NCI | P2 addition |
|---|---:|---:|---:|---:|
| O1 | $241.596m | $850.162m | $384.792m | $715.208m |
| O2 | $186.671m | $905.087m | $289.236m | $810.764m |
| O3 | $126.630m | $965.129m | $0 | $1,100.000m |
| O4 | $0 | $1,091.758m | $0 | $1,100.000m |

For each operating outcome:

\[
\Delta V_{\text{NCI}}=
\frac{
-\Delta NCI_1/1.0956-\Delta NCI_2/1.0956^2
}{5{,}378}
\]

This resolves the near-term portion of refute finding R6. Intel still does not disclose an outcome-specific Arizona SCIP distribution schedule beyond 2028, so the terminal NCI limitation remains.

### Diluted shares

The earlier 5,378 million figure combined the October 23 cover-page count of 5,315 million with the Q3 dilutive effect of 63 million. Intel subsequently provided a more directly applicable estimate of approximately **5.44 billion fully diluted Q4 shares**. The revised value is:

\[
V_{\text{final}}=V_{\text{after NCI}}\times\frac{5{,}378}{5{,}440}
\]

The outside sources’ share counts are less current:

- MarketScreener uses 5,315 million.
- QSILabs uses 5,505 million by including 132 million escrowed shares and 58 million awards while separately adding expected government cash.
- Morningstar’s January report used 5,100 million.

Intel’s current management guidance is the best-supported common denominator for this run.

## Outside valuation research

### Current Morningstar

Morningstar’s November 6 analysis reports an **$85 fair value**, no moat, Very High uncertainty, approximately 17% five-year revenue CAGR, 12% ten-year CAGR, and GAAP gross margin rising from 40% in 2026 to 57.5% in 2035 [outside analyst judgment].

The no-moat conclusion is already reflected in the refute-stage terminal-return correction: no operating outcome assumes marginal returns above `r=9.56%` after period 10. It therefore causes no additional model change.

The 12% ten-year growth and 57.5% gross-margin assumptions are materially above the model. Intel’s statement that it has “line of sight” to long-term double-digit growth supports investigating the mechanism, but does not verify Morningstar’s magnitude, duration, capex, operating-expense or owner-cash conversion. The current Morningstar page does not disclose its updated discount rate, share count or complete cash-flow schedule, so its $85 fair value cannot be fully bridged.

### QSILabs

QSILabs’ November 2 report gives a **$17.55 DCF fair value** using:

- FCFF through 2035;
- 14.04% WACC and 15.4% cost of equity;
- 2.5% terminal growth;
- 5,505 million diluted shares;
- $16.6 billion deducted for minority interests;
- $2.6 billion added for expected government escrow payments;
- 2027 revenue of $69.2 billion, 17% operating margin and $26 billion gross capex.

The report is transparent but self-published. Its value is not used as validation or an input. Its $26 billion 2027 capex is directionally supported by Intel’s statement that spending will rise strongly from $20 billion in 2026, but Intel has not guided to that exact amount. Its 2027 operating margin and Foundry path remain outside assumptions.

QSILabs’ FCFF/WACC framework cannot be substituted directly into this run’s FCFE/owner-cash framework. Using its compatible 15.4% cost of equity as a diagnostic would reduce the weighted value by $5.29, but policy requires the common 9.56% hurdle, so the diagnostic is not applied.

### Archival Morningstar report

Morningstar’s January 23 report is stale: it predates Intel’s 2026 results, offering and latest outlook. It nevertheless discloses a complete method—9.0% cost of equity, 8.5% WACC, year-10 perpetuity, terminal RONIC equal to WACC and 5,100 million shares. Those conventions are bridged below but not applied.

### Sell-side coverage gap

An MT Newswires headline reports that BofA raised its server-CPU outlook on agentic-AI demand and supply visibility, but the underlying note is subscription-gated. No estimates, causal model or assumptions could be inspected. Intel’s primary evidence independently confirms strong server demand and supply constraints, and those conditions were already assigned to O1, O2 and O4. The inaccessible note carries no probability or valuation weight.

## Source quality and evidence register

Quality ranking:

1. **SEC filings and Intel releases—primary evidence.** Used to settle shares, NCI, guidance, liquidity and operating facts.
2. **Current Morningstar analyst research.** Current and analyst-authored, but the accessible public text lacks full valuation inputs.
3. **Archival Morningstar full report.** Detailed methodology, but stale.
4. **QSILabs independent DCF.** Transparent and current, but self-published and dependent on unverified operating assumptions.
5. **MarketScreener aggregator.** Useful for consensus diagnostics, but internally inconsistent and without contributor-level methods.
6. **Gated BofA/MT Newswires item.** Coverage gap; headline only.

All sources were retrieved **November 15, 2026, approximately 03:00 CST**.

- **SEC, Intel Corporation, Form 10-Q for the quarter ended September 26, 2026**, cover page; statements of operations p. 3; Note 4 pp. 12–13; Notes 11 and 14; MD&A pp. 38–43. The cover reports 5,315 million shares outstanding on October 23; Note 4 reports 63 million Q3 dilutive shares. [Filing](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
- **Intel, “Intel Reports Third-Quarter 2026 Financial Results,” October 29, 2026**, Business Outlook and GAAP reconciliation: $15–$16 billion Q4 revenue, 37.1% GAAP gross margin and $0.10 GAAP diluted EPS. [SEC-filed release](https://www.sec.gov/Archives/edgar/data/50863/000005086326000188/q326earningsrelease.htm)
- **Intel, “Q3 2026 Prepared Remarks,”** “Turning to outlook” and capex sections, pp. 3–4: server CPU units, PC outlook, 5.44 billion Q4 diluted shares, $250 million Q4 NCI, $1.1 billion 2027/2028 NCI and strongly higher 2027 capex. [Prepared remarks](https://d1io3yog0oux5.cloudfront.net/_ae41de1e3c92a2d70014908a6d92f612/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf)
- **MarketScreener, “Financials Intel Corporation,”** projected annual and quarterly income statements, cash-flow forecast and analyst-consensus sections. [Consensus data](https://www.marketscreener.com/quote/stock/INTEL-CORPORATION-4829/finances/)
- **Morningstar, Brian Colello, “Intel Shares Are Down 40% Since Earnings. Is the Stock a Buy Now?”, November 6, 2026**, Fair Value Estimate and Economic Moat Rating sections. The indexed public text was available, but direct full-page access returned a 403 response; updated discount and share inputs are therefore a disclosed coverage gap. [Article](https://www.morningstar.com/stocks/intel-shares-are-down-40-since-earnings-is-stock-buy-now)
- **Morningstar Equity Analyst Report, January 23, 2026**, pp. 1 and 12–18: $32 fair value, forecast statements, 5,100 million shares, 9.0% cost of equity, 8.5% WACC, year-10 perpetuity and methodology. [Report](https://invest.firstrade.com/ms/equity_reports/sr/2026/0P000002X8_20260122_RT.pdf)
- **QSI Labs Research, “Intel Stock Q3 2026: Data Center Sales Jump 78% but a Weak Q4 Guide Sinks the Shares,” November 2, 2026**, pp. 14–17: forecasts, valuation bridge and DCF method. [Report](https://www.quantitativesuperintelligencelabs.com/research/intel-stock-q3-2026-earnings-data-center-foundry/intel-stock-q3-2026-earnings-data-center-foundry.pdf)
- **MT Newswires/MarketScreener, “BofA Raises Server CPU Market Outlook on Agentic AI Demand, Chip Supply Visibility,” November 13, 2026.** Only the headline and publication metadata were accessible. [Gated item](https://www.marketscreener.com/news/bofa-raises-server-cpu-market-outlook-on-agentic-ai-demand-chip-supply-visibility-ce785eded98df027)

The decimal calculation script tested `0.1 + 0.2 = 0.3` and reproduced all values from the stated inputs.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | **MarketScreener consensus, data aggregator:** period-1 revenue is only $0.397bn above O2, but net income is $4.423bn higher. Its quarterly and annual series do not reconcile, and Q4 net income exceeds Intel’s GAAP-guidance implication by $435.5m. Primary evidence supports strong server demand but not the implied consolidated margin recovery. | Unresolved | No | O1–O5 and weighted effect cannot be computed because the source provides no segment margin, NCI, reinvestment or financing schedule. |
| **C2** | Outside discrepancy | The outside earnings gap prompted rechecking NCI. **Intel primary evidence** expects approximately $250m in Q4 2026 and $1.1bn in both 2027 and 2028. The model used only 5.7% of positive consolidated NI and zero during losses. Replace P1/P2 NCI in O1–O4 with the day-rebased management amounts; retain O5’s separate restructuring claims. | Confirmed | Yes | **Estimate:** O1 −$0.2551; O2 −$0.2792; O3 −$0.3342; O4 −$0.3557; O5 $0.00; weighted **−$0.2899**. |
| **C3** | Outside discrepancy | MarketScreener uses 5.315bn shares and January Morningstar uses 5.100bn; the model used 5.378bn. **Intel primary guidance** now expects approximately 5.440bn Q4 diluted shares. Replace 5.378bn with 5.440bn. | Confirmed | Yes | **Estimate, after C2:** O1 −$0.3210; O2 −$0.2345; O3 −$0.1984; O4 −$0.0027; O5 $0.00; weighted **−$0.1829**. |
| **C4** | Outside discrepancy | **Current Morningstar analyst research:** $85 fair value, 12% ten-year revenue CAGR and 57.5% 2035 gross margin. Intel’s long-term growth commentary identifies the topic, but no primary contract, segment schedule or reinvestment evidence verifies those magnitudes. Current rate, share count and full cash-flow schedule were inaccessible. | Unresolved | No | O1–O5 and weighted full-path effects cannot be computed. The disclosed no-moat terminal convention has **$0.00** effect because refute already removed terminal excess returns. |
| **C5** | Outside discrepancy | **QSILabs self-published DCF:** $17.55 using FCFF, 14.04% WACC, 15.4% cost of equity, terminal after 2035, 2.5% growth, 5.505bn shares and a separate $16.6bn minority-interest deduction. Primary evidence supports the balance-sheet figures and heavy capex, but not its rate or full operating path; its minority/share conventions differ from this model. | Partly confirmed | No | Full O1–O5 effects are not computable from its single blended FCFF path. Isolated weighted diagnostics: rate −$5.2889; horizon −$0.3201; growth +$0.0005; shares −$0.1874. |
| **C6** | Outside discrepancy | **January Morningstar full report:** $32 fair value using 9.0% cost of equity, 8.5% WACC, 5.100bn shares and year-10 perpetuity. The method is disclosed but predates the 2026 offering, current results and outlook. | Rejected as current evidence | No | Isolated weighted diagnostics: cost equity +$1.0658; terminal RONIC +$0.1036; shares +$1.0579; horizon $0.00. Full O1–O5 effects cannot be computed without rebuilding its stale FCFF path. |

## Consensus

USD billions except EPS. Consensus uses quarterly estimates re-based to the model dates; EPS uses the corrected 5.440 billion shares.

| Period | Series | Revenue | Net income attributable to common | EPS |
|---|---|---:|---:|---:|
| **P1 ending 2027-11-15** | MarketScreener quarterly consensus | $67.397 | $6.606 | $1.214 |
| **P1 ending 2027-11-15** | Probability-weighted model | $64.695 | $0.872 | $0.160 |
| **P1 ending 2027-11-15** | O2 Product engine | $67.000 | $2.183 | $0.401 |
| **P2 ending 2028-11-15** | MarketScreener quarterly consensus | $81.800 | $12.137 | $2.231 |
| **P2 ending 2028-11-15** | Probability-weighted model | $66.481 | $0.835 | $0.154 |
| **P2 ending 2028-11-15** | O2 Product engine | $71.655 | $3.974 | $0.731 |

## Gaps

Consensus net income less corrected O2 net income, USD billions. No separately quantified basis adjustment is available because MarketScreener does not disclose investment income, NCI or other below-EBIT components. The residual margin column therefore contains operating-margin, tax, interest, NCI and any unreported basis differences.

| Period | Net income gap | Basis | Scale | Margin/residual |
|---|---:|---:|---:|---:|
| **P1** | $4.423 | $0 quantified; other basis not computable | $0.013 | $4.410 |
| **P2** | $8.163 | $0 quantified; other basis not computable | $0.563 | $7.600 |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Agentic-AI/server CPU expansion | O1, O2, O4 | Already weighed. Intel expects industry server units to grow more than 30% in 2027, but demand exceeds substrate and manufacturing supply. The gated BofA note is **missing** beyond its headline. | Higher DCAI volume supports O1/O2; inability to supply or share loss supports O4. No probability change without Intel-specific share and margin evidence. |
| 2027 PC and memory downturn | O1–O4 | Already weighed. Intel expects approximately 10% lower 2027 PC units and more pronounced first-half weakness. | Reduces CCPG volume and mix in every operating outcome; not a separate outcome. |
| Consensus earnings recovery | Primarily O1/O2 | **Under-argued.** MarketScreener supplies estimates but no causal margin, reinvestment or NCI schedule. | Adopting it would materially raise O1/O2 margins, but cannot be translated into owner cash without the missing bridge. |
| External 18A-P/14A customers | O1 versus O2–O4 | Already decisive. Intel still discloses evaluations and PDK progress but no qualifying recurring external wafer order with volume and price. | A binding economic order raises O1; absence through 2027 supports O2–O4. |
| Foundry yield, utilization and break-even | O1, O2, O4 | Already weighed. Intel reports 15% Intel 3 and 40% Intel 18A cost reductions since Q1, but Foundry still lost $1.9bn in Q3. | Sustained cost-per-good-die and utilization evidence would change the relevant operating paths. |
| 2027 capex and substrate commitments | O1–O5 | Already weighed. Intel says gross capex will rise strongly from $20bn; MarketScreener estimates $27.833bn and QSILabs $26bn. Intel also disclosed $3.3bn of subsequent substrate funding due by end-2027. | Customer-backed investment supports O1; unsupported spending increases O4/O5 risk. Exact outside amounts are not adopted. |
| 2027–28 NCI | O1–O4 | **Missing from the model; confirmed by primary evidence.** | Applied as C2, reducing weighted value by $0.2899. |
| Diluted shares after offering | O1–O5 | **Earlier baseline wrong.** Intel guides to approximately 5.44bn Q4 diluted shares. | Applied as C3, reducing weighted value by $0.1829. |
| Morningstar 12% ten-year growth and 57.5% gross margin | O1/O2 | **Under-argued.** Intel’s long-term commentary names the opportunity but does not verify the outside magnitude or owner-cash conversion. | Would steepen O1/O2 revenue and margins; no probability or value change without primary operating evidence. |
| NVIDIA, Google, Oracle and RadixArk collaborations | O2; potentially O1 only with wafer orders | Already weighed. Announcements show product or software collaboration but disclose no minimum revenue, margin, backlog or leading-edge wafer commitment. | Supports product demand inside O2; does not establish O1 Foundry scale. |
| Fab 28 accident | O1–O4 | Already weighed. Intel estimates roughly $300m Q4 revenue and 200bp gross-margin effects, with possible Q1 impact. | Temporary period-1 condition, not a new outcome. |
| Minority-interest valuation convention | O1–O5 | **Under-argued externally and internally.** QSILabs subtracts $16.6bn of minority interests; this run deducts NCI in common income. Intel provides no outcome-specific claim valuation. | A separate balance-sheet deduction would double count unless forecast NCI were removed; not adopted. |

## Bridge

Effects are on the corrected **$15.8688 probability-weighted value** and are diagnostics only.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Current Morningstar, $85 fair value | Apply no-moat terminal return no greater than `r` | $0.00 | Already reflected in O1–O4 terminal economics. |
| Current Morningstar | Replace model path with 12% ten-year revenue CAGR and 57.5% 2035 gross margin | — | Missing segment revenue, OpEx, tax, capex, D&A, working capital, NCI and financing schedules. |
| Current Morningstar | Discount rate and diluted shares | — | Updated inputs were not disclosed in the accessible article. |
| QSILabs, $17.55 DCF | Change FCFE discount rate from 9.56% to its disclosed 15.4% cost of equity | **−$5.29** | Its 14.04% FCFF WACC cannot be inserted directly into owner cash. |
| QSILabs | Move terminal from model period 10 to period 9, approximately aligning with its 2035 endpoint | **−$0.32** | — |
| QSILabs | Use 2.5% terminal growth in O4 instead of 2.0%; O1–O3 already use 2.5% | **+$0.0005** | — |
| QSILabs | Change shares from 5.440bn to 5.505bn | **−$0.19** | Does not include its paired $2.6bn expected-government-cash convention. |
| QSILabs | Replace flow-based NCI with a separate $16.6bn minority-interest deduction | — | Requires removing NCI from forecast earnings and valuing each minority claim without double counting. |
| January Morningstar, $32 fair value | Change cost of equity from 9.56% to 9.0% | **+$1.07** | — |
| January Morningstar | Change terminal RONIC to its 8.5% WACC | **+$0.10** | — |
| January Morningstar | Change shares from 5.440bn to 5.100bn | **+$1.06** | Stale denominator predating the offering. |
| January Morningstar | Year-10 perpetuity | $0.00 | Same explicit horizon as this model. |
| January Morningstar | Substitute 8.5% FCFF WACC for the FCFE hurdle | — | Requires rebuilding enterprise cash flow, debt and interest rather than changing one rate. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | External scale | 18% | **$27.8425** |
| **O2** | Product engine | 32% | **$20.3394** |
| **O3** | Fab-lite reset | 25% | **$17.2089** |
| **O4** | Capital drag | 20% | **$0.2316** |
| **O5** | Forced restructuring | 5% | **$0.0000** |
| **Total** | Probability-weighted scenario value | **100%** | **$15.8688** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| **C2** | O1 | 18% → 18% | $28.4186 → $28.1635 |
| **C2** | O2 | 32% → 32% | $20.8531 → $20.5739 |
| **C2** | O3 | 25% → 25% | $17.7415 → $17.4073 |
| **C2** | O4 | 20% → 20% | $0.5900 → $0.2343 |
| **C2** | Weighted | 100% → 100% | $16.3417 → $16.0518 |
| **C3** | O1 | 18% → 18% | $28.1635 → $27.8425 |
| **C3** | O2 | 32% → 32% | $20.5739 → $20.3394 |
| **C3** | O3 | 25% → 25% | $17.4073 → $17.2089 |
| **C3** | O4 | 20% → 20% | $0.2343 → $0.2316 |
| **C3** | Weighted | 100% → 100% | $16.0518 → $15.8688 |