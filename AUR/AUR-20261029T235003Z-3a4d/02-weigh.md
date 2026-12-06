# AUR outcome weights

**Valuation date:** October 29, 2026. Forecast periods are twelve-month periods from this date, not fiscal years.  
**Security:** Aurora Innovation, Inc. Class A common stock, Nasdaq, ticker AUR.  
**Stage boundary:** This report defines complete business outcomes and unconditional probabilities. It does not build DCF schedules, use the market quote, assign fair values, use consensus estimates, or run a reverse DCF.

All dollar figures are $ millions unless stated otherwise. “Fact” means directly sourced; “derived” means reproduced from sourced inputs; “judgment” means an explicit analytical choice. Outside commentary supplied questions only. Outcomes, economics, and probabilities use primary evidence.

## Baseline carried forward

The research-stage baseline is TTM revenue $7, net loss $933, D&A $31, capex $100, working-capital release $18, and mechanical owner cash of negative $984 under the required bridge. Unrestricted cash and marketable investments were $1,034; the research-stage minimum operating balance was a $500 judgment, leaving $534 of excess assets. The conservative diluted planning count was 2,211.447857 million shares and the common-equity hurdle was 9.18%. [W1, W2] **Sourced inputs and derived amounts.**

Current owner-cash margin is negative 14,057.1%, derived as `-984 / 7`. It is economically unstable because commercial revenue is de minimis, but every continuing operating outcome needs both rapid revenue growth and material fixed-cost absorption. SBC remains an expense inside net income and is not added back.

## Candidate outcomes investigated

| Candidate mechanism | Evidence for | Evidence against | Decision |
|---|---|---|---|
| Partner-owned, factory-integrated DaaS platform | Driverless freight is operating; Volvo has begun commercial freight with an Aurora-integrated VNL; AUMOVIO has a current industrialization program; PACCAR integration is underway; Aurora has 10 customers and two DaaS MOUs covering 1,000 trucks. [W3–W8] | The MOUs are non-binding, Volvo’s autonomous ecosystem also names Waabi, PACCAR’s production timing is not committed, AUMOVIO series production remains prospective, and the 2026 production/revenue plan slipped only five weeks after Investor Day. [W4–W8] | **Retained as O1 OEM Platform.** It is the intended causal mechanism and can produce asset-light economics, but the probability absorbs conversion, safety, production, route, and competition uncertainty. |
| Aurora-owned/upfitted TaaS remains the commercial engine | Aurora already operates TaaS, says its first 200 trucks are contracted, and the Roush/International upfit path can operate without waiting for full OEM series production. [W3, W4, W14] | Management intends to cap TaaS near 500 trucks and says its competence is the Driver, not becoming a carrier. At 500 trucks, stated TaaS economics imply only about $200 revenue, far below the present fixed-cost base. [W3, W14] | **Retained as O2 Corridor Hybrid.** The technology works, but OEM/DaaS industrialization does not become dominant. It includes limited DaaS alongside an economically dominant Aurora-controlled fleet. |
| Solvent technical or commercial retreat | Aurora has no structural moat, partners can multi-source, route/site and unit-cost evidence remains incomplete, customer commitments are not backlog, and present liquidity permits management to cut spending before insolvency. [W1, W2, W5–W10] | Commercial driverless service, customer use, and partner investment make immediate abandonment inconsistent with present evidence. [W3–W8] | **Retained as O3 Solvent Retreat.** It covers technical displacement, safety rejection, partner/customer rejection, or regulation that causes a controlled wind-down, license, or asset sale while obligations can still be paid. |
| Default, restructuring, or insolvent liquidation | TTM owner cash is negative $984, Q4 cash use is guided near $250, 2027 capex was targeted near $185, and the 10-Q says additional capital will be required. [W1, W3, W4] | Aurora had $1,034 of unrestricted liquidity, no funded debt, an active ATM, and recent access to public equity; management can also cut investment or retreat. [W1] | **Retained as O4 Funding Failure.** A formal distress path is separate from operating impairment. |
| Strategic acquisition | OEMs, Tier-1 suppliers, and technology companies could value Aurora’s IP, personnel, or deployed system. | No current filing announces a sale process, pending acquisition, or binding change of control. [W1, W18] | **Not separate.** A solvent buyer is classified by the business mechanism it continues: DaaS to O1, Aurora-controlled operations to O2, or IP sale/shutdown to O3. |
| Safety accident, cyber event, recession, or regulatory reversal | Each could delay deployment, increase insurance cost, or close capital markets. [W1, W2, W11–W13] | These shocks can affect more than one operating mechanism and are not complete businesses. | **Cross-cutting conditions.** The partition assigns each by consequence: recovery to O1/O2, controlled exit to O3, or formal distress to O4. |
| International, robotaxi, mining, or adjacent markets | Management discussed these as possible later applications of a common physical-AI capability. [W15] | Assessment was described as lightweight, robotaxi as harder and more capital-intensive, and no current product, contract, or launch plan was presented. [W15] | **Rejected as a separate outcome.** Optional upside only inside O1 after the U.S. trucking mechanism is established. |
| Stated 30,000-truck 2030 plan | It provides management’s integrated supply, demand, and economics claim. [W3] | It is a bundle of volume, pricing, and margin variables rather than a causal mechanism; the near-term plan was revised shortly after issuance. [W3, W4] | **Condition inside O1, not an outcome.** Achievement or failure sizes O1 but does not define the partition. |

