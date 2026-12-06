# ExxonMobil Compare — November 15, 2026

No outside disagreement supported a change to the corrected model. Outcome probabilities and per-share values remain unchanged, and the probability-weighted scenario value remains **$128.24 per share**.

The material outside disagreements are:

- Consensus expects much higher period-1 earnings than either O1 or the probability-weighted model, but ExxonMobil does not provide comparable 2027 revenue or earnings guidance and the consensus basis is not fully disclosed.
- An automated outside DCF reaches roughly $200 using an 8.5% firm discount rate, FCFF, and 2.5% terminal growth. Applying only its lower discount rate to this run raises the diagnostic value by $22.03; that convention is rejected because the policy requires the 9.56% equity hurdle for owner cash flow.
- Another outside fair value of $131.60 blends DCF, relative valuation and consensus. Its detailed DCF schedule is unavailable, while half its method is outside this run’s valuation convention.
- The reported possible Infineum sale and pending EU methane-rule delay were missing topics. Neither has the primary evidence or economics needed to alter an outcome.

No market quote, price target, rating or reverse DCF entered the decision.

Tags used below: **[S]** sourced fact; **[D]** derived amount; **[J]** judgment. Dollar schedules are USD millions except per-share amounts.

## Evidence hierarchy and coverage

| Rank | Source class | Treatment |
|---:|---|---|
| 1 | SEC filings, company documents, government and regulator records | Controlling evidence for factual findings and changes |
| 2 | Official earnings-call transcript | Primary evidence for what management and analysts said; management projections remain prospective |
| 3 | S&P Global consensus through Simply Wall St | Selected consensus series because it exposes revenue, earnings, analyst count and FY2026–FY2028; still an aggregator |
| 4 | Method-disclosed automated research | Used only for diagnostic bridges |
| 5 | News, trade press, forums and social media | Leads only; no unverified claim entered the model |

