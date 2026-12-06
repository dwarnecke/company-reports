# WMT Compare — November 15, 2026

## Conclusion

No outside disagreement is supported strongly enough by primary evidence to change the refute-corrected model. The scenario value remains **$32.91 per share**, with probabilities and outcome values unchanged.

The main disagreements are:

- Consensus expects more earnings in periods 1 and 2, primarily through an undisclosed margin/financing bridge. The estimate providers do not publish enough detail to identify a model error.
- Morningstar’s accessible DCF uses a materially lower 7.3% WACC, an enterprise-cash-flow convention, and a fade to year 20. Substituting only its discount rate raises the weighted diagnostic value by **$15.62**, but the policy requires the 9.56% equity hurdle.
- Morningstar assumes excess returns endure for roughly two decades. Walmart’s filings support current scale and distribution advantages, but do not establish that duration or the required future marginal returns.

Values marked **S** are sourced facts, **D** derived calculations and **J** judgments. Monetary schedules are USD millions. All web sources were retrieved November 15, 2026 at approximately 03:04 CST.

The calculations are reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261115T074405Z-1637/workings/05-compare-consensus.ps1).

## Comparison basis

The comparison starts from the refute-corrected values:

- Equity hurdle: **9.56% D** = November 13, 2026 Treasury 10-year par yield of 5.15% plus November 1 Damodaran implied ERP of 4.41%.
- Diluted shares: **7,957.746241 million D**, held constant. Walmart reported 7,933.746241 million outstanding on August 26; the run adds the supported dilutive securities. [Walmart, Form 10-Q for July 31, 2026, cover page](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm).
- Refute-corrected weighted value: **$32.91 D**.
- Outcome probabilities total exactly 1.00.

Outside price targets, ratings and the market quotation were excluded.

## Source quality and coverage

| Rank | Source class | Use |
|---|---|---|
| 1 | Walmart filings, earnings materials, debt filings and regulator records | Settle reported facts, guidance, financing and operating evidence. |
| 2 | Direct Morningstar fundamental report | Compare a disclosed DCF method and moat judgment. It remains secondary evidence. |
| 3 | QDD and StockAnalysis consensus aggregations | Measure analyst disagreement. StockAnalysis identifies S&P Global Market Intelligence as its forecast provider; individual analyst models remain inaccessible. |
| 4 | AP, Axios and Kiplinger reporting | Identify topics and public analyst commentary; material points were checked against Walmart’s documents. |
| 5 | Blogs, automated summaries and public forum comments | Reviewed as leads only; none produced a material, independently verified discrepancy. |

Full BofA, JPMorgan, Bernstein, Wells Fargo and other current sell-side models were inaccessible. Morningstar’s September 30 fair value is available, but its contemporaneous detailed input schedule is not. These are coverage gaps.

## Consensus comparison

### Inputs and rebasing

QDD’s November 13 consensus series reports:

- FY2027 revenue **$752,602 S** and EPS **$2.88 S**.
- FY2028 revenue **$784,183 S** and EPS **$3.22 S**.
- FY2029 revenue **$820,863 S** and EPS **$3.61 S**.