## Findings determining the branches

### DaaS industrialization

Aurora’s September Investor Day defined TaaS as proof of concept and DaaS as the intended growth engine. Stated operating assumptions were approximately 200,000 miles and $2/mile for Aurora-owned TaaS versus approximately 250,000 miles and at least $0.85/mile for customer-owned DaaS. TaaS was capped near 500 trucks, while DaaS was intended to reach tens of thousands. [W3] **Management forward statements.**

PowerShell decimal calculations reproduced:

```text
TaaS annual revenue/truck = 200,000 × $2.00 = $400,000
TaaS revenue at 500       = 500 × $400,000 = $200.0m
DaaS annual revenue/truck = 250,000 × $0.85 = $212,500
DaaS revenue at 1,000     = 1,000 × $212,500 = $212.5m
DaaS revenue at 30,000    = 30,000 × $212,500 = $6.375bn
$5bn / 30,000 / 250,000   = $0.6667 implied revenue/mile
```

All are **derived**. The last two calculations show that $5 billion revenue, 30,000 trucks, 250,000 miles, and $0.85/mile cannot all be simultaneous full-year averages. Partial-year additions, mix, or lower utilization/pricing must bridge the difference. The model stage must not multiply all headline targets together.

The evidence is more than a concept: Aurora has commercial driverless miles and customer operations, Volvo has operated commercial freight using the integrated VNL, and AUMOVIO continues to identify Aurora industrialization as active. [W4, W7, W8] But the scale evidence is not binding backlog. Charger’s and Hirschbach’s respective 500-truck plans remain non-binding MOUs, and Aurora declined to quantify backlog in the Q3 Q&A. [W4, W5, W14] O1 therefore does not assume the MOUs convert.

### Production

The September 23 presentation targeted 200 trucks and $14–$16 revenue for 2026. On October 28, Aurora reduced revenue guidance to about $9 and moved the 200-truck milestone to the end of February 2027 because the Roush ramp was approximately six weeks late. Management identified material availability, component-quality, and end-of-line integration problems. [W3, W4, W14] **Sourced facts and management statements.**

Contrary evidence is that the facility was staffed and tooling validated, Aurora reported progress after supplier changes, and Aurora Driver kits were pacing ahead of completed truck builds. [W4, W14] This supports delay rather than certain failure. The miss reduces O1 and raises O2/O3; it does not establish a broken technology.

### OEM access and competition

Volvo confirms a VNL Autonomous/Aurora Driver commercial freight operation with DSV. It also describes Volvo’s Autona/freight system as using technology from both Aurora and Waabi. [W7] Daimler has a production-intent redundant Freightliner chassis, plans Torc commercial entry in 2027, and has described the chassis as able to accept third-party autonomous software. [W10] Kodiak reported 35 customer-owned driverless trucks in industrial service, 40,000 paid driverless hours, and a public-highway launch plan. [W9] **Competitor/company facts, not market-share forecasts.**

Competition validates customer demand while weakening any claim that an OEM partnership guarantees captive volume. O1 requires Aurora to retain at least one series OEM channel and enough customer preference; O2 becomes more likely if OEMs multi-source but Aurora’s upfit system remains useful; broad displacement causes O3.

### Route generalization and customer integration

Aurora’s Investor Day claimed route validation had fallen from years to six weeks and could move toward six days; the Q3 call discussed autonomous weigh-station navigation, fueling, and customer-site operation. [W3, W14] These are forward statements rather than demonstrated nationwide capability.

California’s rules open heavy-duty testing and deployment but require staged permits and 500,000 miles at each heavy-duty phase. As of October 21, Aurora appeared only on the testing-with-driver list, not the driverless or deployment lists. [W12]

O1 requires repeatable, economical ODD expansion across customer-origin and destination networks. O2 permits a narrower corridor set. If safety cases, permitting, or endpoint integration prevent paid service beyond pilots, the path is O3 unless financial distress has already made it O4.

### Insurance and liability

Aurora presented Apollo ibott as a current insurance partner. In the Investor Day discussion, Apollo’s underwriter said autonomous-truck insurance was presently slightly more expensive than comparable human-driver coverage because claim severity and courtroom treatment were not developed, while expecting pricing to fall with experience. [W3, W15]

