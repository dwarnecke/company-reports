# ADNT compare

No outside disagreement warrants changing the corrected model. The outcome probabilities and per-share values remain:

- O1: **$46.07 at 27%**
- O2: **$20.38 at 48%**
- O3: **$0 at 22%**
- O4: **$0 at 3%**
- Probability-weighted value: **$22.22**

Post-results consensus indicates a substantially larger statutory earnings recovery by period 2 than O2, but no accessible analyst work supplies the operating-margin, restructuring, tax and reinvestment bridge needed to convert that disagreement into owner cash. Automated DCFs use materially different and sometimes conceptually mismatched conventions; none provides enough evidence to change the model.

All monetary amounts are USD millions except per-share figures. **S** is sourced, **D** derived and **J** judgment.

## Outside coverage and quality

Sources were ranked as follows:

1. **Primary company and SEC material — highest quality.** Used to test every factual or operating claim.
2. **Underlying sell-side research — potentially useful but inaccessible.** Recent ratings from J.P. Morgan, Citi, Morgan Stanley, Barclays, UBS and Bank of America were visible through aggregators, but the reports, forecast bridges and valuation methods were not publicly accessible. This is a coverage gap.
3. **Consensus aggregators — medium-to-low quality.** Simply Wall St and StockAnalysis expose forecast series sourced from multiple analysts, but not the individual models.
4. **News and practitioner commentary — lead-generating only.**
5. **Automated valuation and AI/community narratives — lowest quality.** Their assumptions were treated only as diagnostic disagreements.