Its FY2027–FY2028 figures are close to StockAnalysis’s S&P Global series of $752.78 billion/$784.99 billion and $2.88/$3.22. StockAnalysis specifies that EPS is non-GAAP adjusted. [QDD Research, “Estimates and valuation,” fiscal 2027–2029 table](https://www.qddresearch.com/us/wmt/); [StockAnalysis, “Financial Forecast” and “Data Sources,” lines 144–196 and 236–240](https://stockanalysis.com/stocks/wmt/forecast/).

The complete QDD series was used consistently. Each November-ending period is:

\[
P1=\frac{2.5}{12}FY2027+\frac{9.5}{12}FY2028
\]

\[
P2=\frac{2.5}{12}FY2028+\frac{9.5}{12}FY2029
\]

Consensus net income is the rebased EPS multiplied by this run’s constant diluted shares; it is not the vendor’s implied share count.

### Basis alignment

Walmart’s FY2027 guidance is 4%–5% net-sales growth, 7%–8.5% adjusted operating-income growth, approximately 24% tax, approximately 4% capex and adjusted EPS of $2.80–$2.87. Guidance is constant-currency and excludes unpredictable investment fair-value changes. [Walmart, Q2 FY2027 earnings release, guidance, p. 4](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/2026/08/20/walmart-releases-q2-fy27-earnings/q2-fy27-earnings-release.pdf).

Walmart’s adjusted EPS removes investment gains and losses and certain identified one-offs. The model similarly normalizes those items, but also removes income earned by separately valued excess assets. Walmart reported **$352 million S** of TTM interest income, providing an upper bound—not a forecast—for this residual basis difference. [Walmart, July 2026 Form 10-Q, ROI reconciliation, lines 856–879](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm).

For the gap decomposition:

- **Basis** is therefore bounded between zero and the after-tax, revenue-scaled $352 million.
- **Scale** equals the revenue gap multiplied by O2’s modeled net margin.
- **Margin** is the remainder. Because analyst adjustment and financing schedules are inaccessible, this residual may include undisclosed financing assumptions and is not a pure operating-margin estimate.

Consensus exceeds O2 net income by $1.75 billion in period 1 and $3.73 billion in period 2. Current primary evidence does not establish that Walmart will achieve those margins. Management reports double-digit U.S. ecommerce incremental margins, but explicitly has not committed to a consolidated incremental-margin target. [Walmart, Q2 FY2027 call transcript, pp. 6 and 12–13](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/2026/08/20/walmart-releases-q2-fy27-earnings/q2-fy27-earnings-call-transcript.pdf).

## Outside fair-value methods

### Accessible Morningstar method

Morningstar’s latest accessible detailed report has financial inputs dated November 21, 2025 and reports:

- Fair value **$62 S**.
- Cost of equity 7.5%, pretax debt cost 5.3% and WACC **7.3% S**.
- Ten-year detailed forecasting followed by a fade, with perpetuity in year 20.
- Stage-II earnings growth 4.3% and investment rate 34%.
- Projected diluted shares of 7,970 million.
- A terminal convention under which new investment earns WACC.

[Morningstar, Walmart Equity Analyst Report, valuation summary, pp. 16–17; methodology, pp. 20–21](https://invest.firstrade.com/ms/equity_reports/sr/2026/0P000005UH_20260219_RT.pdf).

Morningstar’s September 30, 2026 market outlook reports a newer **$81 S** fair value and wide-moat rating, but not the underlying current DCF schedule. [Morningstar, Q4 2026 North America Market Outlook, “Updated List of Overvalued Mega-Cap Stocks,” p. 41](https://arc2.morningstar.com.au/Document/Preview/291853).

The accessible report discounts free cash flow to the firm at WACC. This run discounts owner cash flow to common equity at the policy-specified equity hurdle. Consequently, Morningstar’s 7.3% rate is a diagnostic convention difference, not a correction.

Changing only the discount rate from 9.56% to 7.3% raises the weighted value from $32.91 to **$48.53 D**. No operating cash flow was changed in that diagnostic.

### Moat duration

Morningstar expects Walmart’s ROIC to exceed WACC for approximately two decades and attributes the moat primarily to cost scale and brand. Its operating assumptions included about 4.1% long-run revenue growth and a consolidated operating margin around the mid-5% range. The run’s O1 path reaches a **5.58% D** period-10 operating margin, but the probability-weighted model includes three other mechanisms and uses a higher hurdle.

Walmart’s primary evidence supports current advantages:

- Ecommerce grew 23%, advertising 38% and marketplace 52%.
- U.S. ecommerce produced double-digit incremental margins.
- More than 50% of ecommerce fulfillment volume passed through automated facilities.
- Core-category U.S. comps generally remained in a 3%–4% range.

[Walmart, Q2 FY2027 call transcript, pp. 3–7](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/2026/08/20/walmart-releases-q2-fy27-earnings/q2-fy27-earnings-call-transcript.pdf).

That evidence does not establish marginal returns above 9.56% through year 20. The model’s period-10 RONICs are 8.48%, 5.79%, 4.32% and 1.64%; no terminal return depends on unproven excess-return duration.

## Outcome and topic review

No omitted stand-alone outcome was found. Outside topics remain conditions inside the four existing mechanisms:

- Faster platform profit and automation support O1 and O2.
- Persistent price investment, fuel and consumer pressure support O3.
- Capital intensity, depreciation, claims and unsuccessful platform integration support O4.
- Pharmacy regulation, macro conditions, competition and legal risk cut across several outcomes and do not form nonoverlapping tails.

One topic was underrepresented in the earlier outside-topic table: the management reorganization under John Furner. Walmart centralized advertising, membership, data, Vizio and marketplace under a chief growth officer while assigning new leaders to all three reportable segments. This supports the already modeled platform mechanism, but supplies no quantified revenue, margin or reinvestment change. [Walmart, January 16, 2026 Form 8-K exhibit, “Walmart Announces Leadership Changes,” paragraphs 1–9](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000023/pressrelease-11626.htm).

The October debt offering was already corrected in the refute stage. The SEC filing confirms $3 billion of U.S. notes and C$5 billion of Canadian notes, but the use of proceeds remains unreported as of the valuation date. [Walmart, October 23, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/104169/000119312526429539/d184548d8k.htm).

## Corrections

No calculation, outcome, probability or valuation correction is applied.

The only coverage amendment is the explicit mapping of the leadership/platform centralization topic to O1 and O2. Because those outcomes already model the mechanism, it has no signed value effect.

## Outcome integrity

- **O1 Platform Flywheel:** ecommerce, marketplace, fulfillment, membership and advertising reinforce retail traffic and improve mix. Resolved by sustained absolute platform profitability, capex normalization and owner-cash margin above 2% without added leverage.
- **O2 Store-Led Compounder:** stores remain productive fulfillment nodes; ordinary automation and platform income offset delivery, wage and depreciation pressure. Resolved by three to five annual filings showing stable core growth, modest margin expansion and capex around 3.5%–3.8%.
- **O3 Price Defense:** Walmart funds persistent price gaps; units and share rise, but delayed elasticity and fulfillment costs suppress owner cash. Resolved after rollback-funded comparisons reveal unit response, permanent price reductions and supplier funding.
- **O4 Omnichannel Retrenchment:** automation and platform investments fail to cover depreciation, claims and integration costs, leading to impairments or capacity retrenchment. Resolved by sustained operating deterioration, impairments, facility closures or curtailed deployment.

## Final tables

### Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | **Data-aggregator consensus:** QDD’s FY2027–FY2029 revenue/EPS estimates, cross-checked against StockAnalysis’s S&P Global series, imply rebased P1 revenue/NI of $777,603.63/$25,060.27 and P2 of $813,221.33/$28,080.90. These exceed O2, but the analyst adjustment, financing and reinvestment schedules are inaccessible. Walmart’s guidance supports growth and incremental-margin improvement but not the complete consensus margin path. Recommend retaining the model pending reported results. | **Unresolved** | **No** | If only P1/P2 net income is replaced and all reinvestment/later cash flows remain unchanged: O1 **+$0.34**, O2 **+$0.59**, O3 **+$1.19**, O4 **+$3.37**, weighted **+$0.77**; estimate. |
| **C2** | Outside discrepancy | **Direct institutional research:** Morningstar’s accessible detailed DCF uses a 7.3% WACC, FCFF, 7,970 million shares and a year-20 perpetuity, versus this run’s 9.56% equity hurdle and common-owner cash flow. This is a method difference, not a reproduced error. The policy rate cannot be replaced by WACC. | **Rejected** | **No** | Rate-only diagnostic: O1 **+$22.18**, O2 **+$15.12**, O3 **+$10.46**, O4 **+$1.32**, weighted **+$15.62**; estimate. |
| **C3** | Outside discrepancy | **Direct institutional research:** Morningstar assumes wide-moat excess returns persist for roughly two decades. Primary evidence confirms current scale, automation and distribution advantages, but not the duration or marginal return required. Recommend retaining the run’s period-10 fades until absolute platform profits and capital returns are disclosed. | **Unresolved** | **No** | Setting only terminal RONIC equal to the run’s 9.56% hurdle: O1 **+$0.69**, O2 **+$2.85**, O3 **+$3.91**, O4 **+$5.06**, weighted **+$2.52**; estimate. |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| **P1 — Nov. 15, 2027** | Consensus, rebased | **777,603.63 D** | **25,060.27 D** | **3.1492 D** |
| P1 | Probability-weighted model | 763,617.29 D | 22,456.55 D | 2.8220 D |
| P1 | O2 Store-Led Compounder | 764,519.10 D | 23,312.86 D | 2.9296 D |
| **P2 — Nov. 15, 2028** | Consensus, rebased | **813,221.33 D** | **28,080.90 D** | **3.5288 D** |
| P2 | Probability-weighted model | 794,418.38 D | 23,532.62 D | 2.9572 D |
| P2 | O2 Store-Led Compounder | 795,751.02 D | 24,352.77 D | 3.0603 D |

### Gaps

Consensus less O2; the low and high margin residuals correspond respectively to the high and zero basis cases.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| **P1** | **1,747.41 D** | **$0–$277.95 D** ordinary-interest bound | **398.99 D** | **$1,070.47–$1,348.42 D** residual |
| **P2** | **3,728.12 D** | **$0–$289.30 D** ordinary-interest bound | **534.65 D** | **$2,904.17–$3,193.47 D** residual |

### Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Fiscal guidance and consensus | O1/O2/O3 | **New compare diagnostic.** FY2027 guidance is 4%–5% sales growth and $2.80–$2.87 adjusted EPS; consensus is modestly above it and materially above O2 by P2. | No adoption without reported margins and analyst basis schedules. |
| Ecommerce and commerce-solutions profit | O1; conditions O2 | **Already weighed.** Ecommerce +23%, advertising +38%, marketplace +52%, and double-digit U.S. ecommerce incremental margins. | Higher sustained absolute platform profit would shift operating performance toward O1. |
| Tariff-refund price investment and rollbacks | O3; conditions O1/O2 | **Already weighed.** Approximately $2.9 billion refund and more than 11,000 rollbacks; permanency and supplier funding remain unknown. | Durable price investment without adequate unit response would strengthen O3. |
| Automation, capex and depreciation | All IDs | **Already weighed.** More than 50% of ecommerce fulfillment volume automated, but capex is approximately 4% and depreciation pressure is rising. | Net savings above depreciation support O1; underutilized capacity supports O4. |
| Consumer trade-down and fuel | O2/O3/O4 | **Already weighed.** Management expected more than $2 billion of incremental FY2027 fuel-related cost. | Prolonged pressure raises O3/O4 conditions; it is not a separate outcome. |
| Pharmacy maximum-fair-price regulation | All IDs | **Already weighed.** Approximately 125-basis-point Walmart U.S. comp headwind despite prescription-volume growth. | Changes reported sales and mix; insufficient alone for a separate mechanism. |
| Membership economics | O1/O2 | **Already weighed.** Walmart+ and Sam’s membership continue growing, but complete member counts and cohort economics are undisclosed. | Verified renewal and incremental-spend economics would support O1. |
| Vibe/Vizio advertising integration | O1/O4 | **Already weighed.** Vibe integration costs approximately 20 basis points of FY2027 OI growth; consideration and returns undisclosed. | Successful scaling supports O1; impairment or weak retention conditions O4. |
| Agentic commerce and centralized platforms | O1/O2 | **Earlier mechanism present; leadership reorganization was missing from the topic table.** Walmart centralized advertising, data, membership, Vizio and marketplace capabilities. | Added to topic coverage; no value effect because O1/O2 already model it. |
| International platform reuse and Flipkart timing | O1/O2 | **Already weighed.** International ecommerce and advertising are growing, but India, China, Mexico, currency and event timing remain material. | Sustained segment profit growth supports O1/O2. |
| Amazon, Costco and Target replication | All IDs | **Already weighed.** Rivals possess material advertising, membership and same-day fulfillment capabilities. | Caps O1 and raises competitive pressure in O3/O4; no nonoverlapping outcome. |
| Privacy, personalized pricing and Spark regulation | O1/O3/O4 | **Already weighed.** Current FTC actions impose inquiries or specific constraints, not a quantified consolidated earnings loss. | A binding data-use or pricing restriction would reduce O1 economics. |
| October debt issuance and proceeds | All IDs | **Absent in weigh; corrected in refute.** $3 billion and C$5 billion of new notes are confirmed; actual proceeds use remains unreported. | Already included through corrected debt, cash and interest; no further change. |
| Inventory, FX and quarterly event timing | O1/O2/O3 | **Already conditioned.** Inventory grew faster than constant-currency sales, currency benefited reported revenue, and Flipkart timing shifts revenue between quarters. | Affects period timing and working capital, not a separate long-run mechanism. |

### Bridge

Every row changes one convention from the $32.91 weighted model; rows are not combined.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---|---|
| Morningstar accessible detailed DCF, $62 fair value | Discount rate 9.56% equity hurdle → 7.3% WACC; cash flows unchanged | O1 +$22.18; O2 +$15.12; O3 +$10.46; O4 +$1.32; **weighted +$15.62**, producing $48.53 | — |
| Morningstar terminal convention | Set terminal marginal RONIC equal to this run’s unchanged 9.56% hurdle; alter only terminal reinvestment | O1 +$0.69; O2 +$2.85; O3 +$3.91; O4 +$5.06; **weighted +$2.52** | — |
| Morningstar accessible detailed share count | 7,957.746 million → 7,970 million; equity numerators unchanged | O1 −$0.07; O2 −$0.05; O3 −$0.04; O4 −$0.01; **weighted −$0.05** | Morningstar’s later share forecast is unavailable. |
| Morningstar year-20 moat fade | Extend the explicit/fade horizon from year 10 to year 20 | — | Stage-II annual RONIC, growth and investment paths are not disclosed; applying a generic extension would invent cash flows. |
| Morningstar September 2026 $81 fair value | Current valuation method | — | Only the fair value and moat rating are accessible; current detailed drivers, WACC, share count and stage values are unavailable. |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **Platform Flywheel** | **30% J** | **$44.24 D** |
| **O2** | **Store-Led Compounder** | **45% J** | **$32.43 D** |
| **O3** | **Price Defense** | **20% J** | **$24.26 D** |
| **O4** | **Omnichannel Retrenchment** | **5% J** | **$3.84 D** |
|  | **Probability-weighted scenario value** | **100%** | **$32.91 D** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| **None — no outside discrepancy was adopted** | — | **Unchanged** | **Unchanged** |