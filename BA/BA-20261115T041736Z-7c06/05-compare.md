# The Boeing Company — Compare stage

**Result:** No outside discrepancy is supported strongly enough by primary evidence to change the corrected model. Outcomes, probabilities and the probability-weighted value of **$74.65 per share** remain unchanged.

The comparison uses the Refute-stage values, 830.549940 million diluted shares, November 14 year-ends, policy owner cash and `r = 9.56%`. No market quote, price target or reverse DCF enters the analysis.

## Outside-research coverage and quality

Sources were reviewed through November 14, 2026, 23:20 CST.

| Rank | Source class | Available evidence | Treatment |
|---|---|---|---|
| 1 | Primary filing, regulator or government record | Boeing filings; FAA, DoD and NASA records | Determines facts and may change outcomes |
| 2 | Company announcement or management answer | Boeing earnings release, call transcript and program announcements | Primary evidence of targets and signed awards, but targets remain prospective |
| 3 | Analyst questions in the earnings-call transcript | Wolfe, Citi, Bernstein, Baird, JPMorgan, Wells Fargo, Goldman Sachs, BofA, TD Cowen and UBS questions | Timely outside leads; questions alone are not evidence |
| 4 | Trade press and general news | Leeham, Reuters/Axios and related reporting | Leads checked against primary evidence |
| 5 | Labor association | SPEEA announcements | Primary for its own communications; not company-wide financial evidence |
| 6 | Data aggregators and public valuation pages | Yahoo Finance, StockAnalysis, MarketScreener and Morningstar pages were attempted | No dated, retrievable consensus or method-based BA fair-value report was available |
| 7 | Employee forums and AI summaries | Limited employee discussion; no usable AI research | Leads only or excluded |

No authored sell-side report was accessible. This prevents checking report-specific forecasts, valuation methods and estimate revisions. It does not justify reconstructing a consensus from search snippets or stale third-party values.

## Material comparisons

### Management’s cash targets are not policy owner cash