Sell-side price targets were excluded from the DCF. StockAnalysis reported a November 10 consensus target and individual post-results actions, but no analyst valuation method was accessible. [StockAnalysis, “Adient Stock Forecast,” Financial Forecast and Latest Forecasts tables](https://stockanalysis.com/stocks/adnt/forecast/).

## Consensus comparison

### Source and rebasing

The statutory consensus series used is the latest accessible Simply Wall St table:

| Fiscal year | Revenue (S) | Earnings (S) | Analysts |
|---|---:|---:|---:|
| FY2027 | $14,901 | $140 | 9 |
| FY2028 | 15,286 | 237 | 10 |
| FY2029 | 15,435 | 385 | 1 |

[Simply Wall St, “Adient Future Growth,” Earnings and Revenue Growth Forecasts table](https://simplywall.st/stocks/us/automobiles/nyse-adnt/adient/future).

The FY2029 estimate has only one contributor, materially weakening period 2. A separate post-results Simply Wall St article rounded FY2027 revenue to $15.1 billion and statutory EPS to $1.84 based on eleven analysts, illustrating the aggregator’s changing coverage set. [Simply Wall St, “Earnings Miss: Adient plc Missed EPS,” November 7, 2026, paragraphs 2–4](https://simplywall.st/stocks/us/automobiles/nyse-adnt/adient/news/earnings-miss-adient-plc-missed-eps-and-analysts-are-revisin-1).

Each consensus period was converted to the model’s November-to-November convention:

\[
Period_t=(322/365)\times FY_t+(43/365)\times FY_{t+1}
\]

EPS was recomputed as re-based statutory net income divided by the model’s constant 76.1 million diluted shares.

### Accounting-basis limitation

StockAnalysis separately reports non-GAAP adjusted EPS of $2.69 for FY2027 and $3.57 for FY2028. Its FY2027 table simultaneously reports approximately $140 million of GAAP net income, so its EPS and net-income series are not on the same basis. [StockAnalysis, Financial Forecast, lines covering FY2027–FY2029](https://stockanalysis.com/stocks/adnt/forecast/).

This distinction is material. FY2026 primary results showed:

- GAAP net loss attributable to Adient: **$(17) million**
- Adjusted net income: **$147 million**
- Adjustments: **$164 million**

The adjustments included restructuring and impairment, purchase-accounting amortization, debt-refinancing costs, pension items, taxes and NCI effects. Adient expressly states that it cannot provide forward reconciliations without unreasonable effort. [Adient FY2026 results, Appendix pp. 7–10, adjusted EBITDA and adjusted net-income reconciliations](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm).

The model’s net income is normalized: it begins with adjusted EBITDA, subtracts D&A and SBC, and moves recurring restructuring/program spending into the owner-cash reinvestment bridge. It is therefore neither consensus statutory earnings nor precisely Adient’s adjusted earnings. That prevents assigning the future basis difference numerically.

### Net-income gap versus O2

The gap is defined as consensus statutory net income minus O2 normalized net income.

Scale is:

\[
(\text{Consensus revenue}-\text{O2 revenue})\times\text{O2 net margin}
\]

For period 1, consensus revenue is below O2, producing a negative scale contribution. For period 2, it is above O2 and produces a positive contribution.

The remaining difference must be divided between accounting basis and operating margin. Because no FY2027–FY2029 GAAP/non-GAAP reconciliation exists, basis is not computable; margin is consequently shown as an exact residual formula rather than mislabeling all of the difference as operating improvement.

Primary evidence supports only the near-term revenue range: FY2027 guidance is $14.8–$15.0 billion revenue and $900–$925 million adjusted EBITDA. It does not support consensus FY2028–FY2029 statutory earnings. [Adient FY2026 Q4 presentation, pp. 15–17](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf).

## Outside valuation disagreements

### ValueInvesting.io

ValueInvesting.io reports a **$520.09** five-year growth-exit DCF using:

- 5.4% central WACC, with a 4.8%–6.0% range.
- 3.5% perpetual growth, with a 2.5%–4.5% range.
- Five-year explicit horizon.

[ValueInvesting.io, “Adient DCF Valuation—Growth Exit 5Y,” lines 35–51](https://valueinvesting.io/ADNT/valuation/dcf-growth-exit-5y).

This method has two fundamental alignment problems:

1. Its 5.4% rate is identified as WACC, while this run discounts owner cash attributable to common equity at a 9.51% equity hurdle.
2. Its forecast cash flows, enterprise-to-equity bridge, debt treatment and share denominator are not disclosed.

Mechanical convention tests nevertheless show where part of the disagreement originates:

- Substituting 5.4% for 9.51% raises weighted value from $22.22 to $44.14.
- Substituting 3.5% terminal growth for the outcome-specific 1.5%/1.0%/0% rates raises value to $26.40.
- Ending the explicit horizon after five years raises value to $23.58 because it capitalizes period-5 economics before the model’s fade is complete.
- Applying all three sequentially produces $97.51.

The remaining $422.58 difference from the outside $520.09 cannot be reproduced. It must arise from undisclosed cash flows, enterprise/equity treatment or other formula choices. None is supported by primary evidence.

The 3.5% terminal growth assumption is also inconsistent with the model’s terminal reinvestment evidence. At 3.5% growth, the model would require substantially more reinvestment or a much higher return on new capital than the classified moat supports.

### InsightDCF

InsightDCF reports a **$55.65** fair value from a ten-year DCF converging toward Damodaran industry averages. The detailed discount rate, cash flows, terminal reinvestment, debt treatment and share count were not accessible. [InsightDCF, “Adient PLC DCF Valuation”](https://www.insightdcf.com/dcf/ADNT).

Because its stated method does not expose the inputs needed for a convention-by-convention bridge, it remains an unresolved coverage gap.

### Capopedia

Capopedia reports a **$30.32 median** of six methods and a **$362.44 DCF**, based on filings through June 2026. Its search-visible assumptions include exceptionally high forecast earnings growth followed by a long fade, but the full calculation page could not be retrieved. [Capopedia, “Adient plc Valuation”](https://capopedia.com/u/adient-plc/valuation/).

A median across DCF, income, sales, book-value, P/E and PEG methods is not comparable to this run’s owner-cash DCF. The optional report’s inaccessibility is a disclosed coverage gap.

### AI/community narrative

A Simply Wall St community narrative assumes:

- Approximately 2% revenue growth.
- Margin expansion toward 2.1% net margin.
- A 3.49% annual share-count decline.
- A 13.56% discount rate.
- A 9.7× 2029 P/E exit.

It also claims the Americas onshoring wins require minimal incremental capital and that EMEA margins can reach the mid-single digits. The page discloses that its narrative was generated using an LLM. [Simply Wall St community narrative, assumptions, risks and disclaimer](https://simplywall.st/community/narratives/us/automobiles/nyse-adnt/adient/bac8iex9-adnt-future-margin-expansion-will-drive-upside-amid-china-growth-plans).

Primary evidence supports the awarded programs but not those economics. Adient’s February presentation estimated approximately $300 million of FY2027 and $500 million of FY2028 Americas incremental revenue, while explicitly tying the figures to management and production assumptions. It did not disclose contribution margins, minimal incremental capital or competitor footprint statistics. [Adient FY2026 Q1 presentation, pp. 4–7](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q1-2026-presentations.pdf).

The narrative’s quoted value is an analyst price target rather than a disclosed intrinsic-value calculation, so it was not bridged into the DCF.

## Additional outside topics

### Share-repurchase authorization and NOL preservation

On November 4, Adient increased its repurchase authorization by $400 million, leaving $435 million available, and adopted a tax-benefits preservation plan intended to protect U.S. NOLs and other tax attributes. [Adient, “Increased share repurchase authorization and adoption of tax benefits preservation plan,” opening paragraphs](https://investors.adient.com/news-releases/2026/11-04-2026-115532997).

This was absent from the prior outside-topic table, but it does not change the model:

- An authorization is not a committed schedule or price.
- Buybacks require cash and cannot be represented solely by reducing the denominator.
- The valuation policy holds shares constant and does not model buyback accretion.
- The tax plan says NOLs may reduce future taxes but gives no amount or timing.
- FY2027 cash-tax guidance remains $105–$115 million, already anchoring the model’s near-term tax floors.

### CFO transition

Peter Carlin, an Adient director since 2018, is scheduled to become CFO on November 16, replacing Mark Oswald. [Adient, “Peter Carlin steps down from board and joins company as CFO,” September 18, 2026](https://investors.adient.com/news-releases/2026/09-18-2026-114515485).

This leadership change was missing from the prior outside-topic table. No primary evidence indicates a change in guidance, financing policy, operating strategy or capital allocation, so no outcome or probability changes.

### Romulus foam acquisition

Adient acquired Woodbridge’s Romulus, Michigan foam plant in April 2026, including the building, land, equipment, inventory and workforce. The facility became Adient’s eleventh Americas foam plant. [Adient, “Acquires automotive seating foam plant in Romulus,” transaction description](https://investors.adient.com/news-releases/2026/04-27-2026-133031573).

The acquisition is already present in the FY2026 operating base and FY2027 guidance. No purchase price, incremental revenue, synergy or return was disclosed, so it cannot add separately to O1.

### EMEA capacity and program roll-offs

Outside reporting on Czech and Spanish plant reductions provides examples of European program roll-offs and excess capacity. The filings already disclose continuing EMEA-focused restructuring, and the model already assigns persistent EMEA underutilization to O2/O3. The outside reports do not establish a new company-wide mechanism or quantify incremental effects beyond the existing restructuring assumptions.

## Reproducibility

The calculations are in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261113T000649Z-ed10/workings/05-compare-consensus.ps1), SHA-256 `26B605B12D23BF77F1D08A1FAC6B4BA26AD8AA162CAD08D8108220F9681FAD19`.

Outside sources were retrieved or rechecked November 12, 2026, through 19:23 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | Simply Wall St consensus aggregator, medium-to-low quality: re-based statutory NI is $151.43m in P1 and $254.44m in P2 versus O2’s $135.17m and $147.55m. Primary evidence supports FY2027 revenue guidance but supplies no FY2028–FY2029 earnings bridge; FY2029 has one contributor. | Unresolved | No | All outcomes and weighted effect **not computable**: statutory NI cannot be converted to policy owner cash without restructuring, tax, NCI and reinvestment assumptions |
| C2 | Outside discrepancy | StockAnalysis consensus aggregator, medium-to-low quality: FY2027 adjusted EPS is $2.69 while the statutory consensus implies approximately $1.84. FY2026 primary evidence confirms a $164m GAAP-to-adjusted NI difference, but no forward reconciliation exists. | Partly confirmed | No | All outcomes and weighted effect **not computable** because the future accounting-basis adjustment is undisclosed |
| C3 | Outside discrepancy | Simply Wall St AI/community narrative, low quality: assumes highly accretive onshoring, minimal incremental capital and EMEA mid-single-digit margins. Primary presentations quantify awarded revenue but not margins, returns, comparative footprint or capital requirements. | Rejected | No | O1 and weighted effect **not computable** because program contribution margins, launch capital and EMEA savings are not disclosed; O2–O4 unaffected unless probabilities are also changed |
| C4 | Outside discrepancy | ValueInvesting.io automated DCF, low quality: $520.09 value uses 5.4% WACC, 3.5% growth and a five-year horizon. WACC is not the policy equity hurdle, and outside cash flows and the enterprise-to-equity bridge are undisclosed. | Rejected | No | Mechanical full-method diagnostic: O1 **+$147.73 estimate**, O2 **+$73.76 estimate**, O3/O4 $0 after floor, weighted **+$75.29 estimate** to $97.51; remaining gap to $520.09 not computable |
| C5 | Outside discrepancy | Simply Wall St AI/community narrative, low quality: assumes 3.49% annual share-count decline. Primary evidence confirms authorization capacity, not execution timing, price or funding. | Rejected | No | All outcome and weighted effects **not computable** without repurchase price, timing and cash outflow; policy requires constant shares |
| C6 | Outside discrepancy | InsightDCF automated valuation, low quality: reports $55.65 from a ten-year convergence to industry averages, but discount, cash-flow, reinvestment, debt and share inputs were inaccessible. | Unresolved | No | All outcomes and weighted effect **not computable**; necessary inputs are inaccessible |
| C7 | Outside discrepancy | Capopedia automated multi-method valuation, low quality: reports $30.32 median value and $362.44 DCF using data only through June 2026; the full calculation was inaccessible. | Unresolved | No | All outcomes and weighted effect **not computable**; method mixes six valuation bases and detailed inputs are inaccessible |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending Nov. 12, 2027 | Consensus statutory, re-based | $14,946.36 | $151.43 | $1.99 |
| P1, ending Nov. 12, 2027 | Model probability-weighted | 14,959.47 | 116.95 | 1.54 |
| P1, ending Nov. 12, 2027 | O2 Managed stagnation | 15,030.44 | 135.17 | 1.78 |
| P2, ending Nov. 12, 2028 | Consensus statutory, re-based | 15,303.55 | 254.44 | 3.34 |
| P2, ending Nov. 12, 2028 | Model probability-weighted | 14,871.99 | 114.65 | 1.51 |
| P2, ending Nov. 12, 2028 | O2 Managed stagnation | 15,084.81 | 147.55 | 1.94 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 consensus minus O2 | $16.26 | Not computable: forward GAAP/non-GAAP reconciliation unavailable | $(0.76) | **$17.01 minus basis** |
| P2 consensus minus O2 | 106.89 | Not computable: forward GAAP/non-GAAP reconciliation unavailable and FY2029 has one contributor | 2.14 | **$104.75 minus basis** |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Consensus statutory earnings recovery | O1/O2 | **Under-argued externally:** revenue and earnings series disclosed, operating bridge absent | Higher O2 NI and potentially owner cash, but value cannot change without reinvestment and accounting-basis inputs |
| China local-OEM and Americas onshoring | Drives O1; conditions O2/O3 | Already weighed; outside bullish narrative overstates evidenced economics | Higher O1 revenue/margins or probability if primary program returns and launch capital support it |
| EMEA capacity, plant reductions and program roll-offs | O1–O3 | Already weighed; outside plant reports are consistent with filed restructuring but add no company-wide amount | More severe losses would shift probability from O2 toward O3; successful net capacity removal toward O1 |
| Buyback authorization and tax-benefits preservation plan | O1/O2 | **Absent previously:** $435m remaining authorization and NOL plan are primary evidence | Lower taxes or shares only if use, timing and cash cost become measurable; no present adoption |
| CFO transition | All | **Absent previously:** effective November 16; incoming CFO has served on board since 2018 | Would alter execution or financing assessment only after evidence of a policy change |
| Romulus foam-plant acquisition | O1/O2 | **Under-argued previously:** completed April 2026 and included in current base | Incremental O1 benefit only if revenue, synergy and required capital become disclosed |
| Innovation products and China JV launches | O1 | Already weighed; commercialization is real, protected economics are not disclosed | Higher O1 margins only with measurable price/content premium or lower cost |
| 2030–2031 refinancing wall | O3/O4 | Already weighed; 2026 refinancing and current liquidity are contrary evidence to near-term failure | Higher O4 probability only after liquidity use, covenant pressure or impaired refinancing access |
| Tariffs, China payment rules and customer recoveries | O1–O3 | Already weighed as cross-cutting conditions | Changes working capital or margins within outcomes, not a separate outcome |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| ValueInvesting.io five-year growth-exit DCF | Discount rate 9.51% → 5.40%, model drivers unchanged | **+$21.91**, value $44.14 | Outside rate is WACC, not an equity hurdle |
| ValueInvesting.io | Outcome terminal growth 1.5%/1.0%/0% → 3.5%, rate unchanged | **+$4.18**, value $26.40 | Outside reinvestment and return on new capital undisclosed |
| ValueInvesting.io | Explicit horizon 10 years → 5 years, other model conventions unchanged | **+$1.36**, value $23.58 | Capitalizes period-5 economics before the model’s fade |
| ValueInvesting.io | Sequentially apply 5.4% rate, 3.5% growth and five-year horizon | **+$75.29**, value $97.51 | Remaining difference to $520.09 is not reproducible from disclosed inputs |
| InsightDCF ten-year DCF | Convergence toward Damodaran industry averages | — | Discount rate, cash flows, terminal inputs, debt and shares inaccessible |
| Capopedia six-method median and DCF | Twenty-year growth/fade and multi-method median | — | Full formulas and inputs inaccessible; data cut off at June 2026 |
| Simply Wall St AI/community narrative | No bridge: quoted output is an analyst target, not a disclosed fair value | — | P/E exit, buyback cash and outcome-specific cash flows do not reconcile to the model |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Localized renewal | 27% | **$46.07** |
| O2 | Managed stagnation | 48% | **$20.38** |
| O3 | Customer squeeze | 22% | **$0.00** |
| O4 | Refinancing failure | 3% | **$0.00** |
| **Total / weighted** |  | **100%** | **$22.22** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| No outside discrepancy adopted | O1–O4 | Unchanged | Unchanged; weighted value remains **$22.22** |