The evidence establishes insurance availability, not favorable mature pricing. A severe safety event, cyber compromise, or adverse product-liability precedent is classified by consequence: a cured temporary pause remains O1/O2; loss of customer/OEM acceptance with an orderly exit is O3; inability to finance liabilities is O4.

### Regulation

FMCSA’s five-year warning-beacon exemption runs from October 7, 2026 through October 7, 2031 and is available to other qualifying Level 4 carriers after notice. [W11] NHTSA is streamlining AV exemptions while developing performance standards, and California has opened a regulated heavy-duty path. [W12, W13]

These facts make a blanket near-term U.S. prohibition less supported than continued federal and state conditions, but confer no exclusive Aurora advantage. The proposed federal framework raised in Q3 Q&A is not treated as enacted law.

### Funding

At September 30, Aurora had $1,034 of unrestricted liquid assets, no funded debt, and an ATM, but TTM mechanical owner cash was negative $984 and the 10-Q states that more capital is required. [W1] The Investor Day plan included approximately $185 of 2027 capex and a positive free-cash-flow run rate only on exit from 2028, contingent on roughly 7,500 operating trucks. [W3, W15]

O1 and O2 both include external financing and dilution; dilution is not failure. O4 occurs only when financing failure causes formal common-equity impairment. Liquidity and demonstrated equity access keep O4 below O3 because Aurora could attempt an orderly retreat before insolvency.

### Leadership and transactions

The only material leadership filing found in the last twelve months was a board resignation and appointment of former Meta CFO David Wehner, expressly not caused by disagreement. The CEO, president, and CFO remained in place, and no pending acquisition or sale process was disclosed. [W1, W18] This is a governance condition rather than a separate outcome.

## Outcome economics

### O1 — OEM Platform

**Mechanism:** AUMOVIO or an equivalent automotive-grade supplier reaches series production; at least one OEM performs factory installation; binding DaaS contracts replace non-binding MOUs; customer/OEM-owned trucks produce most paid Aurora Driver miles.

**Operating path:** P1–P2 remain capital-consuming and depend on Roush, Volvo, and AUMOVIO milestones. P3–P5 shift the active fleet toward DaaS and expand routes and customer sites. Management’s 30,000-truck/$5 billion 2030 vision is an upper operating reference, not the definition of O1; a smaller but genuinely series-produced DaaS platform remains O1. [W3, W4]

**Owner cash:** Management’s 2030 targets imply 60% gross margin, R&D equal to approximately one-seventh of revenue, and SG&A near 7% of revenue. The derived margin before taxes, depreciation, and other items is:

```text
60% - 14.2857% - 7% = 38.7143%
```

Allowing for partner pricing, taxes, working capital, continued R&D, support obligations, and the absence of a structural moat, the P10 owner-cash-margin boundary is **18%–28%** under `net income + D&A - capex - WC investment - other reinvestment`, with SBC left in net income. **Judgment from W3 and the research-stage moat findings.** Excess returns fade after P10 rather than persist in terminal value.

### O2 — Corridor Hybrid

**Mechanism:** Aurora Driver remains technically usable and earns paid freight revenue, but factory DaaS conversion is late, fragmented, or uneconomic. Aurora-controlled/upfitted TaaS trucks and narrow corridors remain the economic center, with limited partner-owned deployment or licensing.

**Operating path:** Roush/International and selected Volvo/PACCAR programs continue, but the fleet does not satisfy O1’s sustained customer-owned majority and series-production test. The path may include financing, a strategic owner, or selective licensing, but not shutdown.

**Owner cash:** At the stated TaaS cap:

```text
500 trucks × 200,000 miles × $2 = $200m revenue
TTM R&D + SG&A = $985m
$985m / $200m = 492.5% of revenue
1 - ($200m / $985m) = 79.7% minimum fixed-cost reduction
```

Those costs would have to decline at least 79.7% merely to fit within revenue before direct freight cost. **Derived from W1 and W3.** Owner-cash margin is expected to remain **negative 50% to 0% in P3–P5** and, only with major cost reductions and selective licensing, **negative 15% to positive 5% in P10**. **Judgment.** There is no structural-moat basis for terminal growth above the hurdle.

### O3 — Solvent Retreat

**Mechanism:** Safety or ODD scaling fails, binding customer demand does not develop, OEM/Tier-1 partners choose alternatives, or regulation makes deployment uneconomic. Management cuts the core program while it can still satisfy obligations and then licenses or sells IP and equipment, or liquidates solvently.

**Operating path:** Paid operations shrink or never progress beyond pilots; R&D and capex stop; remaining cash, investments, and realizable assets fund severance, leases, claims, and wind-down. A buyer that acquires IP without preserving material Aurora per-mile economics is included here.

