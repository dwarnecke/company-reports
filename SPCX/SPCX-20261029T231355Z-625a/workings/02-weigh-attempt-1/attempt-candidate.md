# SPCX — Weigh

Saved to [weigh.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/SPCX-20261029T231355Z-625a/weigh.md).

**Valuation date:** 2026-10-29. Forecast periods are consecutive twelve-month periods from that date. Source retrieval time is **2026-10-29 18:29 CT**.

## Finding

The evidence supports six causal outcomes rather than a bull/base/bear ladder:

1. A business combination changes what SPCX holders own.
2. Both terrestrial compute and the Starship-enabled network become self-funding.
3. Compute succeeds while Starship fails to establish its economics.
4. Starship-enabled Connectivity succeeds while SI is retrenched.
5. Neither new engine repays its capital, but the existing Connectivity/Falcon franchise survives after retrenchment.
6. The capital program causes default, restructuring, or liquidation.

The unconditional probability judgments are **12%, 20%, 29%, 14%, 20%, and 5%**, respectively. They were chosen together from primary evidence and not rescaled.

Conditional on no combination, the distribution implies:

- Compute mechanism established: **55.6818%**
- Orbital mechanism established: **38.6364%**
- Financial distress: **5.6818%**

These are subjective judgments, not empirical frequencies. No market quote, desired result, consensus, analyst estimate, rating, price target, or reverse DCF entered the choices.

## Evidence conventions and owner cash

- **Sourced fact:** reported in a primary document.
- **Derived:** reproduced arithmetic from sourced inputs.
- **Judgment:** outcome definition, probability, normalization, or forecast envelope.
- Outside commentary only identified questions; it did not set probabilities or economics.

Owner cash remains:

`normalized common net income + D&A − capex − working-capital investment − other identified reinvestment`

SBC remains an expense. Segment reporting lacks common net income, interest, tax, and working-capital allocations, so the segment diagnostic below is not owner cash:

`segment operating income after SBC + segment D&A − segment capex`

## Reproduced starting economics

| Measure | Calculation | Result | Status |
|---|---|---:|---|
| TTM revenue | `18,674 + 27,083 − 13,714` | $32,043M | Derived |
| TTM unnormalized owner cash | `−3,431 + 10,851 − 54,960 − (−2,009) − (−531)` | $(45,000)M | Derived |
| TTM owner-cash margin | `−45,000 / 32,043` | (140.4363)% | Derived |
| Q3 Space contribution diagnostic | `−7 + 185 − 1,606` | $(1,428)M; (80.8149)% |
| Q3 Connectivity diagnostic | `2,367 + 986 − 1,543` | $1,810M; 34.4893% |
| Q3 SI diagnostic | `431 + 2,473 − 16,444` | $(13,540)M; (179.1005)% |
| Q3 Space + Connectivity | `382 / 7,015` | $382M; 5.4455% |
| 9M26 Space + Connectivity | `−991 / 16,144` | $(991)M; (6.1385)% |
| Customer B implied Q3 revenue | `14,575 × 0.345` | $5,028.375M |
| Customer B implied share of SI revenue | `5,028.375 / 7,560` | 66.5129% |

PowerShell decimal arithmetic returned a probability sum of exactly `1.00` without intermediate rounding.

## Candidate investigation

### Terrestrial compute commercialization — retained

Supporting evidence:

- Q3 SI revenue was $7.560B and operating income was $431M after $1.217B of acquisition-related SBC.
- Nameplate compute reached 1.7 GW.
- Additional cloud-service agreements were signed.
- Management guided Q1 2027 total revenue to $33B–$37B.
- Management reported current compute pricing slightly above $50 per watt, deployment payback under one year, and renewals at higher pricing.
- A contemplated approximately $40B GPU finance lease would fund equipment delivered in H1 2027.

These are facts about current results, agreements, guidance, financing, and management’s claims—not proof of normalized owner cash.

Contrary evidence:

- Typical cloud contracts are three years but terminable by either party on 90 days’ notice.
- Customer B supplied 34.5% of consolidated Q3 revenue, a derived 66.5% of SI revenue.
- SI’s Q3 contribution diagnostic was $(13.540)B after capex.
- SpaceX had $37.840B of non-cancelable commitments, including $25.569B due in 2027, before the contemplated GPU lease.
- SpaceX’s prospectus describes AI as capital-intensive and rapidly changing, identifies well-funded competitors, and acknowledges relatively few AI customers.

Installed GW or quarterly revenue therefore does not establish the mechanism. Success requires renewal beyond the initial contract cycle and recovery of the capital invested.

### Starship-enabled orbital network — retained

Supporting evidence:

- Flight 14 was Starship’s first revenue-generating orbital mission.
- Its 26 V3 satellites represented approximately ten times the downlink capacity of a Falcon 9 Starlink launch, according to SpaceX.
- Q3 Connectivity generated $2.367B of operating income and a derived $1.810B contribution diagnostic.
- Starlink had 13.6M consumer subscribers and more than 3,800 equipped aircraft; management reported roughly 12,000 aircraft under contract.
- The FCC authorized another 7,500 Gen2 satellites, bringing the total authorization to 15,000, subject to deployment milestones.

Contrary evidence:

- Full upper-stage recovery and reuse had not occurred by the valuation date.
- Management described Flight 15 as the first planned full-recovery attempt and said success was not guaranteed.
- NASA OIG documented earlier vehicle losses, unresolved cryogenic-transfer work, and limited HLS schedule margin.
- Space’s Q3 contribution diagnostic remained $(1.428)B.
- SpaceX states that Starship delays would impair V3, Mobile V2, and orbital-compute deployment.
- Mobile commercialization still requires satellites, spectrum closing, country approvals, carrier partnerships, and device support.

A recovered vehicle or launch count is insufficient. The mechanism requires routine two-stage reuse on revenue missions and positive Space-plus-Connectivity contribution after launch and constellation capex.

### Existing-core retrenchment — retained

Connectivity already demonstrates pricing and operating leverage, while Space and SI absorb most reinvestment. Q3 Space plus Connectivity had a positive 5.4455% contribution diagnostic, although the nine-month result remained negative 6.1385%.

That supports a path in which SI and Starship investments are curtailed without destroying the Falcon/Starlink franchise. It does not justify assuming current growth continues: Amazon Leo reports more than 390 satellites in orbit, production beyond its 1,000th satellite, a pending direct-to-device system, and an aviation agreement with Delta beginning in 2028.

This is a distinct retrenchment mechanism, not merely a low-growth case.

### Capital spiral — retained separately

Contrary evidence against distress includes $51.294B of cash, $38.561B of marketable securities, $5.250B of undrawn facilities, and no material SpaceX Notes principal payment before July 2031.

Evidence supporting a non-zero distress path includes:

- $(45.000)B TTM unnormalized owner cash;
- $35B–$40B Q4 capex guidance;
- $37.840B of non-cancelable commitments;
- $38.006B of existing debt principal;
- concentrated and cancellable compute revenue; and
- approximately $40B of contemplated GPU lease principal plus an unset financing rate.

Default, coercive restructuring, and liquidation are therefore separate from voluntary operating retrenchment.

### Business combination — retained despite missing terms

Both SpaceX and Tesla have formed special committees. SpaceX reports that no determination has been made and that committee, board, and controlling-shareholder approvals would be required. Tesla independently confirms its committee and says no transaction is assured.

A closing would alter the security and business perimeter, so it cannot be treated merely as favorable or unfavorable DCF news. No value implication is inferred without an exchange ratio, consideration, tax treatment, governance, and pro forma financial structure.

### Candidates not made standalone outcomes

| Candidate | Disposition | Reason |
|---|---|---|
| Starlink Mobile breakout | Part of orbital mechanism | It depends on Starship-deployed satellites, spectrum, approvals, carriers, and device support. |
| Orbital SI / Starmind | Condition in orbital outcomes | No current revenue, contract, return, or operating record was disclosed. |
| Terafab | Condition in compute outcomes | Management attached explicit error bars; no demonstrated yield, unit cost, or production exists. |
| Grok/Cursor breakout | Condition in compute outcomes | Cursor adds revenue and distribution, but $23.4B of service-linked awards burdens SBC. |
| Aviation-only success | Condition in orbital/core outcomes | It uses the same constellation capacity and capital base. |
| Macro, cyber, war, regulation, or launch accident | Cross-cutting condition | It affects the mechanism it hits and becomes O6 only if it causes defined distress. |
| $500B–$1T 2027 ARR statement | Rejected as an assumption | It lacks a reconciled contract, capacity, pricing, and owner-cash bridge. |