Management targets approximately $3 billion of company-defined free cash flow in calendar 2027, $6 billion in 2028 and $10 billion in 2029. Analyst questions from Wolfe and Citi treated this path as decisive. [Boeing Q3 2026 call transcript, prepared remarks pp. 5–8 and Q&A pp. 8–20](https://s2.q4cdn.com/661678649/files/doc_events/2026/Oct/27/Transcript.pdf).

The target differs from this run in three ways:

- It is calendar-year CFO less capex, whereas the policy bridge begins with common net income, retains SBC expense, deducts identified reinvestment and adds net borrowing.
- Period 1 contains 47 days of 2026 and only the first 318 days of 2027; period 2 similarly straddles 2027–2028.
- Boeing does not provide a quarterly allocation or a bridge from the targets to net income and policy owner cash.

O1 policy owner cash is $0.800 billion in period 1, $2.377 billion in period 2 and $5.247 billion in period 3 ending November 14, 2029. These differences cannot be interpreted as valuation errors without the missing CFO, noncash-charge and calendar-quarter bridge. The target remains prospective evidence separating O1 from O3.

### Production and cash-conversion concerns are already represented

Leeham reported that stable MAX rate 47 remained elusive. Analyst questions focused on wing stability, Wichita/Spirit integration, unit cash profitability, supplier cost and deferred production costs. Management confirmed that wing improvements had fallen short, Wichita integration slowed output and major deferred-cost release was expected only after balances flattened. [Boeing Q3 call transcript, pp. 8–20](https://s2.q4cdn.com/661678649/files/doc_events/2026/Oct/27/Transcript.pdf); [SEC Q3 10-Q, Notes 7–8 and Program Highlights](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm).

Those concerns are the causal mechanism of O3, not an omitted downside. O1/O2 require production stabilization and working-capital conversion; O3 assumes they fail without a new safety crisis; O4 requires a distinct production-control failure with regulatory or customer action.

### BDS optimism and execution risk remain properly separated

Outside questions and company announcements highlight F-47, F/A-XX, PAC-3, T-7 and MQ-25 as a potential defense turnaround. The awards are supported by primary announcements, but profitable execution is not yet demonstrated. Boeing’s filing continues to disclose fixed-price development exposure and recurring program charges. [SEC Q3 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm); [U.S. Air Force F-47 award](https://www.af.mil/News/Article-Display/Article/4131345/air-force-awards-contract-for-next-generation-air-dominance-ngad-platform-f-47/); [U.S. Navy MQ-25 award](https://www.navy.mil/Press-Office/Press-Releases/display-pressreleases/Article/4600670/first-production-contract-awarded-for-mq-25a-stingray/).

O1 already represents profitable defense improvement; O2 represents commercial recovery with continuing BDS impairment. No evidence supports treating management’s high-single-digit BDS target as achieved or changing the O1/O2 probability split.

### Reported 5% BCA workforce reduction remains unverified numerically

SPEEA confirms that Boeing announced Commercial Airplanes layoffs. News reports attribute a 5% figure to an internal memo, but Boeing has not filed or publicly posted that memo and SPEEA does not quantify the reduction. [SPEEA, “Boeing Commercial layoff announcement,” November 9, 2026](https://speea.org/boeing-commercial-layoff-announcement/).

The existence of workforce action supports a slower production plan and remains an O3 condition. Its size, cost saving, severance expense and production effect cannot be quantified.

## Model figures on the comparison basis

The calculations are reproduced in [05-compare-diagnostics.ps1](C:/Users/Dylan/projects/company-reports/BA/BA-20261115T041736Z-7c06/workings/05-compare-diagnostics.ps1).

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-14 | Probability-weighted model | $98,960.068m | $(593.966)m | $(0.7151) |
| P1 ending 2027-11-14 | O1, highest-probability outcome | 101,895.540 | 219.542 | 0.2643 |
| P2 ending 2028-11-14 | Probability-weighted model | 104,152.533 | 23.953 | 0.0288 |
| P2 ending 2028-11-14 | O1, highest-probability outcome | 112,782.247 | 2,140.724 | 2.5775 |

EPS uses the run’s constant 830.549940 million diluted shares.

A dated external revenue/net-income consensus with period definitions was not accessible. Calendar-year consensus could not be re-based to November 14 without quarterly estimates; interpolation would create unsupported figures.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | **Primary management source plus Wolfe/Citi questions:** Boeing targets $3bn/$6bn/$10bn calendar-year FCF for 2027–2029, while O1 policy owner cash is lower. The measures and periods differ, and Boeing provides no complete bridge. | **Rejected as a model discrepancy** | No | Cannot compute: calendar allocation, CFO components and conversion to policy owner cash are unavailable |
| **C2** | Outside discrepancy | **Leeham trade press, confirmed by primary management evidence:** stable MAX rate 47 and wing/Wichita performance remain difficult. This is already O3’s production-and-cash-conversion mechanism and a condition of O4. | **Rejected as incremental** | No | O1–O5 and weighted value **$0 incremental estimate** |
| **C3** | Outside discrepancy | **Reuters/Axios news, partly confirmed by primary SPEEA communication:** BCA layoffs exist, but the reported 5% scope is not publicly verified by Boeing or quantified by SPEEA. | **Unresolved** | No | Cannot compute: headcount, severance, labor-cost and production effects are missing and may have opposite signs |
| **C4** | Outside discrepancy | **BofA and other call questions plus primary company/DoD announcements:** new defense awards could support a BDS turnaround, but signed awards do not establish high-single-digit margins. O1/O2 already separate successful from impaired execution. | **Rejected as incremental** | No | O1–O5 and weighted value **$0 incremental estimate**; treating the target as certain would be unsupported |
| **C5** | Outside discrepancy | **Data-aggregator coverage gap:** no dated, retrievable consensus table with revenue, net income, EPS, analyst count and period definitions was accessible. | **Unresolved** | No | Cannot compute or sign a consensus gap |
| **C6** | Outside discrepancy | **Method-based valuation coverage gap:** no accessible Morningstar or comparable BA report stated a current fair value together with discount rate, horizon, terminal-return convention, moat life and share count. | **Unresolved** | No | Cannot compute a method bridge; no outside value enters the DCF |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-14 | External consensus | **Not accessible** | **Not accessible** | **Not accessible** |
| P1 ending 2027-11-14 | Probability-weighted model | $98,960.068m | $(593.966)m | $(0.7151) |
| P1 ending 2027-11-14 | O1 highest-probability outcome | 101,895.540 | 219.542 | 0.2643 |
| P2 ending 2028-11-14 | External consensus | **Not accessible** | **Not accessible** | **Not accessible** |
| P2 ending 2028-11-14 | Probability-weighted model | 104,152.533 | 23.953 | 0.0288 |
| P2 ending 2028-11-14 | O1 highest-probability outcome | 112,782.247 | 2,140.724 | 2.5775 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 consensus less O1 | **Not computable** | Not computable: external treatment of preferred dividends, investment income, pension items and other adjustments is unavailable | Not computable: no re-based consensus revenue | Not computable: no consensus net income or scale component |
| P2 consensus less O1 | **Not computable** | Same limitation | Not computable | Not computable |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 2027–2029 FCF targets | O1 versus O3 | Already weighed; primary target, not achieved fact | Achievement would support O1/O2; failure would support O3. No present probability change |
| MAX wing and Wichita stability | O3; condition of O4 | Already weighed and confirmed by management | Persistent constraints remain O3; a new control failure with regulatory action becomes O4 |
| Unit cash profitability and supplier cost | O1–O3 | Already weighed; under-argued numerically because unit cash cost is undisclosed | Lower unit cost raises O1/O2 margins and cash conversion; continuing cost pressure supports O3 |
| Deferred-production-cost unwind | O1/O2 versus O3 | Already weighed; filing balances and management timing available | Conversion supports O1/O2; failure is O3’s principal working-capital mechanism |
| 777X certification and first delivery | O1–O3 | Already weighed; 2027 target remains prospective | Short delay stays within the outcomes; prolonged delay and added charges support O3 |
| Defense awards and margin recovery | O1 versus O2 | Already weighed; awards primary, profitability unproved | Profitable execution supports O1; recurring charges support O2 |
| F-47/F/A-XX engineering concurrency | O1/O2 | Already weighed | Execution success supports O1; capacity strain or fixed-price losses support O2 |
| FAA oversight and restored delegation | O1/O2 versus O4 | Already weighed in FAA primary records | Continued stable quality supports recovery; renewed intervention supports O4 |
| Customer advances and deposit decline | O1–O3 | Already weighed; classified as funding rather than a moat after Refute | Deposit decline increases near-term WC needs; later delivery conversion supports O1/O2 |
| Workforce reduction and labor cost | O3 | **Under-argued:** layoffs confirmed, 5% scale unverified; labor-contract economics not fully disclosed | Could reduce cost or impair ramp execution; direction and size unresolved |
| Spirit integration economics | O1/O3/O4 | **Under-argued as a separate topic:** filing shows substantial goodwill and an off-market contract liability; factory effects already appear in Wichita evidence | Successful integration supports O1/O2; continuing traveled work/cost or quality problems support O3/O4 |
| Starliner and ULA support | O2/O3 | Already weighed in filing and NASA evidence | Additional charges reduce BDS economics; not large enough alone for a separate outcome |
| Liquidity and market access | O5 | Already weighed; current revolvers and ratings are primary facts | Loss of access plus continuing cash absorption resolves O5 |
| New commercial-aircraft launch and capex | O1–O3 | Already weighed; no launch decision | A launch would increase reinvestment and require new modeling; no current change |
| DOJ, civil and securities matters | Condition inside O4/O5 | **Absent from prior outside-topic table but covered in Research:** no quantified incremental loss range | A material judgment or compliance restriction would reduce cash or worsen stress; no amount can presently be modeled |
| Recent orders and backlog | O1–O3 | Already weighed; signed orders support demand but not unit profitability | Supports demand in each operating outcome; does not resolve production or margin execution |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar BA fair value | None | N/A | Current report, fair value, discount rate, horizon, terminal RONC, moat life and share count were inaccessible |
| Sell-side price targets | None | N/A | Price targets are excluded by policy; no accessible report supplied a reproducible DCF method |
| Data-aggregator fair values | None | N/A | No dated methodology or aligned cash-flow convention was available |

## Change log

No outside discrepancy was adopted.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| — | O1–O5 | **Unchanged** | **Unchanged** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | Integrated recovery | **33%** | **$125.80** |
| **O2** | Defense drag | **22%** | **$91.05** |
| **O3** | Bottleneck plateau | **30%** | **$38.74** |
| **O4** | Quality relapse | **11%** | **$13.51** |
| **O5** | Capital reset | **4%** | **$0.00** |
|  | **Probability-weighted value** | **100%** | **$74.65** |