**Owner cash:** Revenue is too small for a meaningful margin. The margin is **N/M and deeply negative until the cut**, followed by asset-recovery cash flows rather than operating owner cash. The model must use an explicit runoff/recovery path, not a going-concern terminal value.

### O4 — Funding Failure

**Mechanism:** Aurora cannot or will not raise sufficient capital before reaching self-funding or completing an orderly retreat, producing bankruptcy, receivership, an out-of-court restructuring that impairs common equity, or insolvent liquidation.

**Operating path:** Development and fleet commitments consume liquidity, financing closes or becomes conditional on common impairment, and creditor or contract claims control recovery.

**Owner cash:** Margin is **N/M and negative until the formal event**. The model values common recovery after liabilities, priority claims, and process costs separately from O3’s solvent recovery; no operating terminal value is used.

## Probability judgments

The probabilities are unconditional subjective judgments, not empirical frequencies. Only primary evidence determined them. Analyst ratings, price targets, consensus estimates, and the market quote were excluded.

- **O1 OEM Platform — 44%.** Commercial driverless operation, multiple customers, current Volvo freight, installed Roush capacity, AUMOVIO’s program, lineside Volvo integration, and PACCAR work support it. Contrary evidence includes the very small revenue base, non-binding DaaS commitments, a fresh six-week production miss, partner multi-sourcing, prospective 2027–28 industrialization dates, and no structural moat. Binding DaaS contracts plus Tier-1/OEM series production place the path here even if 30,000 trucks is missed.

- **O2 Corridor Hybrid — 23%.** Existing TaaS and customer activity show the software could remain useful on a limited network even if factory DaaS disappoints. The explicit 500-truck TaaS cap and untenable fixed-cost absorption keep it below O1; prolonged negative cash also tends eventually to resolve into O3 or O4.

- **O3 Solvent Retreat — 23%.** Non-binding demand, route and safety uncertainty, OEM alternatives, competition, and lack of a structural moat support this branch. Real operations and partner investment argue against making it the largest outcome. Liquidity and no funded debt make a controlled exit at least as plausible as formal default if commercialization fails.

- **O4 Funding Failure — 10%.** Negative $984 TTM mechanical owner cash and the stated need for more capital keep formal distress material. More than $1 billion of liquidity, an ATM, no funded debt, and the option to cut spending reduce it relative to O3. A capital-market shock enters O4 only if it causes formal impairment.

PowerShell decimal verification:

```text
0.44 + 0.23 + 0.23 + 0.10 = 1.00
Difference from 1.00       = 0.00
```

The total is within 1e-9. No rescaling was used.

## Pairwise overlap and completeness audit

| Pair | Why the outcomes cannot overlap |
|---|---|
| O1 / O2 | O1 requires a sustained majority of paid miles from customer/OEM-owned DaaS plus series Tier-1 hardware and OEM installation. O2 is the continuing-operation residual where that test is not met. |
| O1 / O3 | Durable cessation, a non-economic IP sale, or absence of material paid service at P10 is tested as O3 before O1. A temporary pause that is cured does not satisfy O3. |
| O1 / O4 | Formal distress/common impairment is tested first and overrides operating progress. Ordinary equity issuance or dilution does not. |
| O2 / O3 | O2 requires continuing material paid driverless freight at P10; O3 requires durable exit or its absence. |
| O2 / O4 | Formal distress is tested first; a financed but loss-making carrier remains O2. |
| O3 / O4 | Insolvency or formal impairment is O4; a controlled wind-down able to meet obligations is O3. |

Together, the formal-distress test, durable-retreat test, DaaS-mechanism test, and continuing-operation residual assign every future. Acquisitions, regulation, safety, cyber, competition, and macro shocks are assigned by their resulting mechanism, so none creates an unassigned fifth state.

## Source register

All internet sources were retrieved October 29, 2026, **18:54–19:21 CDT**.

