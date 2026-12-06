# CRWV — Compare

No outside discrepancy supports changing the refute-corrected model. The probability-weighted value remains **$39.60 per share**. The only confirmed addition is the November 9 Wayve agreement, which strengthens the evidence that Weights & Biases can lead to CoreWeave Cloud usage but discloses no contract value, capacity, pricing, or margin sufficient to change P1’s probability or value.

All monetary figures below are USD billions except per-share amounts. Web sources were retrieved November 11, 2026 at approximately 18:10 CST unless otherwise noted. Figures marked sourced are copied from the cited source; derived figures were calculated in [05-compare-diagnostics.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261111T225602Z-d2fe/workings/05-compare-diagnostics.ps1).

## Basis of comparison

The comparison uses the refute-corrected model:

- Valuation date: November 11, 2026.
- Equity hurdle: 9.39%.
- Diluted shares: 616.370916 million.
- Excess assets: $2.184 billion.
- Debt: $46.873 billion.
- Weighted value: $39.595645 per share.
- Highest-probability outcome: P2 Fleet Harvest, 30%.
- Period 1 ends November 11, 2027; period 2 ends November 11, 2028.

Outside sources were ranked as follows:

1. SEC filings and company or counterparty documents were used to settle reported facts.
2. Professional equity research was considered for topics and valuation conventions, although Morningstar’s detailed report was inaccessible.
3. Transparent independent models—JT Capital, Sonde Markets and TON618—were used as diagnostic alternative methods.
4. Public consensus aggregators were used for consensus because direct FactSet, Bloomberg and sell-side estimate databases were unavailable.
5. News was used to identify topics, not to set probabilities or assumptions.
6. Price targets, AI summaries and unexplained aggregator outputs were not used in the DCF.

No current full sell-side report was publicly accessible. That limits comparison of detailed revenue, capex, financing and margin estimates. Public price targets were excluded under the policy.

## Outside research

### Consensus

The selected public consensus snapshot is Financial Modeling Prep data displayed by PerpEquities:

- FY2026 revenue $12.9 billion and EPS $(3.98).
- FY2027 revenue $26.4 billion and EPS $(2.02).
- FY2028 revenue $43.3 billion and EPS $1.01.