No current full sell-side report was freely accessible. Morningstar’s September 30 company report was visible, but its fair value, uncertainty, moat rating and downloadable report were locked. That is a disclosed coverage gap, not an inferred value. [Morningstar, *XOM Stock Price Quote*, company report and locked “Price vs Fair Value” fields](https://www.morningstar.com/stocks/XNYS/XOM).

## Consensus selection and rebasing

Simply Wall St identifies S&P Global Market Intelligence as its data provider and says 20 of 43 covering analysts supplied estimates used in the report. Its forecast section was last updated November 11, while the page analysis was refreshed November 15 at 01:59 UTC. The exposed forecasts were: [Simply Wall St, *ExxonMobil Holdings Future Growth*, forecast table and “Data Sources/Analyst Sources”](https://simplywall.st/stocks/us/energy/nyse-xom/exxonmobil-holdings/future).

| Fiscal year | Revenue [S] | Earnings [S] | Analysts |
|---|---:|---:|---:|
| FY2026 | $433,478 | $53,310 | 14 |
| FY2027 | $434,970 | $52,865 | 14 |
| FY2028 | $410,550 | $45,619 | 12 |

The source labels its second series “earnings” but does not establish whether every contributor supplied GAAP or normalized figures. Consequently, it is treated as a consensus net-income proxy, not as a verified GAAP forecast.

Rebasing calculations:

- Period 1, ending November 15, 2027:  
  `46/365 × FY2026 + 319/365 × FY2027`.
- Period 2, ending November 15, 2028:  
  `46/365 × FY2027 + 320/366 × FY2028`.  
  The 2028 fraction reflects the leap year.
- EPS is derived using the run’s constant diluted share count of **4,079.222444 million**, eliminating outside share-count differences.

An alternative current aggregator reported FY2026–FY2028 revenue of $438,202, $427,042 and $401,955 million and normalized EPS of $13.68, $12.68 and $10.57, but did not identify its consensus provider. This dispersion reinforces the basis limitation rather than supplying a model correction. [QDD Research, *XOM Stock Report*, “Estimates and valuation,” rows FY2026–FY2028](https://www.qddresearch.com/us/xom/).

## What the first-year disagreement implies

ExxonMobil filed nine-month 2026 revenue of $314,319 million and common net income of $34,121 million. The selected FY2026 consensus therefore embeds fourth-quarter revenue of **$119,159 million [D]** and net income of **$19,189 million [D]**. ExxonMobil’s Q3 GAAP common income was $15,413 million; adjusted earnings were $17,505 million. [ExxonMobil, Q3 2026 Form 10-Q, Statement of Income, p. 3](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/xom-20260930.htm); [ExxonMobil, *Third-Quarter 2026 Results*, pp. 1 and 4](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000018/livef8k3q26991.htm).

Management guided to higher Product Solutions maintenance in Q4, approximately 350,000 boe/day of continued Middle East production disruption, and full-year cash capex of $27–$29 billion. It did not guide revenue or earnings. [ExxonMobil, *3Q26 Prepared Remarks*, “Looking Ahead to 4Q26,” p. 8](https://d1io3yog0oux5.cloudfront.net/_82d6c11f3c1383cd4a66967409766945/exxonmobil/db/2404/22766/pdf/3Q26_Prepared_Remarks.pdf).

The consensus is therefore a genuine outside disagreement, but primary evidence does not establish that its implied Q4 or 2027 earnings level is the central operating path. O1 already assumes that exceptional Q3 refining conditions persist for part of period 1 before normalizing.

The gap decomposition uses:

- `net-income gap = consensus − O1`;
- `scale = (consensus revenue − O1 revenue) × O1 net margin`;
- `joint basis/margin residual = gap − scale`.

The selected aggregator does not disclose enough to separate its accounting basis from a pure operating-margin difference. Thus the residual is shown so the arithmetic adds, but is not mislabeled as a verified margin effect.

## Outside fair-value diagnostics

### Fundamentalytics

Fundamentalytics’ automated DCF reports approximately **$200 per share**, using:

- $37.3 billion of trailing FCFF after stock compensation and with after-tax interest added back;
- five years of cash-flow growth followed by a fade to 2.5%;
- an 8.5% firm discount rate;
- cash added and debt and other claims subtracted.

Its combined approximately $220 value also includes residual-income and justified-price-to-book methods. [Fundamentalytics, *XOM Stock: Fair Value, Revenue & Market Cap*, “How we got here” and “Valuation models”](https://fundamentalytics.com/stocks/xom/).

Only conventions that this run’s schedules permit were changed:

- Replacing 9.56% with 8.5%, with all operating paths unchanged, raises the probability-weighted diagnostic from $128.24 to **$150.28**, a **+$22.03** effect.
- Changing terminal growth alone to 2.5% changes the weighted diagnostic to **$127.86**, a **−$0.39** effect. This is not uniformly positive because O2 already uses 2.75%, while growth in weak-return outcomes requires additional reinvestment.
- The five-year FCFF path cannot be reproduced because the source does not publish annual FCFF, capex, working capital, terminal reinvestment or share-count schedules.

Neither diagnostic is applied. An 8.5% WACC is not the required equity hurdle for this run’s after-interest owner cash flow. The required 9.56% remains supported by the November 13 Treasury 10-year par yield of 5.15% plus Damodaran’s November 1 trailing adjusted-payout ERP of 4.41%. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Aswath Damodaran, *Implied ERP*, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

### Fair Price Index

Fair Price Index reported a **$131.60** blended fair value on November 5, comprising 50% DCF, 30% relative valuation and 20% consensus. It assumes refining economics normalize from the exceptional 2026 quarter, but does not disclose the DCF discount rate, annual cash flows, horizon, terminal return, share count or reinvestment schedule. [Fair Price Index, *Exxon Mobil Fair Value Report, November 2026*, “Why the model lands at $131.60”](https://www.fairpriceindex.com/stock/XOM/reports/2026-11-05).

The cyclical-normalization topic is already represented across O1, O3 and O5. The outside value cannot be bridged numerically without inventing its missing DCF inputs, and the relative/consensus half is outside the policy’s DCF convention.

## Newly identified topics

### EU methane regulation

Management accurately said on October 30 that the European Parliament had voted for a three-year delay. However, that was not final legislation. By November 6 the Council had adopted a one-year postponement position and was seeking an agreement with Parliament. [ExxonMobil, Q3 call transcript, pp. 4–5](https://d1io3yog0oux5.cloudfront.net/_846a550cf4695dce9fa5578132c6e6a1/exxonmobil/db/2288/22725/webcast_transcript/Transcript_-_ExxonMobil_3Q_2026_Earnings_Call.pdf); [European Parliament, procedure 2026/0325(COD), October 22 adopted-text summary](https://oeil.europarl.europa.eu/oeil/en/document-summary?id=1920882); [Council of the EU, *Methane regulation: Council agrees to postpone monitoring rules for one year*, November 6](https://www.consilium.europa.eu/en/press/press-releases/2026/11/06/methane-regulation-council-agrees-to-postpone-monitoring-rules-for-one-year/pdf/).

The correct valuation-date status is pending interinstitutional negotiation. It conditions European compliance cost and market access in O1, O3 and O5 but supplies no enacted cost or volume input, so no probability or value changes.

### Possible Infineum sale

Reuters, citing the Financial Times, reported that ExxonMobil and Shell were exploring an approximately $8 billion sale of their 50/50 Infineum additives joint venture. [Reuters via Euronext, *Shell- and Exxon-backed UK chemicals group weighs $8 billion sale*, October 22](https://live.euronext.com/en/financial-news/shell-and-exxon-backed-uk-chemicals-group-weighs-8-billion-sale-ft-reports).

No ExxonMobil filing, release or call transcript confirmed a process, price or signed agreement. The Q3 10-Q only states that asset dispositions remain part of an ongoing portfolio-management program. [ExxonMobil Q3 2026 Form 10-Q, Liquidity and Capital Resources, p. 35](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/xom-20260930.htm).

Adoption would require transaction terms, ExxonMobil’s attributable proceeds, tax and debt treatment, and Infineum’s earnings and capital contribution. Without them, neither a one-time asset value nor the loss of future Specialty Products cash flow can be measured.

## Source retrieval

All listed web sources were opened or reread on **November 15, 2026, between 03:23 and 03:29 CST**. The consensus forecast’s own update dates are separately stated above. Calculations used PowerShell decimal arithmetic; the control calculation produced `100 / 1.10 = 90.909090909091`, and probabilities summed to exactly 1.000000000000.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | S&P Global consensus through Simply Wall St, an aggregator, implies P1 revenue of $434,781.967m and net income of $52,921.082m versus O1’s $406,523.502m and $40,457.135m. The selected consensus embeds $19,189m of Q4 2026 income, while management supplied no earnings guidance and warned of higher maintenance. Its GAAP/normalized basis is not disclosed. Retain as a diagnostic, not an operating-path correction. | Unresolved | No | O1–O5 and weighted value: **not computable** because consensus provides no capex, D&A, working-capital, other-reinvestment or financing bridge |
| **C2** | Outside discrepancy | Fundamentalytics, an automated research/data site, reports an approximately $200 FCFF DCF using an 8.5% firm discount rate, five-year growth and 2.5% terminal growth. Its rate and cash-flow basis differ from the policy’s 9.56% equity hurdle and owner-cash bridge. Reject as a correction; retain convention diagnostics. | Rejected | No | **Rate-only estimate:** O1 +$25.09; O2 +$47.81; O3 +$15.06; O4 +$8.18; O5 +$3.26; weighted +$22.03. **Terminal-growth-only estimate:** O1 $0.00; O2 −$5.19; O3 +$1.51; O4 +$0.05; O5 −$4.40; weighted −$0.39 |
| **C3** | Outside discrepancy | Fair Price Index, an automated/blog valuation, reports $131.60 using 50% DCF, 30% peer valuation and 20% consensus. Its DCF schedule and discount convention are not disclosed; the non-DCF half is outside this run’s method. | Unresolved | No | O1–O5 and weighted value: **not computable** because the annual DCF drivers and component values are absent |
| **C4** | Outside discrepancy | Reuters/FT reported a possible approximately $8bn Infineum sale. No company filing, release or transcript confirms a signed sale, gross proceeds attributable to ExxonMobil, taxes, assumed debt or the earnings being divested. | Unresolved | No | O1/O3/O4 and weighted value: **not computable**; transaction proceeds and lost owner cash are both missing |
| **C5** | Outside discrepancy | ExxonMobil reported Parliament’s three-year methane-rule delay vote, but official EU records show that the Council subsequently adopted a one-year position and final negotiations remained pending at the valuation date. Add the regulatory timing issue to the topic map, but do not model an unenacted cost change. | Partly confirmed | No | O1/O3/O5 and weighted value: **not computable**; final dates, compliance costs and affected volumes are unavailable |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| **P1: to 2027-11-15** | Consensus, rebased [D] | $434,781.967 | $52,921.082 | $12.973326 |
| **P1: to 2027-11-15** | Probability-weighted model [D] | $394,307.276 | $34,342.528 | $8.418891 |
| **P1: to 2027-11-15** | O1 Core delivery [D] | $406,523.502 | $40,457.135 | $9.917855 |
| **P2: to 2028-11-15** | Consensus, rebased [D] | $413,768.957 | $46,547.903 | $11.410974 |
| **P2: to 2028-11-15** | Probability-weighted model [D] | $409,732.787 | $36,981.360 | $9.065787 |
| **P2: to 2028-11-15** | O1 Core delivery [D] | $426,880.517 | $43,691.925 | $10.710846 |

## Gaps

Consensus minus highest-probability outcome O1; USD millions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| **P1** | **+$12,463.947** | **Not computable:** share-count basis is neutralized, but the aggregator does not identify GAAP versus normalized components | **+$2,812.277**, using O1 margin of 9.951979% | **Not computable as a pure margin effect.** Joint basis/margin residual is **+$9,651.670**, making the decomposition add exactly |
| **P2** | **+$2,855.978** | **Not computable:** same basis limitation | **−$1,341.990**, using O1 margin of 10.235165% | **Not computable as a pure margin effect.** Joint basis/margin residual is **+$4,197.968**, making the decomposition add exactly |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Refining tightness and normalization | O1/O3/O5 | Already weighed. Q3 transcript attributes shortages to Middle East and Russian outages and says normalization may take through 2027 or longer. | No additional change; O1 partially retains strength, O3 normalizes, O5 captures structural overcapacity |
| Permian recovery and automation | O2/O3/O4 | Already weighed. Automated rigs are operating, but mature-well recovery and full-cycle economics remain early. | Material verified gains support O2; ordinary decline O3; deployment failure O4 |
| Longtail and Guyana queue | O1/O2/O4 | Already weighed. Longtail received FID and approval before the valuation date. | Delivery supports O1; projects beyond the sanctioned queue support O2; correlated delays or fiscal disputes support O4 |
| Golden Pass, Papua and Rovuma LNG | O1/O3/O4 | Already weighed. Golden Pass is ramping; Papua/Rovuma interests increased, but Rovuma still had stakeholder conditions. | Successful delivery supports O1; supply competition O3; delays or overruns O4 |
| Chemical overcapacity | O1/O3/O5 | Already weighed. Q3 chemical margins remained below the historical range. | Product upgrades mitigate O1; prolonged cyclical weakness O3; structural demand/capacity reset O5 |
| CCS, data centers and new materials | O2/O1/O3 | Already weighed. Nucor CCS is operating, but consolidated contract economics and data-center FID remain unavailable. | Enters O2 only when material owner cash is demonstrated |
| Trading and optimization | O1/O3 | Already weighed. Volumes expanded, but 2026 disruption amplified opportunities. | Durable asset optimization supports O1; normalization belongs in O3 |
| Capital returns | All outcomes | Already weighed. Repurchases remain conditional on reasonable markets and are excluded from share accretion by policy. | Financing consequence only; no operating outcome |
| EV adoption and oil-demand displacement | O3/O5 | Already weighed. Gradual displacement is O3; faster displacement with slow capacity exit is O5. | No additional change |
| Middle East and shipping disruption | All outcomes | Already weighed as a cross-cutting condition. | Near-term price, volume and working-capital condition; not a separate outcome |
| Venezuela, Kazakhstan and acquisitions | O1/O2/O4 | Already weighed. No binding project or acquisition terms. | Enters only after committed ownership, price, FID and funding become observable |
| EU methane-rule timing | O1/O3/O5 | **Missing.** Parliament proposed three years; Council adopted one year; final legislation pending. | Conditions European market access and compliance cost; no numerical change until final rules and affected economics exist |
| Possible Infineum sale | O1/O3/O4 | **Missing and unverified.** Reuters/FT report only; no company confirmation. | On a signed transaction, add net proceeds once and remove attributable future owner cash; presently not computable |
| Angola/Cyprus exploration | O2 | **Under-argued.** Management reports discoveries and about $1bn annual exploration spending, but no disclosed commercial FID or project economics. | Supports O2 only after sanction and material expected cash contribution |
| No December plan event | O1–O4 | **Missing but not causal.** Management expects a later press release and Q4-call update instead. | Changes when evidence becomes observable, not the operating mechanism |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Fundamentalytics DCF, approximately $200 | Discount rate: 9.56% → 8.5%; all operating paths retained | **+$22.03 weighted**, producing $150.28 | — |
| Fundamentalytics DCF | Terminal growth changed to 2.5%; period-1–10 paths and 9.56% retained | **−$0.39 weighted**, producing $127.86 | — |
| Fundamentalytics DCF | Five-year FCFF growth followed by fade | — | Annual growth/fade and terminal-year schedule not published |
| Fundamentalytics DCF | Owner cash → FCFF after stock pay and after-tax interest | — | No annual capex, working-capital, other-reinvestment or debt reconciliation |
| Fundamentalytics DCF | Share count, terminal return and moat life | — | Absolute share count, terminal RONIC and moat-life assumptions not disclosed |
| Fair Price Index, $131.60 blended value | Cyclical refining normalization | — | No annual DCF schedule or isolated normalized-margin input |
| Fair Price Index | 50% DCF / 30% relative / 20% consensus | — | Component values and DCF conventions are absent; relative and consensus components are outside the policy |
| Morningstar | Company report visible, fair-value fields locked | — | Fair value, discount rate, horizon, share count and moat-life assumptions inaccessible |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | Core delivery | **44%** | **$146.17** |
| **O2** | Technology breakout | **12%** | **$238.76** |
| **O3** | Mature harvest | **27%** | **$98.57** |
| **O4** | Execution drag | **13%** | **$57.16** |
| **O5** | Demand reset | **4%** | **$30.84** |
|  | **Probability-weighted scenario value** | **100%** | **$128.24** |

## Change log

No outside discrepancy was adopted into an outcome, probability or value; therefore there are no change-log rows.