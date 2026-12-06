# CDNS Compare — 15 November 2026

Legend: **[S]** sourced fact; **[D]** derived amount; **[J]** judgment. Monetary schedules are USD millions except EPS and per-share values.

## Findings

No outside disagreement supports changing the corrected model, its outcomes, or its probabilities. The probability-weighted value remains **$106.43 per share [D]** using the Refute-stage schedules, 275.909 million diluted shares, and the 9.56% equity hurdle.

1. **Consensus revenue is higher, but cannot be adopted.** QDD Research’s 13 November data-aggregator consensus gives fiscal 2027 and 2028 revenue of $7.337 billion and $8.376 billion. Rebased to the model’s November-to-November periods, that becomes $7,214.5 million and $8,237.2 million, versus $6,872.0 million and $7,444.4 million in the probability-weighted model and $6,938.0 million and $7,568.4 million in O2 [D]. Cadence has not issued 2027–28 revenue guidance or disclosed the price, seat, usage, or conversion assumptions required to choose the consensus path over the modeled mechanisms. Its $8.2 billion backlog is supportive but not a substitute for those missing drivers. [QDD Research, “Estimates and valuation,” FY2026–28 table](https://www.qddresearch.com/us/cdns/); [Cadence, Q3 2026 CFO Commentary, pp. 1 and 3](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm).

2. **Most of the Street earnings gap is an accounting-basis mismatch.** QDD’s historical fiscal 2025 EPS of $7.14 identifies its estimate series as normalized/non-GAAP, matching Cadence’s reported non-GAAP figure rather than GAAP EPS of $4.06 [S]. Cadence’s fiscal 2026 guidance is $8.40 non-GAAP versus $4.87 GAAP at the midpoints, a $3.53-per-share difference; Q4 guidance differs by $0.96 [D]. Carrying that difference forward in proportion to revenue explains an estimated $1,099.5 million of the period-1 earnings gap and $1,253.2 million in period 2. Cadence identifies SBC, acquired-intangible amortization, acquisition costs, restructuring, nonqualified deferred compensation, and tax treatment among the reconciling items. [Cadence, Q3 2026 CFO Commentary, pp. 1, 3, and 7–8](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm).

3. **Fundamentalytics’ approximately $160 DCF is methodologically different, not evidence that an input is wrong.** Its automated model starts from approximately $1.2 billion of FCFF after SBC, adds back after-tax interest, uses five explicit years, an 8.5% firm discount rate, and 2.5% terminal growth. The corrected run instead values owner cash to common after interest and net borrowing over ten periods at a 9.56% equity hurdle. Applying its conventions one at a time changes the scenario value by +$23.86 for the discount rate, −$10.32 for the shorter horizon, and −$9.61 for terminal growth [D]. These effects cannot be added into a faithful reproduction because the outside source does not publish its complete annual FCFF schedule, working-capital assumptions, debt path, share count, or terminal reinvestment. [Fundamentalytics, “Valuation,” model v1.6, valuation-model table and methodology](https://fundamentalytics.com/stocks/cdns/).

4. **The February blog DCF is not aligned with the filing basis.** It estimates $321 using 13% five-year revenue growth, operating margin rising from 35% to 40%, an 8.5% WACC, and 3% terminal growth. Cadence’s current guidance instead distinguishes 28.7% GAAP margin from 44.7% non-GAAP margin, with SBC equal to 8.9% of revenue [S]. The blog’s “35% today” therefore appears to use a custom adjusted basis that cannot be inserted into a GAAP model. It also calls System Analysis a reportable segment and claims 25% growth; Cadence reports one operating segment and discloses SD&A only as a product category representing 16% of revenue in both 2024 and 2025. [Outside memo, “§4 Valuation—Method 1”](https://storage.ghost.io/c/57/58/575863f7-cebb-46d4-8aa5-1af5f03f0764/content/files/2026/02/CDNS_memo_EN.pdf); [Cadence 2025 Form 10-K, Note 3 p. 70 and Note 21 p. 100](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm).

5. **OrCAD Xplore was missing from the earlier outside-topic table, but does not justify a new outcome.** The 9 November launch connects design, manufacturer-verified component data, supply-chain information, and DigiKey procurement. That is relevant to O1 and O2 as a possible ecosystem and workflow-expansion condition. No pricing, signed revenue, adoption, contract duration, or exclusivity was disclosed, so its economic effect is currently unquantifiable. [Cadence, “OrCAD Xplore Design Platform,” highlights and product description](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-orcad-xplore-design-platform-unifies-design-component.html).

## Corrections

There are **no valuation, outcome, or probability corrections** in this stage.

The only addition is OrCAD Xplore to the outside-topic inventory. It is not an applied finding because the primary announcement establishes product availability but not material economics.

## Method and evidence quality

The comparison used this hierarchy:

- **Primary sources:** Cadence’s 2025 Form 10-K, September 2026 Form 10-Q, filed CFO commentary, and company or competitor product announcements. These control factual disputes.
- **Sell-side research:** Detailed current reports were not openly accessible. Analyst questions were available through call transcripts, but ratings and price targets were excluded.
- **Data aggregator:** QDD Research, dated 13 November 2026, supplied the most current accessible fiscal 2026–28 revenue and normalized EPS series. Its underlying analyst-level methodology and GAAP net-income consensus are not disclosed.
- **Automated research/blogs:** Fundamentalytics publishes useful model conventions but not a full schedule. The February Ghost-hosted memo discloses several assumptions but contains a segment-classification error and an ambiguous margin basis.
- **Morningstar:** The current stock report was access-restricted, so its current detailed forecast, cash-flow schedule, and valuation method are a disclosed coverage gap. The inaccessible report was not used as evidence.

All web sources were retrieved **2026-11-15 at approximately 10:26 CST**. Calculations were performed with decimal arithmetic and are reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261115T151639Z-5851/workings/05-compare-consensus.ps1).

The inherited 9.56% rate remains 5.15% Treasury plus 4.41% implied ERP. Nothing found supports replacing the policy-defined rate. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 13 November 2026 observation](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Aswath Damodaran, monthly implied ERP data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/implpr.html).

## Consensus construction

The QDD fiscal-year inputs are:

| Fiscal year | Revenue [S] | Adjusted EPS [S] |
|---|---:|---:|
| 2026 | $6,407 | $8.42 |
| 2027 | $7,337 | $9.90 |
| 2028 | $8,376 | $11.67 |

Period 1 uses one-half of the implied Q4 2026 amount plus 86.64271208% of fiscal 2027. Period 2 uses the complementary 13.35728792% of fiscal 2027 plus 86.64271208% of fiscal 2028, matching the model’s seasonality convention [D].

The “GAAP-rebased estimate” subtracts Cadence’s guided GAAP/non-GAAP difference, carried into 2027–28 at a constant percentage of revenue. It is a diagnostic estimate, not an available GAAP consensus.

## Gap interpretation

The net-income gap is defined as outside adjusted consensus less O2 GAAP net income:

- **Basis:** estimated non-GAAP adjustments excluded from modeled GAAP earnings.
- **Scale:** consensus-minus-O2 revenue multiplied by O2’s modeled net margin.
- **Margin:** the residual required to make the components add. Because QDD does not publish a GAAP reconciliation, this residual can also contain differences in taxes, interest, acquired-intangible amortization, or other nonoperating assumptions; it is not a pure operating-margin forecast.

## Outside topics assessed

Cadence says the first Maestro models are only in select-customer early access in Q4 2026, so monetization remains prospective. [Cadence, “Maestro AI Model Portfolio,” Availability](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-introduces-maestro-a-domain-specialized-ai-model.html). Synopsys has announced its own open, interoperable AgentEngineer workflows with AMD and Microsoft, supporting O4’s competitive mechanism rather than invalidating O1 or O2. [Synopsys, “Advances Agentic AI Chip Design with AMD and Microsoft”](https://investor.synopsys.com/news/news-details/2026/Synopsys-Advances-Agentic-AI-Chip-Design-with-AMD-and-Microsoft/default.aspx).

Cadence’s NVIDIA and TSMC relationships demonstrate installed technical cooperation, including early customer deployments and certified advanced-node flows, but are not disclosed as exclusive. They remain conditions in O1 and O2. [Cadence–NVIDIA expanded partnership](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-and-nvidia-expand-partnership-to-reinvent-engineering.html); [Cadence–TSMC collaboration](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-collaborates-with-tsmc-to-accelerate-design-of-next.html).

## Required tables

### Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **Data aggregator:** QDD’s rebased revenue is $7,214.5 in P1 and $8,237.2 in P2, above both the weighted model and O2. Cadence provides no 2027–28 guide or driver detail that establishes the consensus path. Recommendation: retain as a diagnostic until guidance, contract conversion, or usage/pricing evidence appears. | Unresolved | No | Not computable: two revenue totals do not establish GAAP margins, reinvestment, financing, or terminal economics for any outcome. |
| C2 | Outside discrepancy | **Data aggregator versus primary filing:** QDD EPS is normalized/non-GAAP. Cadence’s own 2026 bridge confirms a $3.53 FY EPS basis difference at the midpoint. An estimated $1,099.5 in P1 and $1,253.2 in P2 of the outside-versus-O2 gap is basis rather than operating performance. | Partly confirmed: basis mismatch confirmed; remaining forecast difference unresolved | No | O1–O5 $0.00; weighted $0.00. This corrects the comparison, not the model. |
| C3 | Outside discrepancy | **Automated research:** Fundamentalytics’ approximately $160 DCF uses FCFF, an 8.5% firm rate, five years, and 2.5% terminal growth. Recommendation: do not replace the policy FCFE convention or rate. | Rejected as a model correction | No | Wholesale effect not computable because its complete FCFF schedule, debt path, working capital and share count are unpublished. Independent weighted diagnostics: rate +$23.86; horizon −$10.32; terminal growth −$9.61. |
| C4 | Outside discrepancy | **Blog:** the $321 DCF uses 13% growth, 35%–40% operating margin, 8.5% WACC and 3% terminal growth. Primary evidence shows an ambiguous adjusted-margin basis and no five-year target. | Rejected | No | Wholesale effect not computable because GAAP margin, reinvestment, debt and share-count schedules are missing. Independent weighted diagnostics: rate +$23.86; horizon −$10.32; terminal growth −$6.36. |
| C5 | Outside discrepancy | **Blog factual discrepancy:** it describes System Analysis as a segment growing 25%; the 10-K reports one operating segment and only a 16% SD&A revenue-category share in both 2024 and 2025. The existing model already uses filing categories. | Rejected | No | O1–O5 $0.00; weighted $0.00. |
| C6 | Outside discrepancy | **Company announcement:** OrCAD Xplore was absent from the prior outside-topic table. The launch is confirmed, but pricing, customer commitments, exclusivity and material revenue are undisclosed. Add it as a condition in O1/O2, not a new outcome. | Partly confirmed | No | Not computable until adoption and contract economics are disclosed. |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending 2027-11-15 | Outside consensus, adjusted [D] | $7,214.5 | $2,675.7 | $9.70 |
| P1, ending 2027-11-15 | Outside consensus, GAAP-rebased estimate [D/J] | $7,214.5 | $1,576.1 | $5.71 |
| P1, ending 2027-11-15 | Probability-weighted model, GAAP [D] | $6,872.0 | $1,361.0 | $4.93 |
| P1, ending 2027-11-15 | O2 Renewal engine, GAAP [D] | $6,938.0 | $1,405.7 | $5.09 |
| P2, ending 2028-11-15 | Outside consensus, adjusted [D] | $8,237.2 | $3,154.6 | $11.43 |
| P2, ending 2028-11-15 | Outside consensus, GAAP-rebased estimate [D/J] | $8,237.2 | $1,901.5 | $6.89 |
| P2, ending 2028-11-15 | Probability-weighted model, GAAP [D] | $7,444.4 | $1,483.5 | $5.38 |
| P2, ending 2028-11-15 | O2 Renewal engine, GAAP [D] | $7,568.4 | $1,559.9 | $5.65 |

### Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1, ending 2027-11-15 | $1,270.0 | $1,099.5 estimate | $56.0 derived | $114.4 residual estimate |
| P2, ending 2028-11-15 | $1,594.7 | $1,253.2 estimate | $137.8 derived | $203.7 residual estimate |

Each row adds exactly to the stated gap. After removing basis, the GAAP-rebased gaps versus O2 are $170.4 million and $341.6 million [D].

### Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Maestro and AI Super Agent monetization | Drives O1; conditions O2 and O4 | Already weighed. First Maestro models remain select-customer early access; pricing and recurring production revenue absent. | Higher paid usage and expansion of underlying tool consumption would move paths toward O1; displacement or weak conversion would favor O2/O4. |
| Backlog, bookings and recurring growth | O1, O2, O3 | Already weighed. $8.2 billion backlog, recurring revenue growth of 18%, and about 64% of 2026 revenue from beginning backlog; no 2027 guide. | Sustained conversion plus new bookings supports O1/O2; acquisition-assisted backlog or slower conversion supports O3. |
| Hardware backlog and inventory | Conditions all outcomes | Already weighed. Management attributes inventory to orders and says hardware remains supply constrained; long-run delivery cadence is undisclosed. | Sustained shipments lift early revenue; normalization reduces early growth without necessarily changing the long-run mechanism. |
| Synopsys open AgentEngineer strategy | Drives O4; conditions O1/O2 | Already weighed and reinforced by Synopsys’s AMD/Microsoft announcement. | Demonstrated multivendor displacement of Cadence flows would increase O4; coexistence leaves O1/O2 intact. |
| Hexagon D&E integration | Drives O3; conditions O1 | Already weighed. Acquired capabilities and personnel are installed; standalone organic growth, retention and returns remain undisclosed. | High cross-selling and retained talent support O1; continued acquisition cash needs or weak returns support O3. |
| China export controls | Drives O5 | Already weighed. Current revenue access exists, but filings warn that EDA restrictions may return. | Durable severe restrictions with ex-China business intact resolve to O5; broader competitive loss resolves to O4. |
| NVIDIA and TSMC partnerships | Conditions O1/O2 | Already weighed. Technical deployments, certifications and named users are primary evidence; exclusivity is absent. | Paid adoption strengthens O1/O2 economics; rival access prevents treating the partnerships themselves as a moat. |
| OrCAD Xplore component-to-procurement workflow | Conditions O1/O2 | **Missing from prior table.** Product launch and partners confirmed; pricing, adoption and contracts absent. | Material paid adoption or preferential channel economics would strengthen O1/O2; current evidence does not change probability. |
| Medium-term financial targets | All | Absent. Cadence has not published a 2027–30 revenue, GAAP margin or owner-cash target. | A target with driver detail would help distinguish O1 from O2/O3; none can presently be adopted. |

### Bridge

Each effect changes only the named convention from the corrected $106.43 probability-weighted value; effects are not additive and are not applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Fundamentalytics approximately $160 FCFF DCF | Discount rate: 9.56% equity rate → 8.5% firm rate, applied arithmetically to modeled owner cash | +$23.86 | Basis mismatch: WACC should not ordinarily discount FCFE. |
| Fundamentalytics | Explicit horizon: 10 years → 5 years; P5 operating ratios become terminal while model g and RONIC remain | −$10.32 | — |
| Fundamentalytics | Terminal growth: 3.8% → 2.5%; model RONIC and ten-year path retained | −$9.61 | — |
| Fundamentalytics | FCFE → published FCFF basis and outside growth schedule | — | Full annual FCFF, working capital, capex, debt, cash and share-count schedules are not published. |
| February outside memo, $321 DCF | Discount rate: 9.56% → 8.5% | +$23.86 | WACC/FCFE mismatch remains. |
| February outside memo | Explicit horizon: 10 years → 5 years | −$10.32 | — |
| February outside memo | Terminal growth: 3.8% → 3.0% | −$6.36 | — |
| February outside memo | Five-year revenue CAGR 13% and margin rising to 40% | — | Segment drivers, GAAP/adjusted margin basis, reinvestment, debt and share count are missing. |
| Morningstar current report | Current detailed method | — | Access-restricted; forecast schedule and current discount, moat-life and share-count conventions unavailable. |

### Change log

No discrepancy was adopted.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None | — | Unchanged | Unchanged |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic platform | 24% | $166.84 |
| O2 | Renewal engine | 43% | $109.35 |
| O3 | Acquisition treadmill | 15% | $66.67 |
| O4 | Open workflow shift | 10% | $39.68 |
| O5 | China decoupling | 8% | $67.46 |
| **Probability-weighted** | **Scenario value** | **100%** | **$106.43** |