These are sourced facts about the aggregator’s displayed estimates, not verified GAAP forecasts. The site cautions that estimated EPS is often adjusted. Its separate financials page displays slightly different figures—FY2026 revenue $12.8 billion and EPS $(4.13), FY2027 revenue $26.5 billion and EPS $(2.19), and FY2028 revenue $42.9 billion and EPS $0.69—showing that the public feed is not a uniquely defined consensus series. [PerpEquities, “CoreWeave Stock Forecast,” Forecast table](https://perpequities.com/stocks/crwv-perp); [PerpEquities, “CoreWeave Financials,” analyst-estimate table and EPS definition](https://perpequities.com/stocks/crwv-perp/financials).

Other aggregators frame the uncertainty:

- QDD displays 2026–2028 revenue of $12.863 billion, $26.469 billion and $42.963 billion and EPS of $(3.86), $(2.02) and $0.76. [QDD Research, “CoreWeave—Analyst Expectations,” 2026–2028 table](https://www.qddresearch.com/us/crwv/).
- StockAnalysis displays FY2026 revenue of $13.03 billion, net income of $(2.64) billion and adjusted EPS of $(3.72); later years were not publicly accessible. [StockAnalysis, “CoreWeave Stock Forecast,” Analyst Forecasts and EPS-definition sections](https://stockanalysis.com/stocks/crwv/forecast/).
- Quotelinks still labels September 2026 as the current quarter and is stale following the third-quarter filing. [Quotelinks, “CRWV Forecast,” quarterly and annual forecast tables](https://www.quotelinks.com/forecast/crwv.html).

Because these feeds differ and their adjustments are incompletely disclosed, they are useful diagnostics but not primary evidence for correcting the model.

### Consensus rebasing

Period 1 was reconstructed from the selected FMP series:

\[
\text{Revenue}_{P1}
=(12.9-8.314)\times50/92+26.4\times315/365
=25.275953
\]

The $8.314 billion nine-month actual is consistent with CoreWeave’s filed year-to-date results. The 50/92 and 315/365 weights divide the period at December 31, 2026.

Using the FMP quarterly EPS series:

\[
\text{Q4 2026 EPS}=-3.98-(-1.11-1.03-1.27)=-0.57
\]

\[
\text{EPS}_{P1}=-0.57\times50/92-2.02\times315/365=-2.053070
\]

\[
\text{NI}_{P1}=-2.053070\times616.370916\text{m}=-1.265453
\]

Period 2 uses straight-day interpolation because public quarterly 2028 consensus was unavailable:

\[
\text{Revenue}_{P2}=26.4\times50/365+43.3\times316/366
=41.001138
\]

\[
\text{EPS}_{P2}=-2.02\times50/365+1.01\times316/366
=0.595310
\]

\[
\text{NI}_{P2}=0.595310\times616.370916\text{m}=0.366931
\]

The share-count difference is therefore removed from the consensus comparison. The remaining EPS gap is not necessarily a GAAP profitability gap because the aggregator does not disclose every adjustment.

CoreWeave’s filed FY2026 guidance is revenue of $13.0–$13.3 billion, making the selected $12.9 billion consensus stale or conservative relative to management’s latest range. That does not establish the FY2027 or FY2028 results. [CoreWeave, “Third Quarter 2026 Results,” Full-Year 2026 Outlook](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx); [SEC-filed earnings release, Full-Year 2026 Outlook and financial statements](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

## Outside valuation disagreements

### JT Capital Research

JT Capital reports a $118.65 DCF value and a $98–$119 valuation range. Its model uses a 12.1% discount rate, approximately $132 billion of 2030 revenue, roughly $258 billion of FY2027–FY2029 capex, and maintenance capex eventually converging toward approximately $40 billion of D&A. [JT Capital Research, “CoreWeave Update,” DCF, capex and valuation sections](https://jmtcapitalresearch.com/coreweave-crwv-update).

The discount rate and terminal capex convention can be reproduced as diagnostics. The $258 billion capex path cannot: CoreWeave says 2027 capex should be broadly in line with 2026 under a backlog-only construction policy but does not guide 2028–2029 capex. JT’s cumulative figure is therefore an outside judgment, not a primary-supported correction.

### Sonde Markets

Sonde’s June-based unlevered DCF reports a $124 base value using a 9% WACC, 3% terminal growth, 545.6 million shares and $29.6 billion of net debt. [Sonde Markets, “CoreWeave Research,” capital structure and DCF sections](https://sondemarkets.com/research/crwv/).

Its share and debt inputs are stale relative to the September quarter and September offering materials. The SEC prospectus supports 551.536602 million basic shares plus 64.834314 million gross dilutive securities, or 616.370916 million selected diluted shares. CoreWeave subsequently reported $46.873 billion of debt. [CoreWeave September 2026 prospectus supplement, pp. S-7 and S-11](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm); [SEC-filed Q3 earnings release, condensed balance sheets](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

### TON618 Capital

TON618 reports approximately $54 of DCF value and a $60 central valuation using a seven-year FCFF horizon, 12% WACC, 4% terminal growth, 560 million shares, approximately $53 billion of FY2032 revenue and a 54% adjusted EBITDA margin. [TON618 Capital, “CoreWeave Valuation,” assumptions, DCF and sensitivity sections](https://ton618capital.com/ton618-research/coreweave-valuation/).

Its WACC, terminal growth, horizon and share count can be isolated diagnostically. Its FCFF basis and adjusted EBITDA path cannot be directly reconciled with this run’s after-interest owner-cash-flow bridge without the complete annual debt, depreciation, tax and reinvestment schedules.

### Morningstar and other coverage gaps

Morningstar’s March 18, 2026 public article assigned CoreWeave a $97 fair value and no-moat rating. The detailed model, current share count, debt, discount rate, explicit horizon and terminal assumptions were inaccessible, so the $57.40 difference from this run cannot be causally bridged. [Morningstar, “CoreWeave Stock: Neocloud Leader in AI Compute, but Many Risks to Outlook,” Key Metrics and Bottom Line](https://www.morningstar.com/stocks/coreweave-stock-neocloud-leader-ai-compute-many-risks-outlook).

A.L. Capital’s page displays a $132 value while showing a pure DCF result of zero and a final value wholly dependent on analyst price targets. That method is outside the permitted evidence and valuation framework. [A.L. Capital Advisory, “CoreWeave Equity Research,” valuation-method table](https://alcapitaladvisory.com/research/equities/crwv.html).

## Major outside topics

### Wayve cross-sell

CoreWeave announced on November 9 that Wayve had begun using Weights & Biases and subsequently entered a multi-year agreement to use CoreWeave Cloud and NVIDIA Blackwell systems for AI-driver training. This was missing from the earlier outside-topic table. It is direct evidence of a W&B-to-cloud conversion mechanism and therefore supports P1’s platform mechanism.

The announcement omits dollar value, capacity, minimum purchases, pricing and margin. It cannot establish materiality relative to CoreWeave’s $55.6 billion backlog or justify changing P1’s probability. [CoreWeave, “CoreWeave to Power Wayve’s AI Driver Training in Multi-Year Agreement,” entire announcement](https://investors.coreweave.com/news/news-details/2026/CoreWeave-to-Power-Wayves-AI-Driver-Training-in-Multi-Year-Agreement/default.aspx).

### Partner Network

CoreWeave’s Partner Network connects Exa, Parallel and You.com through a shared search layer. It supports the proposition that complementary services can make the platform more useful, but the announcement provides neither economics nor evidence that competitors cannot obtain similar complements. It is evidence for P1’s operating mechanism, not a new moat or a valuation input. [CoreWeave, “CoreWeave Partner Network Accelerates the Path to AI Innovation,” product and partner descriptions](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Partner-Network-Accelerates-the-Path-to-AI-Innovation/default.aspx).

### Funding stress

Axios reported roughly 1,100-basis-point five-year CDS pricing and quoted Goldman Sachs estimating 13.5%–15% unsecured funding. Those market observations identify refinancing risk but do not describe the secured, contract-backed project financing used in the model. [Axios, “AI boom gets a CoreWeave credit warning”](https://www.axios.com/2026/10/16/ai-coreweave-bonds-debt); [Axios, “Goldman pushes back on CoreWeave debt fears”](https://www.axios.com/2026/10/20/ai-debt-coreweave-goldman).

The primary evidence shows the August delayed-draw term facility at SOFR plus 5.5%, secured by project assets and subject to a 1.35-times debt-service-coverage covenant. A prospective lower-spread facility discussed by management was not yet closed. The model already assigns deterioration in financing availability to P3–P5, including a separate restructuring outcome; the news does not establish a calculation or assumption error. [CoreWeave Form 8-K filed August 7, 2026, Item 1.01](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm).

## Findings and corrections

No modeled value or probability was changed. C7 adds Wayve to the topic register, with no numerical effect. Consensus differences remain unresolved diagnostics because the EPS basis and full forecast mechanics are unavailable.

## Source register

| Quality | Publisher and source | Precise locator | Use |
|---|---|---|---|
| Primary filing | SEC, CoreWeave September 2026 prospectus supplement | pp. S-7 and S-11 | Basic and gross dilutive securities |
| Primary filing | SEC-filed CoreWeave Q3 earnings release | Outlook; condensed balance sheets; year-to-date statements | Guidance, debt, actual revenue |
| Primary filing | CoreWeave August 7 Form 8-K | Item 1.01 | DDTL rate, security and covenant |
| Primary company | CoreWeave, Wayve agreement | Entire November 9 announcement | W&B-to-cloud conversion |
| Primary company | CoreWeave, Partner Network announcement | Partner and integration descriptions | Ecosystem topic |
| Primary counterparty | Core Scientific Q3 Form 10-Q | Customer concentration and contracted-capacity disclosures | Delivery and counterparty dependence |
| Professional research | Morningstar, March 18 article | Key Metrics; Bottom Line | No-moat classification and stated fair value; detailed method unavailable |
| Independent research | JT Capital Research | DCF; Capex and D&A; Valuation | Alternative discount rate, capex and terminal convention |
| Independent research | Sonde Markets | Capital structure; DCF | Alternative rate, growth, shares and debt |
| Independent research | TON618 Capital | Assumptions; DCF; sensitivity | Alternative horizon, rate, growth and shares |
| Aggregator | PerpEquities/FMP | 2026–2028 forecast table; quarterly EPS table | Selected public consensus |
| Aggregator cross-check | QDD Research | Analyst Expectations table | Consensus-range check |
| Aggregator cross-check | StockAnalysis | Analyst Forecasts; EPS definition | FY2026 cross-check and adjusted-EPS warning |
| News lead | Axios | October 16 and October 20 reports | Funding-market topic only |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | FMP consensus implies period-1 revenue of $25.276 billion versus $25.261 billion weighted and $26.787 billion in P2; period 2 is $41.001 billion versus $34.650 billion weighted and $39.000 billion in P2. FY2026 consensus is below the latest company guidance; FY2027–2028 assumptions are undisclosed. Aggregator quality. | Unresolved | No | Not computable: revenue alone does not specify margins, capex, working capital or financing. |
| C2 | Outside discrepancy | Rebased consensus EPS is $(2.053) in period 1 and $0.595 in period 2, versus P2’s $(2.346) and $(0.852). FMP warns estimated EPS may be adjusted but does not identify the excluded items. Aggregator quality. | Unresolved | No | Not computable: the adjusted-to-GAAP basis is undisclosed. |
| C3 | Outside discrepancy | JT Capital’s $118.65 DCF uses 12.1%, about $132 billion 2030 revenue and about $258 billion of FY2027–FY2029 capex. Primary evidence supports neither the exact cumulative capex nor the 2030 revenue figure. Independent-research quality. | Unresolved | No | Diagnostic only: rate −$11.65; terminal capex equal to D&A +$0.79. Full effect N/C. |
| C4 | Outside discrepancy | Sonde uses 545.6 million shares and June net debt of $29.6 billion; the latest primary evidence supports 616.370916 million diluted shares and $46.873 billion debt. Independent research with stale factual inputs. | Rejected | No | If only shares were substituted: P1 +$14.40; P2 +$8.61; P3 +$0.37; P4/P5 $0.00; weighted +$5.14. Debt effect N/C because Sonde uses FCFF and a different balance-sheet date. |
| C5 | Outside discrepancy | TON618 uses a seven-year horizon, 12% WACC, 4% terminal growth and 560 million shares. These are valuation conventions, not primary-supported factual corrections. Independent-research quality. | Unresolved | No | Diagnostic only: rate −$11.35; growth +$4.58; shares +$3.99; horizon −$5.93. |
| C6 | Outside discrepancy | Morningstar’s March 2026 $97 fair value is $57.40 above this run, but the detailed assumptions and current balance-sheet treatment were inaccessible. Professional-research quality with a material coverage gap. | Unresolved | No | Raw outside-minus-model difference +$57.40; causal per-share effect not computable. |
| C7 | Outside discrepancy | The earlier topic table omitted the November 9 Wayve multi-year agreement. Primary company evidence confirms W&B-to-cloud conversion but provides no contract economics. Add it as supporting evidence for P1, without changing the outcome. | Confirmed | Yes | P1/P2/P3/P4/P5 $0.00; weighted $0.00. Indirect effect cannot be quantified from disclosed terms. |
| C8 | Outside discrepancy | News-market indicators imply expensive unsecured financing, while the filed DDTL is secured at SOFR +5.5% with a 1.35-times coverage covenant. The model already separates secured operating paths from impaired financing and restructuring. | Rejected as an incremental model error | No | Not computable without a sourced refinancing mix; no change to any outcome. |

## Consensus

Derived amounts; revenue and net income are USD billions. “Weighted model” is the probability-weighted schedule, not a separate outcome.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1: to 2027-11-11 | Public consensus, rebased | 25.275953 | (1.265453) | (2.053070) |
| 1: to 2027-11-11 | Probability-weighted model | 25.261135 | (1.527488) | (2.478195) |
| 1: to 2027-11-11 | P2 Fleet Harvest | 26.787435 | (1.446081) | (2.346121) |
| 2: to 2028-11-11 | Public consensus, rebased | 41.001138 | 0.366931 | 0.595310 |
| 2: to 2028-11-11 | Probability-weighted model | 34.650000 | (0.955665) | (1.550470) |
| 2: to 2028-11-11 | P2 Fleet Harvest | 39.000000 | (0.525377) | (0.852371) |

## Gaps

Gap equals consensus net income minus P2 net income. Scale equals the revenue gap multiplied by P2’s modeled net margin. The residual is labeled margin/basis because undisclosed adjusted-EPS exclusions prevent a clean split.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1: to 2027-11-11 | +0.180628 | 0.000 quantified after share rebasing; hidden adjusted basis N/C | +0.081595, using P2’s −5.398% net margin | +0.099033 residual, including any undisclosed basis |
| 2: to 2028-11-11 | +0.892308 | 0.000 quantified after share rebasing; hidden adjusted basis N/C | −0.026958, using P2’s −1.347% net margin | +0.919266 residual, including any undisclosed basis |

Each quantified row adds exactly: basis + scale + residual = net income gap.

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Wayve W&B-to-cloud conversion | P1 Platform Flywheel | **Missing previously.** November 9 primary announcement confirms a multi-year cloud agreement following W&B use; economics undisclosed. | Adopted as topic evidence only; no probability or value change. |
| Partner Network/search ecosystem | P1 | **Missing previously.** Primary announcement identifies Exa, Parallel and You.com integration but gives no economics or exclusive barrier. | Supports P1 mechanism; no quantified change. |
| Older-GPU renewals and paid-off fleet | P2 Fleet Harvest; P3 Capital Treadmill | Already weighed. Renewal economics remain undisclosed. | Better renewal evidence would raise P2 relative to P3; failed renewals would do the reverse. |
| Secured project finance versus unsecured-market stress | P1–P5 | Already weighed. Filed DDTL terms support secured funding; prospective lower-spread facility remains unclosed. | A failure to refinance would shift probability toward P3/P5; no new primary evidence establishes that branch. |
| Customer deposits and prepayments | P1–P3, P5 | Already weighed from filings and announcements. | Changes owner funding and liquidity, not contract profitability by itself. |
| Gross and noncash capex | P1–P3, P5 | **Under-argued externally.** Independent estimates differ, but only 2026 guidance and broad 2027 direction are primary-supported. | A sourced higher cash-capex path would reduce P1–P3 values and increase P3/P5 probability. |
| Hyperscaler self-build and neocloud competition | P3, P4 | Already weighed. Outside commentary supplies no primary evidence of a newly lost material contract. | Greater substitution would lower renewal growth and margins. |
| Management target for positive adjusted net income in 2028 | P1–P3 | Already weighed; no complete GAAP reconciliation or owner-cash implication is supplied. | Does not establish positive owner cash flow. |
| Power, permitting and delivery timing | P4 Capacity Mismatch; P5 Debt Restructuring | Already weighed in company risk disclosures. | Delays weaken revenue timing while debt and interest continue. |
| Core Scientific concentration and buildout | P4, P5 | **Under-argued previously.** Core Scientific reports CoreWeave as 84% of revenue, 590 MW leased and 485 MW billable, leaving construction exposure; no CoreWeave breach is reported. | Delivery failure would worsen P4/P5; current evidence does not establish one. |
| Forge, Omni and managed-inference expansion | P1, P3 | Already weighed. Product expansion is evidenced, but durable margin and cross-sell economics are not. | Better disclosed conversion and margin would support P1; acquisition spending alone does not. |

## Bridge

Each effect is a one-at-a-time diagnostic applied to the refute-corrected $39.595645 weighted value. None is applied to the model.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| JT Capital, stated DCF $118.65 | Equity hurdle 9.39% → 12.1% | −$11.65 | Different revenue, annual capex, FCFF basis and financing |
| JT Capital | Terminal capex → D&A | +$0.79 | Outside maintenance/replacement-capex schedule |
| Sonde, stated base $124 | Equity hurdle 9.39% → 9.0% | +$2.56 | Different FCFF basis and June balance sheet |
| Sonde | Terminal growth of every outcome → 3.0% | +$0.28 | Outcome-specific terminal economics differ |
| Sonde | Shares 616.370916m → 545.6m | +$5.14 | The outside share count is stale |
| Sonde | June net debt $29.6bn | N/C | Cannot substitute consistently into this run’s after-interest owner-cash model |
| TON618, stated DCF about $54 | Equity hurdle 9.39% → 12.0% | −$11.35 | Different FCFF, EBITDA and debt schedules |
| TON618 | Terminal growth of every outcome → 4.0% | +$4.58 | No primary evidence supports 4% across all outcomes |
| TON618 | Shares 616.370916m → 560m | +$3.99 | The outside share count is stale |
| TON618 | Explicit horizon 10 years → 7 years, terminal at year 7 | −$5.93 | Different revenue and margin path |
| Morningstar, stated March fair value $97 | No isolated convention available | N/C | Discount rate, horizon, terminal return, share count and current debt were inaccessible |
| A.L. Capital, displayed value $132 | No permitted bridge | N/C | Displayed value is driven entirely by outside price targets; page reports pure DCF of zero |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C7 | P1 | 17% → 17% | $111.02 → $111.02 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| P1 | Platform Flywheel | 17% | $111.02 |
| P2 | Fleet Harvest | 30% | $66.41 |
| P3 | Capital Treadmill | 28% | $2.85 |
| P4 | Capacity Mismatch | 17% | $0.00 |
| P5 | Debt Restructuring | 8% | $0.00 |
|  | **Probability-weighted value** | **100%** | **$39.60** |