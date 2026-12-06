# OPEN — Compare stage

## Conclusion

No outside discrepancy supports changing the model, outcomes, or probabilities. The refute-corrected probability-weighted value remains **$0.435071 per share**.

Outside consensus assumes a much faster revenue rebound than the model, but also substantially better margins. Neither forecast includes an auditable owner-cash bridge, reinvestment schedule, financing path, or terminal assumptions. The full sell-side reports behind recent ratings were inaccessible; reported price targets were excluded from the DCF.

All cited web sources were last checked **November 11, 2026, 18:06 CT**. Amounts are USD millions except per-share data. “Sourced” means the source publishes the figure; it does not make a forecast factual.

## Source quality and coverage

1. **Primary—highest weight:** Opendoor’s Q3 2026 10-Q, earnings release, presentation, and official product pages; partner and regulator documents. The [Q3 10-Q cover](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), lines 43–65, reports 930.238919 million common shares on October 29; lines 1,537–1,556 identify the dilutive securities. The presentation’s page 23, lines 458–471, provides management’s illustrative ANI break-even framework.

2. **Sell-side—medium weight but incomplete access:** Secondary reporting of Goldman Sachs’ November 6 report identifies contribution-margin pressure, spring inventory, and profitability risk. The underlying report was unavailable. [Investing.com, “Goldman Sachs reiterates Opendoor stock Sell rating on margin pressure,” lines 35–41](https://www.investing.com/news/analyst-ratings/goldman-sachs-reiterates-opendoor-stock-sell-rating-on-margin-pressure-93CH-5006860).

3. **Data aggregators—lower weight:** QDD provides a complete 2026–28 revenue and EPS series, but does not disclose its forecast basis or data provider. StockAnalysis identifies S&P Global and TipRanks as providers but hides 2027–28 data and explicitly says its EPS is non-GAAP adjusted. [QDD estimates, lines 92–111](https://www.qddresearch.com/us/open/); [StockAnalysis forecast, lines 188–228](https://stockanalysis.com/stocks/open/forecast/).

4. **Automated valuation services—diagnostic only:** Simply Wall St exposes a $16.57 DCF result and its generic method, but not OPEN’s cash-flow schedule, discount rate, or terminal-growth input. [OPEN valuation page](https://simplywall.st/stocks/us/real-estate-management-and-development/nasdaq-open/opendoor-technologies/valuation?blueprint=3995756); [DCF methodology, lines 77–116](https://support.simplywall.st/hc/en-us/articles/4751563581071-Understanding-the-Valuation-section-in-the-company-report).

Alpha Spread hid its value and inputs; Sirius Investors’ report was inaccessible; no current, auditable Morningstar OPEN report was available. These are coverage gaps.

## Consensus alignment

The QDD annual inputs used were:

- FY2026 revenue **$3,770**, EPS **$(0.62)**.
- FY2027 revenue **$7,243**, EPS **$(0.39)**.
- FY2028 revenue **$9,172**, EPS **$(0.39)**.

These are sourced facts about the page’s displayed estimates, not predictions adopted by this analysis. QDD’s page was dynamic and other cached snapshots differed; the figures above are the opened-page values at the report cutoff.

The period rebases are derived as follows:

- Period 1, November 12, 2026–November 11, 2027:  
  `50/365 × FY2026 + 315/365 × FY2027`.
- Period 2, November 12, 2027–November 11, 2028:  
  `50/366 × FY2027 + 316/366 × FY2028`.
- Consensus net income equals rebased EPS times the run’s constant **961.776919 million** diluted shares.

The probability-weighted and Marginal Survivor figures include refute finding R8’s remaining-Q4 tax correction in period 1.

StockAnalysis’ FY2026 EPS estimate of **$(0.26)** was not mixed into this table because it explicitly uses adjusted EPS. Opendoor’s own reconciliation shows adjusted net loss excludes SBC, market-condition RSUs, inventory-adjustment timing, restructuring, and other items; Q3 GAAP loss was $218 million versus adjusted loss of $66 million. [Q3 presentation, pages 14 and 17–18, lines 247–260 and 315–345](https://investor.opendoor.com/static-files/4c63383d-5815-45e9-8d97-f220167d951b).

## Net-income gap interpretation

The gap is `consensus net income − Marginal Survivor net income`; positive means consensus is less loss-making.

- **Basis:** The model removes income earned on excess assets because those assets are separately valued. Q3 other income was $8 million and consisted primarily of interest on cash, restricted cash, and money-market funds. I annualized that to **$32 million** as a diagnostic estimate. The consensus source does not disclose whether it contains that exact amount. [Q3 10-Q, statements lines 272–277 and other-income discussion lines 2,039–2,040](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- **Scale:** Consensus revenue less Marginal Survivor revenue, multiplied by the outcome’s modeled net margin.
- **Margin:** The exact residual. It includes any undisclosed basis differences beyond the estimated $32 million.

The result is counterintuitive but informative: because Marginal Survivor has a negative margin, applying that margin to consensus’ higher revenue would increase the loss. Consensus therefore requires a **$612 million period-1** and **$797 million period-2** favorable margin residual.

## Management’s omitted break-even framework

The weigh-stage outside-topic table missed management’s Q3 illustrative ANI break-even framework. Both cases use **24,000 annual transactions at $375,000**, or **$9.0 billion revenue**:

- Case A: 5% contribution margin, 3% adjusted operating expense, 2% net interest and other expense.
- Case B: 7%, 4%, and 3%, respectively.

Both produce zero adjusted net income. Management expressly labels these steady-state paired assumptions, not guidance, and says ANI break-even does not imply GAAP break-even. [Opendoor Q3 presentation, page 23, lines 457–471](https://investor.opendoor.com/static-files/4c63383d-5815-45e9-8d97-f220167d951b).

This conditions Underwriting Scale and Marginal Survivor but does not change them: it supports the need for approximately $9 billion of scale and strong contribution economics, while providing no date and excluding SBC and other GAAP costs.

## Reproducibility

All calculations are in [05-compare-consensus.ps1](</C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261111T225602Z-3971/workings/05-compare-consensus.ps1>), SHA-256 `991F6B93E46D2CB465594B6351892AB2B1C0F7402099BFBFFFEBD5B6D22D940C`. Its arithmetic, probability, and refute-value checks pass.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **QDD data aggregator:** rebased consensus revenue is $6,767.247 in P1 and $8,908.475 in P2, versus $3,701.200 and $3,754.719 probability-weighted model revenue. Management’s $9 billion framework is illustrative rather than dated guidance. | Unresolved—the outside revenue path has no disclosed operating drivers and primary evidence does not establish its timing. | No | Not computable by outcome or weighted value: no owner-cash, reinvestment, financing, or terminal schedule. |
| C2 | Outside discrepancy | **QDD data aggregator:** rebased consensus NI is $(405.396) in P1 and $(375.093) in P2, versus weighted model NI of $(629.770) and $(452.939), and Marginal Survivor NI of $(650.227) and $(555.020). | Unresolved—the forecast basis and margin bridge are undisclosed. | No | Not computable by outcome or weighted value for the same missing DCF inputs. |
| C3 | Outside discrepancy | **QDD data aggregator:** displays 971 million shares. Primary evidence supports 930.238919 million issued shares plus 27.591 million ordinary RSUs, 2.823 million options, and 1.124 million ESPP shares, producing the model’s 961.776919 million diluted convention. | Rejected—the aggregator’s rounded figure does not override the filing-derived count. | No | If 971m were substituted: A $(0.002119), B $(0.006705), C $(0.024101), D–F $0; weighted **$(0.004133)**, estimate. |
| C4 | Outside discrepancy | **StockAnalysis/S&P Global data aggregator:** FY2026 adjusted EPS is $(0.26), versus QDD’s apparently GAAP-oriented $(0.62). StockAnalysis explicitly labels its EPS non-GAAP adjusted; Opendoor’s reconciliation confirms large SBC and inventory-timing exclusions. | Rejected for the GAAP consensus table because the basis is not comparable. | No | $0 to the valuation; comparison-basis choice only. |
| C5 | Outside discrepancy | **Simply Wall St automated DCF:** publishes $16.57 per share, versus the model’s $0.435071 weighted value. Its generic method uses ten years of levered FCF and a Gordon terminal value, but its OPEN cash flows, rate, and terminal-growth input are hidden. | Unresolved—the result cannot be reproduced or aligned beyond horizon and share convention. | No | Raw level difference is +$16.134929, but this is not a convention effect. Outcome and weighted effects are not computable. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1: ending 2027-11-11 | Outside consensus, rebased | 6,767.247 | (405.396) | (0.421507) |
| P1: ending 2027-11-11 | Probability-weighted model | 3,701.200 | (629.770) | (0.654799) |
| P1: ending 2027-11-11 | D — Marginal Survivor | 4,195.000 | (650.227) | (0.676068) |
| P2: ending 2028-11-11 | Outside consensus, rebased | 8,908.475 | (375.093) | (0.390000) |
| P2: ending 2028-11-11 | Probability-weighted model | 3,754.719 | (452.939) | (0.470940) |
| P2: ending 2028-11-11 | D — Marginal Survivor | 4,106.250 | (555.020) | (0.577078) |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | +244.832 | +32.000 estimated other income | (398.699) at D’s (15.5000)% net margin | +611.531 residual |
| P2 | +179.927 | +32.000 estimated other income | (649.091) at D’s (13.5165)% net margin | +797.018 residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Profitability-target slippage | A–D; favors D/E | **Already weighed.** Q3 management acknowledged both ANI and adjusted-EBITDA targets were behind schedule. [Q3 call transcript, lines 184–194](https://stockanalysis.com/stocks/open/transcripts/724050-q3-2026/) | Already reflected in probabilities and near-term losses. |
| $9bn illustrative ANI break-even | C/D | **Absent previously.** Official presentation page 23 requires $9bn revenue with paired 5%/3%/2% or 7%/4%/3% contribution/opex/interest assumptions; not guidance and not GAAP break-even. | Conditions C/D; no probability change because no timing or forecast commitment exists. |
| Spring-inventory repricing and margin deterioration | C–E | **Already weighed.** Q3 contribution margin was 3.3%, current inventory adjustment $53m, and remaining spring cohorts extend into Q1. [Q3 presentation, page 16, lines 288–304](https://investor.opendoor.com/static-files/4c63383d-5815-45e9-8d97-f220167d951b) | Already in period-1 margins and C–E probabilities. |
| Acquisition growth versus unit economics | C/D/E | **Already weighed.** Q3 purchases rose to 4,865 while aged listed inventory increased to 18% and contribution margin declined. [Q3 presentation, page 2, lines 55–70](https://investor.opendoor.com/static-files/4c63383d-5815-45e9-8d97-f220167d951b) | Scaling without contribution improvement favors D/E; already reflected. |
| CNML, listing, and lower interest/volume | A/B | **Already weighed.** Management named interest expense as a percentage of volume as the asset-light transition measure. [Q3 call transcript, lines 263–273](https://stockanalysis.com/stocks/open/transcripts/724050-q3-2026/) | Already resolves A/B; product economics remain undisclosed. |
| Mortgage, title, Doma, and Fannie participation | A/B | **Already weighed.** Doma assets cost $10m and include Fannie Mae Title Acceptance participation; mortgage originations rose roughly fivefold quarter over quarter. [Q3 10-Q, Note 16, lines 1,649–1,652](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) | No change; starting volume and product revenue remain too small or undisclosed. |
| RealScout integration | A/B | **Already weighed.** RealScout confirms nationwide, agent-controlled offer distribution and 1%–2% bonus commissions. [RealScout integration announcement](https://learn.realscout.com/academy/opendoor-realscout-cash-now-more-later/) | Conditions A/B; nonexclusive and no disclosed volume or economics. |
| Realtor.com seller marketplace | A/B | **Missing previously.** Opendoor offers became available through Realtor.com’s seller marketplace and My Home dashboard on August 18. [Opendoor announcement](https://www.opendoor.com/articles/opendoor-offers-on-realtor-com) | Adds live distribution but no disclosed conversion or economics; no probability change. |
| Google home-listing carousel | C/D | **Missing previously.** Opendoor’s November 7 tracker says distribution expanded so eligible homes can appear in Google’s carousel. [Opendoor Accountable tracker](https://accountable.opendoor.com/) | Could improve buyer discovery and resale velocity; effect unquantifiable. |
| Underwriting dispersion and data feedback | C | **Under-argued previously.** Management says lower volume reduces the dataset and that newer models estimate sale price, holding time, and uncertainty bands. [Q3 call transcript, lines 295–308](https://stockanalysis.com/stocks/open/transcripts/724050-q3-2026/) | Supports C’s mechanism but not a demonstrated moat or probability change. |
| High-rate solvency and facility access | D–F | **Already weighed.** The filing reports generally 75%–90% senior and 95%–100% mezzanine advance rates and warns access may be unavailable on acceptable terms. [Q3 10-Q, lines 2,229–2,237 and 2,251–2,253](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) | Already distinguishes D, E, and F. |
| ROAD Act interpretation | A–F | **Already weighed.** Opendoor warns of significant adverse impact; Treasury’s proposed rule leaves the ordinary resale exception unresolved. [Q3 10-Q, lines 2,566–2,574](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm); [Treasury proposed rule, Federal Register pp. 66,800–66,828](https://www.govinfo.gov/content/pkg/FR-2026-10-23/pdf/2026-21675.pdf) | Already conditions every outcome. |
| Rocket–Redfin–Compass competition | A/B | **Already weighed.** Rocket reports integrated listings, search, mortgage, title, and servicing distribution. [Rocket Q3 2026 results](https://ir.rocketcompanies.com/news-and-events/press-releases/press-release-details/2026/Rocket-Companies-Announces-Third-Quarter-2026-Results/default.aspx) | Already reduces A/B probability and prevents treating integration as an uncontested moat. |
| Warrant, RSU, convertible, and future-funding dilution | A–F | **Already weighed.** The 10-Q lists 107.602m market RSUs, 99.587m warrants, and 159.522m convertible shares as contingent or anti-dilutive. [Q3 10-Q, lines 1,537–1,556](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) | Remains a per-share condition; constant-share policy unchanged. |
| Five-year 10% market-share aspiration | None | **Already rejected.** Management explicitly declined to make it a forecast. [Q3 call transcript, lines 278–290](https://stockanalysis.com/stocks/open/transcripts/724050-q3-2026/) | No effect. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Simply Wall St $16.57 DCF | Explicit horizon: ten years | $0.000000; already the same horizon | — |
| Simply Wall St $16.57 DCF | Share divisor: 961.776919m diluted to 930.238919m issued shares | Weighted **+$0.014750** to $0.449822; A +$0.007563, B +$0.023933, C +$0.086025, D–F $0 | — |
| Simply Wall St $16.57 DCF | Levered-FCF forecast instead of policy owner cash | — | OPEN-specific forecast cash flows are hidden. |
| Simply Wall St $16.57 DCF | Discount rate | — | OPEN-specific rate is not disclosed. |
| Simply Wall St $16.57 DCF | Terminal growth equal to a five-year average government-bond rate | — | The stock-specific observation window and value are not disclosed. |
| Simply Wall St $16.57 DCF | Terminal return on capital or moat life | — | The method discloses neither convention. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Fee Platform | 18% | $0.223066453 |
| B | Integrated Hybrid | 20% | $0.705915242 |
| C | Underwriting Scale | 10% | $2.537362915 |
| D | Marginal Survivor | 26% | $0.000000000 |
| E | Controlled Runoff | 18% | $0.000000000 |
| F | Restructuring | 8% | $0.000000000 |

Probability total: **100%**. Probability-weighted value: **$0.435071302 per share**.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| — | — | No adopted discrepancy; unchanged | No adopted discrepancy; unchanged |