## Probability judgments

`0.12 + 0.20 + 0.29 + 0.14 + 0.20 + 0.05 = 1.00`

- **Combination Deal — 12%.** Formal committees make the possibility material. Missing terms, conflicts, multiple approvals, and a demanding Tesla vote keep it well below an even chance.
- **Dual Engines — 20%.** Both mechanisms have real initial evidence, but each still has a major capital-return test and they share funding and execution risks.
- **Compute Pivot — 29%.** Compute has the stronger near-term commercial evidence and can work without full Starship reuse. Cancellation rights, concentration, competition, and capex limit the probability.
- **Orbital Network — 14%.** Connectivity economics and Flight 14 are real, but full reuse, cadence, licences, and cryogenic operations remain unproved.
- **Core Retrenchment — 20%.** Existing Connectivity and structural launch/constellation advantages support survival after failed expansion, though reinvestment and competition prevent treating it as benign.
- **Capital Spiral — 5%.** Liquidity and maturities are strong contrary evidence; fixed claims and the size of the investment program keep distress plausible.

Conditional on no combination:

- Dual Engines: 22.7273%
- Compute Pivot: 32.9545%
- Orbital Network: 15.9091%
- Core Retrenchment: 22.7273%
- Capital Spiral: 5.6818%

## Economic envelopes

These are judgments for the later Model stage, not DCF schedules.

| Outcome | Early economics | Establishment and mature economics | Terminal discipline |
|---|---|---|---|
| Combination Deal | Standalone mechanisms operate until closing. | Post-close owner cash and per-share economics cannot be established without transaction terms. | No terminal assumption until consideration is filed. |
| Dual Engines | P1–P2 owner-cash margin likely (80)% to (25)% during peak investment. | Partition requires SI to repay cumulative P1–P5 contribution and Space+Connectivity to repay P1–P6 contribution; 15%–25% margin thereafter. | Only structural launch/constellation moats support returns above `r`; SI returns fade to `r`. |
| Compute Pivot | P1–P2 likely (80)% to (25)%. | P5 margin 12%–20%, fading to 10%–18% in P6–P10. | No established structural SI moat; return on new SI capital fades to `r`. |
| Orbital Network | P1–P3 likely (50)% to (15)% during SI wind-down and Starship deployment. | P6–P10 margin 12%–20%. | Structural launch learning and integrated launch-satellite scale may support excess returns. |
| Core Retrenchment | P1–P3 likely (35)% to (10)% during contraction and committed payments. | P4–P10 margin 3%–8%. | Growth and excess returns fade as competition and replacement capex absorb cash. |
| Capital Spiral | Owner cash remains negative until the qualifying event. | No going-concern margin after default, restructuring, or liquidation. | No terminal value without a sourced reorganization plan. |

The mature ranges are below Connectivity’s Q3 34.5% contribution diagnostic to allow for interest, taxes, working capital, corporate costs, weaker segments, and replacement capex. They are not reverse-engineered from a quote.

## Unresolved evidence

1. No combination consideration, exchange ratio, tax treatment, or pro forma leverage.
2. No customer identities, Customer B capacity allocation, utilization, power cost, or revenue split between internal and external compute.
3. No segment cash taxes, interest, working capital, or common-net-income allocation.
4. No maintenance-versus-growth capex split.
5. No demonstrated reusable upper-stage cycle or refurbishment cost.
6. No disclosed 800 MHz purchase price and incomplete international/device approvals.
7. No final GPU lease rate or definitive lease documents.

## Sources

All sources were opened and read on 2026-10-29 at approximately 18:29 CT.

