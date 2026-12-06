# Alphabet (GOOGL) — Compare

**Valuation date:** November 9, 2026  
**Security:** Alphabet Inc. Class A common stock, Nasdaq Global Select Market, ticker GOOGL  
**Corrected scenario value entering this stage:** **$220.89 per diluted share**  
**Diluted shares:** 12,460.458 million

No outside disagreement produced a primary-evidence-supported change to an outcome, probability, or valuation. The outcome values and weighted value therefore remain unchanged.

The earlier outside-topic table was incomplete in two respects:

- OpenAI models are now being distributed through Google Cloud.
- Anthropic disclosed a large, substantially non-cancelable Google hosting commitment and additional planned TPU purchases.

Both topics have been added. Neither is added again to modeled revenue because the model already used Alphabet’s aggregate Cloud backlog and signed-contract evidence; doing so would double count them.

`F` denotes a sourced fact, `D` a derived calculation, and `J` a judgment. All linked sources were retrieved November 9, 2026, at approximately 14:50 CST.

## Source quality and alignment

| Source | Quality | Date alignment and use |
|---|---|---|
| Alphabet filings, announcements and earnings call; Anthropic S-1/A | **Primary—highest** | Controls factual adoption, contracts, reported results and management guidance. |
| BofA Global Research, October 30, 2025; CMB International, April 30, 2026 | **Sell-side** | Detailed but stale relative to Q3 2026, the capital raise and revised capex guidance. Used only to identify historical disagreements. [BofA, Exhibit 4 and valuation exhibits](https://research1.ml.com/C/?q=qiC1JjQU9WTkMuOW1ufetQ); [CMBI, Figure 4 and forecast table](https://hk-official.cmbi.info/upload/0b145bd2-a5ab-429d-9c4a-7ff95bde9249.pdf). |
| Morningstar, current article | **Independent equity research** | Current $433 fair value and moat conclusion are accessible, but the Alphabet-specific WACC, horizon, terminal assumptions and share count are not. This is a disclosed coverage gap. [Morningstar, “Alphabet: An Undervalued Stock to Buy That Even Warren Buffett Likes,” valuation paragraph](https://www.morningstar.com/stocks/an-undervalued-stock-buy-that-even-warren-buffett-likes). |
| QTick and InsiderStreet | **Data aggregators** | Current consensus is accessible, but individual estimates and GAAP/non-GAAP bridges are not. Used only for the required period comparison. [QTick, “Analyst revenue & EPS forecasts” table](https://qtick.ai/s/GOOGL/earnings); [InsiderStreet, “Street estimates by fiscal year” table](https://insiderstreet.ai/research/GOOGL). |
| Sonde Markets | **Independent open-model research/blog** | Current and transparent enough for one-variable diagnostics; nevertheless, its long-range assumptions remain outside judgments. [Sonde, §§1–2, valuation assumptions and cash-flow decomposition](https://sondemarkets.com/research/googl/). |
| Henry Fund | **Student fund/educational research** | Transparent method but dated November 2025 and based on the former capital structure and spending path. Used only as a methodological diagnostic. [Henry Fund report, pp. 16–17 and DCF appendix](https://henryfund.tippie.uiowa.edu/sites/henryfund.tippie.uiowa.edu/files/2025-11/f25_GOOGL.pdf). |
| AI summaries and price-target compilations | **Lowest** | Excluded from factual adoption and the DCF. |

## Consensus alignment

The accessible current inputs are:

- Q4 2026 revenue **$142.4 billion F** and EPS **$3.20 F**; FY2027 revenue **$634.5 billion F** and EPS **$14.95 F**, from QTick’s November 6 consensus table.
- FY2028 revenue **$779.1 billion F** and EPS **$18.23 F**, from InsiderStreet’s current fiscal-year table.
- Consensus net income is not directly disclosed, so it is derived as consensus EPS multiplied by this run’s constant 12,460.458 million shares.

The rebasing calculations are:

- P1 revenue = `(142,400 × 4 × 52 + 634,500 × 313) / 365 = $625,253.973 million D`.
- P1 EPS = `(3.20 × 4 × 52 + 14.95 × 313) / 365 = $14.6437 D`.
- P2 revenue = `(634,500 × 52 + 779,100 × 313) / 365 = $758,499.452 million D`.
- P2 EPS = `(14.95 × 52 + 18.23 × 313) / 365 = $17.7627 D`.

This is a date-alignment approximation. P2 uses the FY2027 annual estimate for its first 52 days because a specific Q4 2027 consensus was unavailable.

The probability-weighted forecast is below consensus revenue by **$35.2 billion D in P1** and **$81.2 billion D in P2**. O1, the highest-probability outcome, is much nearer on revenue—**2.3% below P1 consensus and 3.6% below P2 consensus**—but materially below consensus net income.

That does not establish a model error. Alphabet provides no numerical 2027–2028 revenue or earnings guidance, and the consensus sources do not disclose segment revenue, capex, financing, securities gains or an owner-cash bridge.

## Net-income gap

Gap is defined as consensus minus O1.

The quantified basis adjustment is Alphabet’s latest-quarter interest income, which the model removes with the separately valued excess assets:

`$1,768 million × 4 × (1 − 19%) = $5,728 million D`.

The $1,768 million source figure is in Alphabet’s [Q3 2026 Form 10-Q, Note 7, “Other Income (Expense), Net,” interest-income row](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

Scale is revenue difference multiplied by O1’s modeled net margin. Margin is the arithmetic remainder. Because consensus does not disclose its assumptions for investment gains, foreign exchange or other income, the “margin” remainder is not a pure operating-margin comparison.

Alphabet’s filing demonstrates the problem: Q3 included an **$8.664 billion F equity-security loss**, while nine-month 2026 equity-security gains were **$127.282 billion F**. Those fluctuations are excluded from modeled operating income and the separately valued assets are added once. [Alphabet Q3 2026 Form 10-Q, Note 7, equity-security gain/loss table](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

## Outside valuation methods

### Sonde

Sonde’s open model produces a **$277.04 F** base value using consensus revenue through 2028, 9% Services growth in 2027, Cloud revenue of $465 billion by 2030, 57% long-run Cloud EBITDA margin, $300 billion of 2027 capex, $330–$340 billion annually through 2030, a 9.5% discount rate, 3% terminal growth and 12,348 million shares. Its explicit forecast extends through 2040.

Changing only Sonde’s comparable conventions in this run does not explain Sonde’s higher result:

- Raising `r` from 9.27% to 9.50% reduces weighted value by **$9.37 D**.
- Setting every outcome’s terminal growth to 3% reduces weighted value by **$11.02 D**.
- Using 12,348 million shares increases weighted value by **$2.01 D**.

Thus, Sonde’s higher value comes primarily from its operating path, longer explicit horizon and asset treatment—not its discount rate, terminal growth or share count. Those operating differences remain judgments rather than primary-supported corrections.

### Morningstar

Morningstar reports a **$433 F** fair value and says it implies 30 times 2026 adjusted earnings and 26 times adjusted EBITDA. It assigns a wide moat based on intangible assets, network effects, cost advantage and switching costs.

The broad moat conclusion is only partly comparable to this run. Current Search distribution, advertiser integration, Cloud scale and some customer switching costs are genuine barriers, but search-data remedies, rival model distribution, customer multi-cloud behavior and capital intensity make durability outcome-dependent. Morningstar’s accessible article does not disclose enough Alphabet-specific DCF inputs to reproduce a bridge.

### Henry Fund

The Henry Fund’s November 2025 model reported **$345.36 F** using a 9.73% cost of equity, 9.66% WACC, six forecast fiscal years through 2030, 7.5% continuing NOPLAT growth, 32.49% continuing ROIC and 12,211 million shares.

Its 7.5% perpetual growth is unsupported by current primary evidence and exceeds the range defensible from the structural moats classified in Research. The very large positive terminal-growth diagnostic below demonstrates why that convention is not adopted.

## New primary evidence

### OpenAI models on Google Cloud

Google Cloud and OpenAI announced on October 21 that OpenAI models and Codex workflows would be distributed through Google Cloud’s Model Garden and Marketplace, with purchases drawing down existing Cloud commitments. Availability remained private preview, with general availability prospective. [Google Cloud, “Google Cloud expands model choice and flexibility,” product and availability sections](https://cloud.google.com/blog/products/ai-machine-learning/google-cloud-brings-openai-models-to-customers); [OpenAI, “OpenAI models are coming to Google Cloud,” partnership and availability sections](https://openai.com/index/openai-models-google-cloud/).

This confirms that Google Cloud can earn revenue from models that compete with Gemini, an O2 Cloud Transition mechanism and an O1 condition. No contract amount, usage level or margin was disclosed, so no forecast or probability changes.

### Anthropic commitments

Anthropic’s amended registration statement discloses:

- At least **$121.3 billion F** of Google hosting spend from April 2026 through July 2033, regardless of actual usage, with a true-up for shortfalls and cancellation principally limited to Google’s uncured material breach.
- Additional TPU compute expected to be delivered from 2028 through 2031, with estimated future payments of **$125–$150 billion F**.
- A conditional Google financing arrangement under which up to $20 billion remained available at September 30, with a possible $10 billion IPO private placement reducing that amount.

See [Anthropic Form S-1/A, “Infrastructure Service Arrangements” and Google 2026 NPA](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm).

This materially improves visibility into one customer’s contracted Cloud demand, but Alphabet does not disclose how much is already included in its $560.8 billion backlog. It also introduces customer-concentration and counterparty-funding risks. The evidence therefore conditions O1/O2 versus O3/O4 but is not added to revenue or probability a second time.

## Partition review

The two added topics do not require a new outcome:

- OpenAI and Anthropic distribution and contracts affect the Cloud growth, margin and capital-productivity tests.
- They do not decide whether Search is retained, so O1 remains distinct from O2.
- Large contracted revenue can still be capital-unproductive, preserving O3 and O4.
- Neither topic constitutes forced separation or financial distress, preserving the priority of O5 and O6.

The existing order—O6 distress, O5 forced separation, then binary Search-retention and capital-productivity tests—continues to assign every future to one outcome. Pairwise exclusivity and joint coverage remain intact.

Calculations are reproduced in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261109T192341Z-a19e/workings/05-compare-consensus-bridge.ps1).

## Ledger

Only Compare-stage rows are shown.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **Current consensus operating scale.** QTick and InsiderStreet—current data aggregators—imply date-rebased revenue of $625.254B D in P1 and $758.499B D in P2 versus O1’s $611.149B D and $731.391B D. Primary evidence confirms current Cloud strength and backlog but supplies no 2027–2028 revenue guidance or owner-cash bridge. | Unresolved | No | Not computable for O1–O6 or weighted value: consensus lacks segment, margin, capex, working-capital and financing inputs. |
| C2 | Outside discrepancy | **Consensus earnings basis is opaque.** QTick implies EPS of $14.64 D and $17.76 D for P1/P2, while StockAnalysis explicitly labels its $13.46 FY2026 EPS as adjusted even though it displays $240.67B of net income. Alphabet’s primary filing shows large securities gains and losses. The $5.728B after-tax interest-income run rate is identifiable; forecast securities gains are not. | Partly confirmed | No | Not computable as a valuation change. P1/P2 accounting gaps are quantified below, but consensus does not provide owner cash. |
| C3 | Outside discrepancy | **2027 capex estimates disagree.** S&P Global Market Intelligence—high-quality aggregator—reported FY2027 consensus capex of **$311.8B F** before Q3 results. Other outside estimates range around $262B–$315B. Alphabet’s later primary guidance only says 2027 capex will “increase significantly” from 2026’s $195B–$205B. [S&P Global, Alphabet preview, capex paragraph](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/10/microsoft-and-alphabet-earnings-previews); [Alphabet Q3 call, CFO outlook](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx). | Unresolved | No | Not computable: adopting any exact number would select an outside estimate without primary support and requires a full D&A, financing and utilization path. |
| C4 | Outside discrepancy | **Sonde open DCF is $277.04 F versus $220.89 D here.** Sonde is transparent independent/blog research but uses consensus revenue, materially different margins, capex, a 2040 horizon and different asset treatment. Current primary evidence supports strong demand but not its complete long-run path. | Partly confirmed | No | Diagnostics only: `r=9.5%`: O1 −$16.28, O2 −$8.74, O3 −$3.07, O4 −$0.23, O5 −$6.65, O6 $0; weighted −$9.37 D. `g=3%`: O1 −$21.61, O2 −$11.62, O3 $0, O4 +$1.21, O5/O6 $0; weighted −$11.02 D. 12,348 shares: weighted +$2.01 D. Remaining effect is not computable without importing its operating judgments. |
| C5 | Outside discrepancy | **Morningstar fair value and moat classification.** Current independent equity research reports $433 F and a wide moat. Some stated mechanisms are confirmed, but a blanket durable moat does not incorporate current data-sharing remedies and outcome-dependent Search/Cloud economics. Detailed DCF assumptions were inaccessible. | Partly confirmed | No | Not computable for any outcome or weighted value because WACC, explicit horizon, terminal economics and share count were not disclosed. |
| C6 | Outside discrepancy | **OpenAI-on-Google-Cloud was absent from the prior topic table.** News coverage raised it; primary Google Cloud and OpenAI announcements confirm private-preview distribution through Model Garden and Marketplace. It strengthens the existing “Cloud monetizes competing models” mechanism but supplies no usage or margin. | Confirmed | Yes—topic mapping only | O1–O6 and weighted value: **$0.00 D**. It conditions existing O1/O2 paths; incremental cash-flow effect is not computable until usage and economics are disclosed. |
| C7 | Outside discrepancy | **Anthropic’s Google commitments were absent from the prior topic table.** Sonde raised the issue; Anthropic’s primary S-1/A confirms at least $121.3B of hosting commitments and $125B–$150B of additional planned TPU payments. Alphabet does not disclose overlap with its backlog. | Confirmed | Yes—topic mapping only | O1–O6 and weighted value: **$0.00 D**. The contract evidence is already subsumed in the aggregate backlog and signed-demand assumptions; adding it as separate revenue would double count. |

## Consensus

USD millions except EPS.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-09 | Rebased consensus | 625,253.973 D | 182,467.192 D | 14.6437 D |
| P1 ending 2027-11-09 | Probability-weighted model | 590,012.349 D | 133,346.174 D | 10.7015 D |
| P1 ending 2027-11-09 | O1 AI Expansion | 611,149.143 D | 148,393.715 D | 11.9092 D |
| P2 ending 2028-11-09 | Rebased consensus | 758,499.452 D | 221,331.531 D | 17.7627 D |
| P2 ending 2028-11-09 | Probability-weighted model | 677,346.564 D | 145,441.260 D | 11.6722 D |
| P2 ending 2028-11-09 | O1 AI Expansion | 731,391.239 D | 177,449.471 D | 14.2410 D |

## Gaps

Consensus net income minus O1, USD millions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | +34,073.477 D | +5,728.320 D: Q3 interest-income run rate after 19% tax | +3,424.807 D | +24,920.349 D residual |
| P2 | +43,882.060 D | +5,728.320 D: same run-rate proxy | +6,576.970 D | +31,576.771 D residual |

Each row adds exactly to its gap. The margin residual includes any undisclosed consensus assumption for securities gains, foreign exchange or other income.

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| AI Mode usage and lower monetization; agentic commerce and advertising | O1/O3 versus O2/O4 | Already weighed from Q3 call and OpenAI announcements. | Search revenue and Services margin determine the Search-retention test. |
| Cloud backlog, TPU system sales, inventory and capacity returns | O1–O4 | Already weighed; $560.8B backlog and 55% within 24 months are primary filing facts. | Higher revenue without sufficient owner cash still maps to O3/O4. |
| OpenAI models distributed through Google Cloud | O1/O2 | **Previously missing; now confirmed and added.** Private preview, no economics disclosed. | Production usage could raise Cloud revenue while reducing reliance on Gemini exclusivity. No current numeric change. |
| Anthropic Google hosting and TPU commitments | O1/O2 versus O3/O4 | **Previously missing; now confirmed and added.** At least $121.3B hosting plus estimated $125B–$150B additional TPU payments; overlap with backlog unknown. | Improves demand visibility but adds concentration and counterparty-financing risk. No double counting. |
| Apple Gemini and private-cloud collaboration | O1/O2 | Already weighed. The agreement does not prove permanent Search-default placement. | Supports model and Cloud distribution, subject to actual usage and renewal. |
| 2027 capex, depreciation and return on AI infrastructure | O1/O2 versus O3/O4; O6 tail | Exact outside figures remain **under-argued** because management gave no number beyond “increase significantly.” | A primary numerical guide would change capex, borrowing, owner cash and potentially capital-productivity probability. |
| Search and adtech remedies; data sharing | O1/O3 versus O2/O4; O5 | Already weighed from DOJ and European Commission records. | A qualifying separation triggers O5; otherwise remedies affect Search retention and margin. |
| OpenAI advertising, Microsoft/AWS competition and customer multi-cloud behavior | O1–O4 | Already weighed. | Affects Search erosion and Cloud pricing/utilization, not a separate outcome. |
| Equity and debt funding, including November 5 euro notes | O1–O6 | Already weighed. Latest-balance-sheet convention excludes both post-quarter debt and corresponding proceeds. | Demonstrates funding access while evidencing capital intensity; no one-sided debt adjustment. |
| Waymo, Wiz and GFiber | O1–O4 | Waymo and Wiz already weighed. GFiber remains the unresolved R6 omission: signed divestiture economics exist, but stand-alone operating history is insufficient. | Conditions value inside operating outcomes; none meets the O5 core-separation test. |
| Investment-security gains and losses | Consensus basis, not an outcome | Primary filing evidence confirms extreme volatility; the model separately values the assets and removes their income. | Changes reported net income comparisons, not owner cash or outcome probabilities. |

## Bridge

All effects are one-variable diagnostics from the $220.8865 weighted scenario value and are not applied or combined.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---|---|
| Sonde open DCF, $277.04 | `r`: 9.27% → 9.50% | O1 −16.28; O2 −8.74; O3 −3.07; O4 −0.23; O5 −6.65; O6 0; **weighted −9.37 D** | — |
| Sonde open DCF | Terminal `g`: each outcome → 3.0% | O1 −21.61; O2 −11.62; O3 0; O4 +1.21; O5/O6 0; **weighted −11.02 D** | — |
| Sonde open DCF | Shares: 12,460.458m → 12,348m | O1 +3.38; O2 +1.90; O3 +0.78; O4 +0.13; O5 +1.53; O6 0; **weighted +2.01 D** | — |
| Sonde open DCF | Explicit horizon to 2040; EBITDA margins and $300B–$340B capex path | — | P11–P14 segment, D&A, financing and owner-cash drivers are absent; importing them would create new assumptions. |
| Morningstar, $433 | Alphabet-specific DCF conventions | — | Detailed WACC, horizon, terminal return, moat life and share count were inaccessible. |
| Henry Fund DCF, $345.36 | Cost of equity: 9.27% → 9.73% | O1 −31.32; O2 −16.82; O3 −5.92; O4 −0.43; O5 −12.83; O6 0; **weighted −18.03 D** | — |
| Henry Fund DCF | Explicit horizon: ten periods → six periods | O1 −105.62; O2 −57.43; O3 −39.29; O4 −14.09; O5 −51.20; O6 0; **weighted −67.49 D** | Uses this run’s P6 economics, not Henry’s stale 2030 forecast. |
| Henry Fund DCF | Terminal growth: each outcome → 7.5% | O1 +612.32; O2 +329.43; O3 +139.43; O4 +23.57; O5 +296.95; O6 0; **weighted +361.58 D** | Demonstrates terminal sensitivity; 7.5% perpetual growth is not primary-supported. |
| Henry Fund DCF | Terminal RONIC → 32.49%, retaining each outcome’s `g` | O1 +12.79; O2 +7.40; O3 +24.21; O4 +4.95; O5 +13.46; O6 0; **weighted +13.69 D** | Translation from Henry’s FCFF/NOPLAT convention to owner cash is diagnostic. |
| Henry Fund DCF | Shares: 12,460.458m → 12,211m | O1 +7.58; O2 +4.26; O3 +1.76; O4 +0.29; O5 +3.44; O6 0; **weighted +4.51 D** | Henry’s count predates the 2026 equity issuance and is rejected by current primary evidence. |
| CMBI, $425 | 35× 2026 adjusted P/E | — | A market multiple is not a DCF convention and cannot enter this run’s valuation. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Expansion | 42.0% J | $371.17 D |
| O2 | Cloud Transition | 18.0% J | $208.57 D |
| O3 | Costly Defense | 25.0% J | $86.19 D |
| O4 | Dual Erosion | 12.0% J | $14.09 D |
| O5 | Forced Separation | 2.5% J | $168.50 D |
| O6 | Financial Distress | 0.5% J | $0.00 D |
|  | **Probability-weighted scenario value** | **100.0%** | **$220.89 D** |

## Change log

The applied Compare findings add primary-supported topics but do not change an outcome, probability or value.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C6 | O1 | 42.0% → 42.0% | $371.17 → $371.17 |
| C6 | O2 | 18.0% → 18.0% | $208.57 → $208.57 |
| C7 | O1 | 42.0% → 42.0% | $371.17 → $371.17 |
| C7 | O2 | 18.0% → 18.0% | $208.57 → $208.57 |
| C7 | O3 | 25.0% → 25.0% | $86.19 → $86.19 |
| C7 | O4 | 12.0% → 12.0% | $14.09 → $14.09 |