- **[W1] SEC, Aurora Innovation, Inc., Form 10-Q for the quarter ended September 30, 2026, filed October 28, 2026**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). Locators: cover p. 1; statements pp. 4–9; Notes 2, 6, 7, and 9 pp. 11–17; MD&A pp. 18–24. **Primary.** Retrieved 18:54 CDT.
- **[W2] SEC, Aurora Innovation, Inc., Form 10-K for the year ended December 31, 2025**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). Locators: Business pp. 1–12; Risk Factors pp. 15–47; MD&A pp. 48–55; statements and notes pp. 59–98. **Primary.** Retrieved 18:51 CDT.
- **[W3] SEC, Aurora Innovation, Inc., September 23, 2026 Form 8-K, Exhibit 99.2, “2026 Analyst & Investor Day,”** [exhibit](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm). Locators: slides 16–18, 22–24, and 28–45, particularly TaaS/DaaS, production, fleet, and financial targets. **Primary company filing; forecasts are management claims.** Retrieved 19:04 CDT.
- **[W4] Aurora Innovation, “Third Quarter 2026 Shareholder Letter,” furnished with October 28, 2026 Form 8-K**, [PDF](https://ir.aurora.tech/_assets/_fa2a8c5b630769cd57096fbc762abf9c/aurora/db/956/10062/shareholder_letter/26Q3_Shareholder_Letter.pdf). Locators: commercial/production pp. 4–9; financial outlook pp. 10–13; cautionary statement pp. 13–16. **Primary company filing.** Retrieved 18:54 CDT.
- **[W5] Aurora Innovation and Charger Logistics, “Charger Logistics and Aurora to Begin Scaling Autonomous Fleet to 500 Trucks,” October 26, 2026**, [release](https://ir.aurora.tech/news-events/press-releases/detail/154/charger-logistics-and-aurora-to-begin-scaling-autonomous-fleet-to-500-trucks). Locators: “Path to Owning 500 Driverless Trucks” and cautionary statement identifying the MOU as non-binding. **Primary company/customer announcement.** Retrieved 19:18 CDT.
- **[W6] Aurora Innovation, current customer and production announcements**, [Q3 results](https://ir.aurora.tech/news-events/press-releases/detail/155/aurora-announces-third-quarter-2026-results), [McLane agreement](https://ir.aurora.tech/news-events/press-releases/detail/138/aurora-and-mclane-company-partner-to-bring-autonomous-trucks-to-u-s-restaurant-supply-chain), and [Hirschbach MOU](https://ir.aurora.tech/news-events/press-releases/detail/136/leading-carrier-selects-aurora-to-scale-autonomous-fleet-to-500-trucks). Locators: Business Highlights, agreement descriptions, and each cautionary statement. **Primary announcements.** Retrieved 18:55–19:18 CDT.
- **[W7] Volvo Group, “Volvo Autonomous Solutions and DSV announce autonomous freight operations in Texas, USA,” May 13, 2026**, [release](https://www.volvogroup.com/en/news-and-media/news/2026/may/volvo-autonomous-solutions-and-dsv-announce-autonomous-freight-operations.html). Locators: initial safety-driver operation and “Autona/freight” section naming Aurora and Waabi. **Primary partner evidence.** Retrieved 19:08 CDT.
- **[W8] Continental/AUMOVIO, “Continental and Aurora Finalize Design of World’s First Scalable Autonomous Trucking System,” January 5, 2024**, [release](https://www.continental.com/en/press/press-releases/20240105-aurora-milestone/), and AUMOVIO, [H1 2026 results](https://www.aumovio.com/en/company/press/press-releases/20260806-h1.html). Locators: “Path to the Start of Production in 2027” and H1 CEO statement that the Aurora program remains active. **Primary partner evidence.** Retrieved 19:08 CDT.
- **[W9] Kodiak AI, “Second Quarter 2026 Results and Advances Toward Long-Haul Driverless Launch,” August 6, 2026**, [release](https://investors.kodiak.ai/news-releases/news-release-details/kodiak-ai-reports-second-quarter-2026-results-and-advances), and [Atlas expansion](https://kodiak.ai/news/atlas-driverless-permian-expansion). Locators: operating-metric bullets, Atlas delivery timetable, and fleet data. **Primary competitor/customer evidence.** Retrieved 19:09 CDT.
- **[W10] Daimler Truck North America, “Autonomous Driving: Daimler Truck delivers latest iteration of autonomous-ready truck platform to Torc,”** [release](https://northamerica.daimlertruck.com/news-stories/2025/autonomous-driving-daimler-truck-delivers-latest-iteration-of-autonomous-ready-truck-platform-to-torc), and Daimler Truck, [redundant scalable platform release](https://www.daimlertruck.com/en/newsroom/pressrelease/daimler-truck-sets-industry-benchmark-with-redundant-scalable-truck-platform-for-autonomous-driving-51847705). Locators: market entry planned for 2027; “Scalable solution” and third-party software. **Primary competitor/OEM evidence.** Retrieved 19:10 CDT.
- **[W11] FMCSA, “Grant of Application for Exemption From Aurora Operations, Inc.,” October 9, 2026**, [record](https://www.fmcsa.dot.gov/safety/carrier-safety/grant-application-exemption-aurora-operations-inc). Locators: summary, eligible carriers, effective/expiry dates, and equivalent-safety finding. **Primary regulator evidence.** Retrieved 19:12 CDT.
- **[W12] California DMV, “New Autonomous Vehicle Regulations Strengthen Oversight and Enforcement, Authorize Trucks and Transit,” April 28, 2026**, [release](https://www.dmv.ca.gov/portal/news-and-media/new-autonomous-vehicle-regulations-strengthen-oversight-and-enforcement-authorize-trucks-and-transit/), and [permit-holder lists](https://www.dmv.ca.gov/portal/vehicle-industry-services/autonomous-vehicles/autonomous-vehicle-testing-permit-holders/). Locators: permitting criteria, heavy-duty section, and October 21–22 testing, driverless, and deployment lists. **Primary regulator evidence.** Retrieved 19:12 CDT.
- **[W13] NHTSA, “Automated Vehicle Safety” and July 30, 2026 AV framework update**, [overview](https://www.nhtsa.gov/vehicle-safety/automated-vehicle-safety) and [framework action](https://www.nhtsa.gov/press-releases/cutting-red-tape-safely-fast-track-automated-vehicle). Locators: 2025–26 framework; exemptions, crash reporting, and performance-standard actions. **Primary regulator evidence.** Retrieved 19:12 CDT.
- **[W14] StockAnalysis/Quartr, “Aurora Innovation Q3 2026 Earnings Call Transcript,” October 28, 2026**, [transcript](https://stockanalysis.com/stocks/aur/transcripts/718730-q3-2026/). Locators: Q&A by Gianarikas on production/Daimler, Morgan Stanley on cash burn/capacity, Rusch on MOU/policy, Goldman Sachs on parts/margins, and Wolfe Research on backlog/endpoints. **Outside transcript used to identify topics and management answers; not used as independent factual evidence.** Retrieved 19:05 CDT.
- **[W15] StockAnalysis/Quartr, “Aurora Analyst & Investor Day 2026 Transcript,” September 23, 2026**, [transcript](https://stockanalysis.com/stocks/aur/transcripts/744454-investor-day-2026/). Locators: insurance fireside chat; financial outlook; Q&A on 30,000 trucks, margins, capex, lanes, adjacent markets, and Uber. **Outside transcript/topic source; filed presentation W3 controls.** Retrieved 19:04–19:16 CDT.
- **[W16] FreightWaves**, “Daimler Is Building Autonomy Into the Truck at the Factory, and Leaving the Software Choice Open,” October 20, 2026, [article](https://www.freightwaves.com/news/daimler-is-building-autonomy-into-the-truck-at-the-factory-and-leaving-the-software-choice-open), and “Autonomous truck beacon waiver…,” [article](https://www.freightwaves.com/news/fmcsa-aurora-beacon-waiver-reissue-challenge). Locators: open-software discussion, waiver/legal challenge, and crash-report discussion. **Trade-press leads; dispositions rely on W10–W13.** Retrieved 19:10–19:14 CDT.
- **[W17] Reddit, r/AURstock investor-day and October discussion threads**, [Investor Day summary](https://www.reddit.com/r/AURstock/comments/1wqfvkk/investor_day_presentation_summary/) and [October 27 discussion](https://www.reddit.com/r/AURstock/comments/1xgikz9/october_27_2026_daily_discussion_thread/). Locators: pricing/dilution questions and disputed crash discussion. **Community leads only; disputed claims were not used.** Retrieved 19:04–19:14 CDT.
- **[W18] SEC, Aurora Innovation, Inc., Form 8-K dated February 26, 2026**, [filing](https://www.sec.gov/Archives/edgar/data/1828108/000162828026012827/aur-20260226.htm). Locator: Item 5.02, board resignation and appointment. **Primary.** Retrieved 19:17 CDT.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Initial outcome set established after candidate investigation; no prior outcome probabilities or values existed | O1 | N/A → 44% | N/A → not set in Weigh |
| Initial outcome set established after candidate investigation; no prior outcome probabilities or values existed | O2 | N/A → 23% | N/A → not set in Weigh |
| Initial outcome set established after candidate investigation; no prior outcome probabilities or values existed | O3 | N/A → 23% | N/A → not set in Weigh |
| Initial outcome set established after candidate investigation; no prior outcome probabilities or values existed | O4 | N/A → 10% | N/A → not set in Weigh |

## Partition rule

| Period | End date | Evidence tested at that date |
|---|---|---|
| P1 | October 29, 2027 | Binding DaaS conversion; Roush/Volvo truck delivery; AUMOVIO validation/start of production; route/customer-site expansion; financing and formal distress. |
| P2 | October 29, 2028 | Tier-1 series hardware; factory OEM installation; DaaS ownership mix; gross-profit evidence; safety/regulatory status; financing. |
| P3 | October 29, 2029 | Sustained paid DaaS miles, customer retention, route breadth, owner-cash trajectory, and retreat/distress. |
| P4 | October 29, 2030 | Actual results against—not automatic acceptance of—the 30,000-truck/$5 billion plan; ownership mix and unit economics. |
| P5 | October 29, 2031 | Primary mechanism test: sustained DaaS series platform, continuing Aurora-controlled corridor business, or durable exit. |
| P6 | October 29, 2032 | Re-test formal distress, durable exit, ownership mix, OEM/Tier-1 continuity, and paid operations. |
| P7 | October 29, 2033 | Same ordered tests; shocks are classified by consequence. |
| P8 | October 29, 2034 | Same ordered tests; verify whether any earlier DaaS qualification remains economically active. |
| P9 | October 29, 2035 | Same ordered tests; identify any late retreat, restructuring, or mechanism change. |
| P10 | October 29, 2036 | Final residual test and outcome assignment; no future remains unclassified. |

At every period end, and finally at P10, apply these tests in order:

1. **O4 Funding Failure first.** Assign O4 if Aurora has entered bankruptcy, receivership, insolvent liquidation, or an out-of-court restructuring that impairs common equity at any time through that date. Ordinary ATM or other equity issuance, even highly dilutive issuance, is financing and is not O4.

2. **O3 Solvent Retreat second.** If O4 has not occurred, assign O3 if the board or a buyer has durably ended broad Aurora Driver commercialization, disposed of the core IP without retaining material per-mile economics, terminated the essential OEM/Tier-1 commercialization path, or if at P10 there is no repeated paid driverless freight service for unaffiliated customers beyond pilots. “Durably” means not reversed by the next period end. A safety, cyber, or regulatory pause that is cured proceeds to later tests.

3. **O1 OEM Platform third.** If neither prior test applies, assign O1 when, by P5, customer/OEM-owned DaaS vehicles generate more than 50% of paid Aurora Driver freight miles, automotive-grade Tier-1 hardware is in series production, and at least one OEM performs factory installation; the condition must remain true at P6. A late platform also qualifies if all three conditions hold at P9 and P10. If paid-mile ownership is undisclosed, use active revenue-producing truck count; if that is also unavailable, use disclosed DaaS versus TaaS revenue. A solvent acquisition that continues this mechanism is O1.

4. **O2 Corridor Hybrid is the continuing-operation residual.** If O1, O3, and O4 do not apply and Aurora Driver still performs repeated paid driverless freight at P10, assign O2. This captures TaaS-dominant, upfit-dominant, and mixed operations that never meet O1’s sustained DaaS/OEM series test.

Cross-cutting macro, regulatory, safety, cyber, litigation, and competitor shocks are never separate outcomes: formal impairment goes to O4; controlled exit goes to O3; recovery followed by qualifying DaaS goes to O1; all other continuing paid operations go to O2. A solvent acquisition is classified by the mechanism continued, while an acquisition that only harvests IP and ends per-mile operations is O3. These ordered tests are mutually exclusive and the final residual is exhaustive.

### Outcomes

| ID | Name | Operating path | Probability | Rationale |
|---|---|---|---:|---|
| O1 | OEM Platform | Tier-1 hardware and at least one OEM reach series production; binding customer-owned DaaS becomes the majority of paid miles; owner-cash margin reaches 18%–28% by P10, but excess returns fade after P10 because no structural moat is evidenced. | **44%** | Real driverless service, Volvo/PACCAR/AUMOVIO work, and customer interest support it. Non-binding commitments, a recent production miss, partner multi-sourcing, competition, and prospective industrialization dates keep it below 50%. |
| O2 | Corridor Hybrid | Aurora Driver remains in paid service, but Aurora-controlled/upfitted TaaS or a mixed narrow-corridor model remains dominant; P10 owner-cash margin is negative 15% to positive 5% after major cost reductions. | **23%** | Existing operations can survive an OEM/DaaS delay, but management caps TaaS near 500 trucks and current fixed costs cannot be absorbed by that fleet. |
| O3 | Solvent Retreat | Technical, safety, commercial, partner, or regulatory rejection causes an orderly program cut, IP/asset sale, or solvent wind-down; owner-cash margin is N/M and recovery replaces terminal operating value. | **23%** | No structural moat, no binding disclosed backlog, OEM alternatives, and missing unit economics support failure risk; liquidity and no funded debt permit an orderly exit. |
| O4 | Funding Failure | Capital cannot be raised before self-funding or orderly retreat, causing bankruptcy, common-impairing restructuring, or insolvent liquidation; owner-cash margin is N/M and common receives only residual recovery. | **10%** | Present burn and the stated need for more capital make it material; $1,034 liquidity, ATM access, no funded debt, and the ability to cut spending reduce it below O3. |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| 30,000 trucks, $5 billion revenue, 60% gross margin, and 2028 run-rate FCF | Management Investor Day; analysts and trade press | Filed Investor Day slides give all targets but caution that MOUs, production, routes, and economics may not materialize. [W3] | **Conditions O1.** The bundle sizes O1; it is not a separate bull outcome and is not assumed. |
| 2026 Roush production delay and confidence in 20 trucks/week | Canaccord and Goldman Q3 questions; news | Q3 letter cut revenue to about $9, moved 200 trucks to February, and identified material, component-quality, and end-of-line issues. [W4] | **Conditions O1/O2; raises O3.** Evidence supports a real delay, not terminal failure. |
| DaaS MOU conversion and unreported backlog | Morgan Stanley, Oppenheimer, and Wolfe Q3 questions; forums | Charger and Hirschbach documents call the 500-truck plans non-binding; definitive terms remain necessary. [W4–W6] | **Drives O1 versus O2/O3.** MOUs show interest but are not backlog or probability-one orders. |
| DaaS versus TaaS ownership, price, utilization, and capex | Management; analyst Q&A; FreightWaves; forums | Filed presentation states TaaS $2/mile, 200,000 miles, no more than 500 trucks; DaaS $0.85+/mile, 250,000 miles, and customer ownership. [W3] | **Defines O1 versus O2.** Reconciled arithmetic prevents combining inconsistent headline targets. |
| AUMOVIO Gen-3/HaaS start and hardware cost | Management; analysts; trade press | Continental finalized architecture and retains a 2027 series-production roadmap; AUMOVIO’s H1 2026 release confirms continuing work. [W8] | **Drives O1; conditions O2.** The partnership is real, but scaled economic benefit remains prospective. |
| Volvo/PACCAR factory integration | Management announcements and analyst questions | Volvo confirms commercial VNL/Aurora freight; Aurora filings show lineside Volvo work and prospective PACCAR integration. [W3, W7] | **Drives O1.** Factory installation is required by the partition; planned work alone is insufficient. |
| OEM multi-sourcing and Daimler open chassis | Canaccord Q3 question; FreightWaves; forums | Volvo’s system names Aurora and Waabi; Daimler describes a third-party-capable redundant chassis and Torc’s 2027 plan. [W7, W10] | **Conditions O1/O2; can drive O3.** It validates the market but rejects captive OEM volume. |
| Kodiak/Torc and other competitive deployments | News, analysts, and forums | Kodiak reports 35 customer-owned trucks and paid driverless hours; Daimler/Torc targets 2027. [W9, W10] | **Conditions all operating outcomes.** Competition is not a standalone future; displacement leads to O3, coexistence to O1/O2. |
| Lane validation, weigh stations, fueling, and customer endpoints | Goldman and Wolfe Q3 questions; management | Filed slides show claimed validation acceleration; California requires staged heavy-duty permits, and Aurora lacks a listed driverless/deployment permit there. [W3, W12] | **Drives O1 versus O2/O3.** Broad repeatable expansion is necessary for O1; narrow lanes fit O2. |
| Insurance pricing and product liability | Analysts at Investor Day; management | Filed presentation documents an Apollo insurance relationship; event discussion identifies present severity and legal uncertainty. [W3, W15] | **Conditions O1/O2.** Availability is supported; future savings are not assumed. A severe event is assigned by consequence. |
| Federal AV framework and warning-beacon exemption | Oppenheimer Q3 question; trade press | FMCSA granted a five-year, industry-available exemption; NHTSA is developing standards and exemption processes. [W11, W13] | **Conditions O1/O2, not a moat.** Proposed legislation is not treated as enacted; durable prohibition leads to O3/O4. |
| California heavy-duty opening | Management and news | California adopted heavy-duty rules with phased testing, mileage, and oversight; Aurora is listed only for drivered testing as of October 21. [W12] | **Conditions O1/O2.** It expands reachable demand but imposes evidence and time requirements. |
| Safety incidents and disputed “computer glitch” claim | Forums and trade press | No matching primary finding establishing the forum allegation was located; the current 10-Q reports no material proceeding, while NHTSA reporting continues. [W1, W13, W16, W17] | **Unverified claim rejected.** Safety risk remains cross-cutting, but the alleged event does not change probability. |
| Cash burn, 2027 capex, and need for financing | Morgan Stanley/Goldman questions; management; forums | 10-Q liquidity and ATM disclosures; Investor Day capex and FCF targets. [W1, W3] | **Conditions O1/O2; drives O4 only upon formal impairment.** Dilution itself is not default. |
| International, robotaxi, mining, and adjacent uses | Investor Day analyst Q&A and management | Management described lightweight assessment, no product or contract, and robotaxi as harder and more capital-intensive. [W15] | **Rejected as separate; optional O1 condition.** Evidence is too preliminary to establish a fifth outcome or economics. |
| Leadership changes or pending acquisition | Procedure-required management-topic review | February 2026 8-K reports only a board change without disagreement; current filings announce no pending acquisition. [W1, W18] | **Rejected as an outcome driver.** A later transaction is assigned by the mechanism the buyer continues. |