- **[P1] Space Exploration Technologies Corp., Form 10-Q, quarter ended September 30, 2026.** [SEC filing](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm). Locators: financial statements pp. 4–9; Note 2 p. 11; Note 3 pp. 12–13; Note 16 p. 28; Note 20 pp. 34–37; Tesla combination p. 38; segment results pp. 45–51; liquidity pp. 51–53.
- **[P2] SpaceX, “SpaceX Reports Third Quarter 2026 Results.”** [SEC-filed Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm). Locators: highlights p. 1; segment results and capex pp. 3–6; Cursor and 800 MHz p. 7.
- **[P3] SpaceX, “Third Quarter 2026 Webcast, Edited Transcript,” October 20, 2026.** [Company transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf). Locators: Starship/SI targets pp. 1–3; operations and guidance pp. 4–7; Terafab/funding pp. 8–9; Tesla p. 10; Mobile and compute renewals pp. 10–12.
- **[P4] Space Exploration Technologies Corp., Form 8-K dated October 24, 2026.** [SEC filing](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm). Locator: Item 8.01, contemplated GPU finance lease.
- **[P5] Space Exploration Technologies Corp., final prospectus filed June 12, 2026.** [SEC filing](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm). Locators: Starship risk pp. 27–30; financing pp. 40–42; AI/Connectivity competition pp. 42–43; satellite-to-mobile requirements pp. 47–48.
- **[P6] FCC, “Space Exploration Holdings, LLC, Authorization and Order,” DA 26-36.** [FCC order](https://docs.fcc.gov/public/attachments/DA-26-36A1_Rcd.pdf). Locators: scope of grant; ordering paragraphs 13–16; deployment milestones footnotes 38–42.
- **[P7] NASA OIG, “NASA’s Management of the Human Landing System Contracts,” IG-26-004.** [NASA report](https://oig.nasa.gov/wp-content/uploads/2026/03/final-report-ig-26-004-nasas-management-of-the-human-landing-system-contracts.pdf). Locators: HLS schedule and technical challenges pp. 11–15.
- **[P8] Tesla, Inc., Form 10-Q, quarter ended September 30, 2026.** [SEC filing](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm). Locator: Item 5, p. 41.
- **[P9] Amazon competitor evidence.** [Amazon Leo direct-to-device announcement](https://www.aboutamazon.com/news/amazon-leo/amazon-leo-direct-to-device-satellite-service-explained), key takeaways and deployment section; [Amazon Leo updates](https://www.aboutamazon.com/news/amazon-leo), production, aviation, and launch entries.
- **[O1] Reddit r/SPCXInvestors, “SpaceX Q3 deep dive.”** [Thread](https://www.reddit.com/r/SPCXInvestors/comments/1xf08zn/spacex_q3_deep_dive_ai_revenue_76b_passed/). Used only to identify capex and durability questions; checked against P1–P4.
- **[O2] Reddit r/SPCXInvestors, “SpaceX Q3: $14.6B revenue, but $19.6B capex changes the read.”** [Thread](https://www.reddit.com/r/SPCXInvestors/comments/1xb3z4v/spacex_q3_146b_revenue_161_but_196b_capex_changes/). Used only as a topic lead.
- **[O3] Kiplinger, “Stocks Pop on SpaceX IPO, Hormuz Peace Plan.”** [Article](https://www.kiplinger.com/investing/stocks/stocks-pop-on-spacex-ipo-hormuz-peace-plan-stock-market-today). Only the operating questions were retained; rating and price target were excluded.
- **[O4] Associated Press, “SpaceX Starship launch aborted on the pad at the last moment.”** [Article](https://apnews.com/article/455927b93b0fdc5512a4567a53eb3228). Used to identify cadence risk; current status checked against P2–P3 and P7.

## Partition rule

### Period tests

| Period | End date | Test |
|---:|---:|---|
| 1 | 2027-10-29 | Record any closed Combination or Distress Event. Observe compute deployment, concentration, Flight 15/refly, V3/Mobile V2, and spectrum closing. |
| 2 | 2028-10-29 | Repeat event test. Observe compute renewals, Terafab evidence, commercial Mobile service, and recurring reuse. |
| 3 | 2029-10-29 | Repeat event test. Check initial cloud-cohort renewal, the FCC half-deployment milestone, Louisiana operations, and mechanism contribution. |
| 4 | 2030-10-29 | Repeat event test. First qualifying Compute contribution year; observe Orbital inputs. |
| 5 | 2031-10-29 | Repeat event test. Fix Compute Flag; first final Orbital contribution year. |
| 6 | 2032-10-29 | Repeat event test. Fix Orbital Flag after the FCC full-deployment deadline. |
| 7 | 2033-10-29 | Repeat event test; flags remain fixed. Measure persistence or erosion within the assigned mechanism. |
| 8 | 2034-10-29 | Same test. |
| 9 | 2035-10-29 | Same test. |
| 10 | 2036-10-29 | Final event test, then assign the residual using the two flags. |

### Definitions and order

1. **Combination Event:** A non-distress transaction closes during P1–P10 that causes SPCX holders to receive consideration or own a materially combined SpaceX/Tesla or other change-of-control perimeter. An announced but unclosed deal does not qualify.

2. **Distress Event:** Bankruptcy, receivership, liquidation, missed debt or finance-lease payment beyond its grace period, coercive exchange reducing principal or interest, or court/creditor restructuring. Losses and voluntary retrenchment alone do not qualify.

3. **Priority:** Exact event dates control. A non-distress combination closing first assigns O1. Distress occurring first assigns O6. A rescue sale completed through bankruptcy or coercive restructuring is O6.

4. **Compute Flag `C`:** Set `C=1` at P5 only if:

   - unaffiliated external demand from the 2026 cloud cohort renews or is replaced beyond the initial contract cycle;
   - SI contribution after SBC, capex, working capital, and other reinvestment is positive in P4 and P5;
   - cumulative P1–P5 SI contribution is nonnegative;
   - Customer B or its successor is no longer a majority of SI revenue; and
   - company-wide policy owner cash is positive in P5.

   Insufficient disclosure fails the condition. Later recovery remains an upside condition inside the `C=0` outcome.

5. **Orbital Flag `O`:** Set `O=1` at P6 only if:

   - both Starship stages have been recovered and routinely reflown on revenue missions;
   - Starship deploys operational V3, Mobile, or customer payloads and material licences remain effective;
   - Space-plus-Connectivity contribution is positive in P5 and P6;
   - cumulative P1–P6 Space-plus-Connectivity contribution is nonnegative; and
   - company-wide policy owner cash is positive in P6.

   Insufficient disclosure fails the condition.

6. If neither decisive event occurs by P10:

   - `C=1, O=1` → O2 Dual Engines
   - `C=1, O=0` → O3 Compute Pivot
   - `C=0, O=1` → O4 Orbital Network
   - `C=0, O=0` → O5 Core Retrenchment

7. Macro, rates, power, chips, cyber, regulation, war, accidents, competitors, and legal shocks are cross-cutting. They enter O6 only if they cause a Distress Event, O1 only if a qualifying combination closes first, and otherwise affect the flags and economics within O2–O5.

### Overlap and coverage test

| Pair(s) | Resolution |
|---|---|
| O1 vs O6 | Exact event date controls; a distress rescue is O6. |
| O1 vs O2–O5 | O2–O5 require no Combination Event through P10. |
| O6 vs O2–O5 | O2–O5 require no Distress Event through P10. |
| O2 vs O3 | `O=1` versus `O=0`. |
| O2 vs O4 | `C=1` versus `C=0`. |
| O2 vs O5 | `(1,1)` versus `(0,0)`. |
| O3 vs O4 | `(1,0)` versus `(0,1)`. |
| O3 vs O5 | `C=1` versus `C=0`. |
| O4 vs O5 | `O=1` versus `O=0`. |

Every future has either a first decisive event or no decisive event. The former maps uniquely to O1 or O6; the latter has exactly one of four binary flag combinations. The outcomes are mutually exclusive and jointly exhaustive.

### Outcomes

| ID | Name | Operating path | Probability | Rationale |
|---|---|---|---:|---|
| O1 | Combination Deal | SPCX becomes or is exchanged for a materially combined business before distress. Post-close owner cash and per-share economics remain unestablished without terms. | 0.12 | Formal committees make this supported rather than rumor. No agreement, exchange ratio, or assurance exists. |
| O2 | Dual Engines | Compute repays P1–P5 investment and reusable Starship makes Space+Connectivity repay P1–P6 investment. Mature owner-cash margin: 15%–25%. | 0.20 | SI revenue/contracts and Flight 14 support both mechanisms; cancellation, concentration, capex, reuse, regulation, and shared funding risks oppose them. |
| O3 | Compute Pivot | SI becomes the principal cash engine while Starship fails its test. P5 margin 12%–20%, fading to 10%–18%. | 0.29 | Compute has stronger near-term proof and can scale terrestrially. Contract cancellation, concentration, competition, and capex cap the probability. |
| O4 | Orbital Network | SI is curtailed while reusable Starship, V3/Mobile, aviation, Starshield, and launch deployment make the network self-funding. P6–P10 margin: 12%–20%. | 0.14 | Flight 14 and Connectivity economics are real; complete reuse, cryogenic operations, licences, and competitive response remain unproved. |
| O5 | Core Retrenchment | Neither growth engine repays capital, but Falcon, Dragon, and existing Starlink survive after contraction. P4–P10 margin: 3%–8%. | 0.20 | Connectivity covered capex in Q3 and structural moats persist, but nine-month core contribution remained negative and competition erodes the residual. |
| O6 | Capital Spiral | Cash burn and fixed claims cause default, coercive restructuring, or liquidation before a non-distress combination. | 0.05 | $89.855B cash and securities, facilities, and long maturities oppose distress; $(45.000)B TTM owner cash, commitments, concentration, and the contemplated lease support a non-zero probability. |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Compute payback, 13 GW, power, and funding | Analyst Q&A; management | P3 pp. 2, 6–9; P4 | **Drives O2/O3 and conditions O5/O6.** Installed GW is not success; renewal and owner cash after capex are. |
| Contract durability and concentration | Forums; analyst Q&A | P1 Notes 2–3; P3 p. 11 | **Drives O2/O3 versus O4/O5 and conditions O6.** Contracts permit 90-day termination and Customer B is a derived 66.5% of SI revenue. |
| Starship cadence and full reuse | Analysts; news; management | P2 pp. 1, 3–4; P3 pp. 1, 3; P5; P7 | **Drives O2/O4 versus O3/O5.** Flight 14 proves a revenue mission, not routine full reuse. |
| Starlink Mobile and spectrum | Analyst Q&A; announcements | P2 pp. 5, 7; P3 pp. 4, 10–11; P5; P6 | **Conditions O2/O4.** Satellites, closing, approvals, MNOs, and device support keep it dependent on the orbital mechanism. |
| Aviation distribution | Management | P2 p. 5; P3 p. 4 | **Conditions O2/O4 and cushions O5.** It supports retained demand but uses the same constellation capital. |
| Tesla combination | Analyst Q&A; news; management | P1; P3 p. 10; P8 | **Drives O1.** Formal committees support the candidate; absent terms preclude assuming favorable value. |
| Cursor integration | Management; announcement | P1 Note 20; P2 pp. 6–7 | **Conditions O2/O3.** Cursor adds applications and distribution, but service-linked awards remain an SBC burden. |
| Terafab | Analyst Q&A; management | P3 p. 8 | **Conditions O2/O3; not standalone.** Dates are aspirations with no demonstrated yield or cost evidence. |
| Orbital compute / Starmind | Sell-side; management | P5; P3 p. 3 | **Conditions O2/O4; not standalone.** It is Starship-gated and has no current revenue or return evidence. |
| Amazon Leo entry | Competitor announcement; trade press | P9 | **Conditions O4/O5.** Production and satellites are demonstrated; future D2D remains pending. |
| Near-term revenue guidance and backlog | Management | P1 Note 3; P3 p. 7 | **Conditions O2/O3.** They support demand but do not establish SI renewal or owner cash. |
| $500B–$1T 2027 ARR statement | Management | P3 pp. 2–3 | **Rejected as a forecast input.** It lacks a contract, pricing, capacity, and owner-cash reconciliation. |
| Capex and balance-sheet endurance | Forums; analyst Q&A; guidance | P1; P2; P3 pp. 7–9; P4 | **Drives all probabilities and O6.** Filings confirm both the liquidity cushion and the scale of capex and fixed claims. |