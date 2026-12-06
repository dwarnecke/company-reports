# Caterpillar Inc. (NYSE: CAT) — Weigh stage

**Valuation date:** November 14, 2026, from `Get-Date`.  
**Security:** Caterpillar Inc. common stock, NYSE ticker CAT; Caterpillar has one class of common stock.  
**Evidence cutoff and retrieval time:** November 14, 2026, approximately 22:43 CST.  
**Evidence convention:** Numbers explicitly reported by a company or regulator are labeled sourced facts; arithmetic from those numbers is derived; outcome definitions, margin ranges, and probabilities are judgments.

No earlier sourced research-stage fact proved wrong. New post-earnings evidence does, however, qualify the durability of the power backlog: sector customers have revised even heavily funded power-equipment procurement plans, and Texas has paused permits supporting data centers. Those developments increase uncertainty around order conversion without establishing that a Caterpillar order has been canceled.

## Conclusion

Six mutually exclusive outcomes survive the investigation:

- Power demand converts, while Caterpillar’s machine businesses follow a mixed cycle.
- Power demand combines with a broad construction and mining replacement cycle.
- Power demand converts, but the machine and dealer cycle resets.
- Power-equipment capacity is installed faster than customer projects convert.
- Regulation and competition structurally weaken Caterpillar’s aftermarket capture.
- A severe credit shock becomes a Cat Financial funding or restructuring event.

The highest-probability outcome is **Power-led expansion at 36%**, but it is not a conventional base case: an unusually long power-equipment order horizon, limited customer-mix disclosure, staged customer commitments, permitting constraints, and large planned capacity additions leave substantial probability in the other mechanisms.

Probabilities are unconditional subjective judgments based only on primary evidence. They sum to exactly **1.000000000**, as reproduced in [02-weigh-outcome-bridge.ps1](C:/Users/Dylan/projects/company-reports/CAT/CAT-20261115T041726Z-3fca/workings/02-weigh-outcome-bridge.ps1).

## Starting economics

The research-stage trailing-twelve-month baseline through September 2026 was:

| Baseline item | Amount | Classification |
|---|---:|---|
| Revenue | $77.773 billion | Derived: FY2025 plus 9M2026 less 9M2025 |
| Net income attributable to common | $11.831 billion | Derived |
| D&A | $2.424 billion | Derived |
| Core capital expenditure | $2.910 billion | Derived |
| Working-capital investment | $1.220 billion | Derived |
| Gross leased-equipment spending | $1.658 billion | Derived |
| Combined leased-equipment and PP&E disposal proceeds | $0.937 billion | Derived |
| Net finance-receivable investment | $1.613 billion | Derived |
| Net borrowing | $4.022 billion | Derived |

Identified TTM one-offs were normalized as follows:

- Add $496.28 million after tax for $603 million of restructuring charges, allowing no tax benefit on the disclosed $139 million divestiture component.
- Subtract $226.38 million after tax for the $294 million pension mark-to-market gain.
- Subtract $400.40 million after tax for the $520 million IEEPA tariff refund.

That produces normalized common net income of **$11.701 billion**. This is a derived amount, not a company non-GAAP measure.

Applying the policy bridge:

> normalized common net income + D&A − capex − working-capital investment − other identified reinvestment + net borrowing

Other identified reinvestment is $2.334 billion: a $721 million mixed leased-equipment/PP&E net-investment proxy plus $1.613 billion of net finance-receivable investment. Derived owner cash is consequently:

| Owner-cash bridge | $ billions |
|---|---:|
| Normalized common net income | 11.701 |
| Plus D&A | 2.424 |
| Less core capex | (2.910) |
| Less working-capital investment | (1.220) |
| Less other identified reinvestment | (2.334) |
| Plus net borrowing | 4.022 |
| **Owner cash** | **11.683** |
| **Owner-cash margin** | **15.02%** |

This 15.02% margin is a reference point, not a forecast:

- Cat Financial was expanding receivables and borrowing, so net borrowing materially raises consolidated owner cash. Setting net borrowing to zero—not an assumed financing policy, only a boundary—reduces owner cash to **$7.661 billion**, or **9.85% of revenue**.
- Caterpillar combines leased-equipment and PP&E disposal proceeds, preventing an exact leased-equipment reinvestment calculation.
- The normalization removes identified one-offs only. Available filings do not permit a reliable quarterly allocation of every discrete tax item or the 2025 $497 million dealer merchandising discount.
- FY2021–FY2025 common net margins ranged from 11.28% to 16.65%; capex ranged from 2.14% to 4.17% of revenue; and working-capital investment ranged from negative 0.23% to positive 3.03%. Those facts constrain the outcome ranges but do not mechanically determine them.

## Evidence that shapes the distribution

### Power demand is real, but the duration is unusually uncertain

Caterpillar reported Q3 2026 Power & Energy sales of $8.784 billion and segment profit of $2.143 billion. Power Generation sales-to-users rose 75%, and total P&E sales-to-users rose 36%. Enterprise backlog reached $78 billion, up 96% year over year, with approximately 58% expected to convert in the following twelve months. Management said large reciprocating-engine orders extended into 2029 and turbine orders into 2030. These are sourced facts from Caterpillar’s [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm) and [Q3 2026 call transcript, pp. 1–4 and 16–18](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf).

Underlying customer spending corroborates demand:

- Meta reported $83.1 billion of nine-month PP&E purchases, 2026 capital expenditure guidance of $135–145 billion, $454.5 billion of noncancelable commitments, and $355.7 billion of leases not yet commenced. [Meta Q3 2026 Form 10-Q, PP&E and commitments notes](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).
- Amazon expected approximately $220 billion of 2026 cash capital expenditures, primarily for technology infrastructure supporting AWS. [Amazon Q3 2026 Form 10-Q, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm).
- Microsoft disclosed $364.6 billion of data-center leases not yet commenced, some conditional on construction or delivery. [Microsoft Q3 2026 Form 10-Q, Leases and commitments](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm).

Customer commitment evidence is mixed. Atlas Energy Solutions’ Caterpillar framework agreement reserves 1.4 GW and includes an $840 million purchase obligation through 2030, annual price escalators capped at 8%, and tariff pass-through. Yet the annual general-framework capacity deposit is only $5 million beginning in 2027. Individual Atlas agreements require 10–15% down payments or progress billings, while balance-of-plant termination provisions permit termination for convenience subject to specified costs and profit. These are sourced facts from Atlas’s [Q3 2026 Form 10-Q, Note “Purchase Commitments”](https://www.sec.gov/Archives/edgar/data/1984060/000119312526445547/aesi-20260930.htm). ProPetro separately disclosed a Caterpillar framework with a 1.5 GW minimum purchase obligation of $1.106 billion and termination provisions. [ProPetro Q1 2026 filing, Caterpillar framework agreement](https://www.sec.gov/Archives/edgar/data/1680247/000168024726000060/R21.htm).

Caterpillar does not disclose backlog by counterparty, deposit coverage, cancellation protection, project financing status, or permitting status. On the Q3 call, management said it had seen no significant customer change, could reallocate slots among applications, and monitored orders, reservations, frame agreements, and pipeline together. It also acknowledged that the current order horizon is much longer than its historically typical period of no more than about twelve months. [Caterpillar Q3 transcript, pp. 20–24](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf).

Two subsequent primary-source developments make that qualification material:

- SoftBank recognized a ¥597.2 billion loss after revising procurement plans for U.S. AI data-center power equipment, including ¥457.0 billion of non-refundable advances and ¥140.2 billion of contract-modification and settlement costs. This is not evidence of a Caterpillar cancellation, but it demonstrates that even heavily funded sector reservations can change. [SoftBank Group, FY2026 Q2 consolidated financial report, p. 73](https://group.softbank/media/Project/sbg/sbg/pdf/ir/financials/financial_reports/financial-report_q2fy2026_01_en.pdf).
- Texas ordered a halt and review of permits directly supporting data centers pending an ERCOT audit of infrastructure, electricity, water, and community effects. ERCOT was reported to have 474 GW of interconnection requests—more than five times the state’s record peak. [Texas Governor’s September 21 directive](https://gov.texas.gov/news/post/governor-abbott-directs-tceq-to-halt-data-center-permits), [TCEQ’s October 19 response](https://www.tceq.texas.gov/downloads/response/tceq-response-gov-abbott-dc-directive.pdf/%40%40download/file/TCEQ-response-Gov-Abbott-DC-directive.pdf), and [Texas Governor’s August 3 audit directive](https://gov.texas.gov/news/post/governor-abbott-directs-comprehensive-data-center-audit).

### Capacity and service economics determine whether growth compounds

Caterpillar plans to nearly triple large reciprocating-engine capacity from its 2024 level by 2030, with Power Generation sales targeted at more than three times 2024. It expects average Machinery, Energy & Transportation capex of 4–5% of sales through 2030. [Caterpillar Q1 2026 analyst deck, p. 6](https://s25.q4cdn.com/358376879/files/doc_financials/2026/q1/1Q-2026-Analyst-Slide-Deck_Final.pdf).

The expansion is staged: reciprocating-engine output rises most visibly in 2027, while major turbine additions arrive in 2028–2029. Management says the equipment can be redirected among data centers, oil and gas, marine, mining, and other applications. That fungibility reduces—but does not eliminate—the risk of stranded capacity because reallocation may take time, carry different margins, or require price concessions. [Caterpillar CONEXPO fireside-chat transcript, pp. 8–10](https://s25.q4cdn.com/358376879/files/doc_events/CONEXPO-Fireside-Chat-Transcript.pdf).

Power service economics strengthen the favorable path. Caterpillar says primary-power applications can generate more than forty times the service revenue of backup applications, turbines can remain in service for 30–40 years, and long-term service agreements and Customer Value Agreements can bind parts and service activity to the installed fleet. These are management comparisons, not disclosed realized margins. [Caterpillar Power & Energy presentation, pp. 9–16](https://s25.q4cdn.com/358376879/files/doc_downloads/2026/03/Power-Energy-Investor-Presentation-2026.pdf).

Rivals validate both demand and competitive pressure. GE Vernova reported 122 GW of gas-equipment backlog plus slot reservations, converted 13 GW of reservations to orders during Q3, and signed another 11 GW. Its Gas Power remaining performance obligations included $54.4 billion of equipment and $76.4 billion of services. [GE Vernova Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1996810/000199681026000162/gevpressrelease3q26.htm) and [Form 10-Q, p. 28](https://www.sec.gov/Archives/edgar/data/1996810/000199681026000163/gev3q2026form10-q.pdf). Cummins Power Generation sales increased to $1.557 billion from $1.280 billion, citing data-center demand. [Cummins Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/26172/000002617226000035/cmi2026q38-kex99.htm). Demand therefore is not unique to Caterpillar, and competitors are also committing capacity.

### The machine cycle can diverge from power

Construction Industries reported seven consecutive quarters of sales-to-users growth, Q3 sales-to-users growth of 20%, North American growth of 27%, strong dealer rental revenue, and “exceptionally strong” loading of major-project fleets. Resource Industries had high fleet utilization, elevated fleet age, three strong order quarters, and supportive copper, gold, and oil-sands activity. [Caterpillar Q3 transcript, pp. 2–7 and 20–24](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf).

Caterpillar is also committing $1 billion to a new North Carolina plant for compact track loaders and telehandlers. [Caterpillar compact-manufacturing announcement, September 30, 2026](https://www.caterpillar.com/en/news/corporate-press-releases/h/caterpillar-to-invest-one-billion-in-north-carolina-to-expand-cat-compact-manufacturing-capacity.html).

Contrary evidence is significant:

- U.S. September construction spending was down 2.7% year over year, including a sharp residential decline, while nonresidential categories were stronger. [U.S. Census Bureau, September 2026 construction report, Table 1](https://www.census.gov/construction/c30/pdf/release.pdf?source=learn).
- Caterpillar expected dealers to reduce inventories by approximately $1.6 billion during Q4, yet expected year-end dealer inventory to remain about $700 million above the prior year.
- Major-project fleet loading and rental demand can pull equipment into the channel ahead of final utilization.
- In 2025 Caterpillar recorded a $497 million revenue reduction for new merchandising discounts on machines previously sold but still held in dealer inventory. [Caterpillar 2025 Form 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm).

These facts support a distinct machine-cycle reset even if power orders convert; they do not justify treating a general recession as its own outcome.

### Aftermarket capture is valuable but not legally assured

Caterpillar distributes through approximately 150 independent, nonexclusive dealers. Its dealer agreements generally may be terminated on 90 days’ notice. [Caterpillar 2025 Form 10-K, Item 1, pp. 5–6](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm). Caterpillar’s connected fleet exceeds 1.6 million assets, and management targets $30 billion of services revenue in 2030, versus approximately $24 billion in 2025. The company does not disclose service operating profit, CVA renewal rates, price realization, or the proportion of connected-machine data that converts into Caterpillar parts and labor.

The EU Data Act has applied since September 12, 2025. It gives users rights to access data generated by connected products and to direct data to third parties, explicitly including industrial machinery and maintenance or repair use cases. [European Union, Regulation 2023/2854, recitals 14–15 and Articles 1, 3 and 4](https://eur-lex.europa.eu/legal-content/EN/TXT/?qid=1748958431596&uri=CELEX%3A32023R2854). In adjacent agricultural equipment, the FTC and states reached a 2026 Deere settlement intended to improve independent access to repair tools. [FTC, “FTC, States Secure Settlement with Deere,” July 8, 2026](https://www.ftc.gov/news-events/news/press-releases/2026/07/ftc-states-secure-settlement-deere-company-advancing-farmers-right-repair).

These developments do not prove Caterpillar service erosion. They support a low-probability structural outcome in which data portability, repair access, pricing pressure, or dealer disintermediation reduce lifetime installed-base economics across otherwise healthy equipment markets.

### Cat Financial is healthy but creates a distinct financing tail

At September 2026 Cat Financial had:

- Past dues of 1.31%, the lowest reported level since 1998.
- A $332 million allowance for credit losses, 0.91% of finance receivables.
- $28 million of nine-month net credit losses.
- $35.971 billion of finance receivables and $36.077 billion of borrowings, including $4.717 billion of commercial paper.
- $11.5 billion of bank facilities, of which $8.63 billion was allocated to Cat Financial, with no facility borrowing.
- Actual covenant measures of 21.55% net worth versus a 9% minimum, 1.53 times interest coverage versus 1.15 times, and 8.01 times six-month leverage versus a 10 times maximum.

These are sourced facts from [Cat Financial Q3 2026 Form 10-Q, liquidity and covenant discussion, pp. 29–30](https://www.sec.gov/Archives/edgar/data/764764/000076476426000030/cfsc-20260930.htm) and its [Q3 earnings release](https://www.caterpillar.com/en/news/corporate-press-releases/h/3q26-results-cat-financial.html).

A simultaneous wholesale-funding closure and credit-loss shock would therefore transmit differently from ordinary operating weakness: net borrowing could reverse, Caterpillar might have to inject capital, assets could be sold, and shareholder distributions could stop. The low assigned probability reflects present liquidity and credit performance plus historical resilience: in 2009 Cat Financial’s past dues reached 5.54% and write-offs $253 million, or 1.03% of the portfolio, but it continued issuing debt, met maturities, and ended with approximately $2.5 billion of cash. [Caterpillar 2009 Form 10-K, Cat Financial credit and liquidity notes](https://www.sec.gov/Archives/edgar/data/18230/000001823010000092/form10k_2009.pdf).

## Candidate screening and outcome boundaries

The following candidate treatment prevents generic bull/base/bear cases and overlapping tails:

- **AI demand, equipment-capacity execution, and eventual power-service revenue were merged.** They are successive conditions in one power-conversion mechanism, not separate independent outcomes.
- **Broad construction and mining expansion remains separate.** It requires different customers, utilization signals, dealer behavior, commodity economics, and compact/mining capacity than power generation.
- **A machine-cycle reset remains separate from power-capacity overhang.** The former assumes P&E commitments largely convert while construction, rental, dealer, or mining demand contracts. The latter requires project delays or cancellations after Caterpillar has committed capacity.
- **Aftermarket erosion remains separate.** It can occur despite satisfactory original-equipment demand and is resolved by service capture, data access, repair competition, renewal, and price realization rather than equipment deliveries alone.
- **Funding break remains separate.** Its defining conditions are wholesale-market access, credit losses, covenant or support pressure, capital injection, restructuring, or default—not low operating profit by itself.
- **Tariffs are a condition, not an outcome.** Caterpillar expected approximately $2.2 billion of 2026 tariff cost before the $520 million IEEPA refund and guided adjusted operating margin toward the bottom of its target range. Tariffs affect price/cost inside O1–O5 but do not create a distinct business mechanism.
- **Texas permitting, a general recession, cyber events, geopolitical disruption, and commodity prices are cross-cutting conditions.** They alter the severity or timing of the retained outcomes.
- **Recent acquisitions and leadership changes were rejected as standalone outcomes.** Caterpillar acquired the 37-location Fabick dealership, but disclosed no purchase price or quantified earnings effect. [Caterpillar Fabick announcement, November 2, 2026](https://www.caterpillar.com/content/caterpillarDotCom/en/news/corporate-press-releases/h/caterpillar-inc-acquires-fabick-cat-dealership.html). The RPMGlobal acquisition and Resource Industries leadership succession likewise lack evidence of an enterprise-scale causal mechanism.
- **A liquidation-only seventh case was not added.** Any financing-driven restructuring, default, or capital impairment belongs in O6; its recovery mechanics belong in the model stage.

The outcomes are applied hierarchically:

1. A Cat Financial covenant, support, restructuring, or default event is O6 regardless of concurrent operating conditions.
2. Absent O6, structural loss of service and distribution capture is O5.
3. Absent O5–O6, material power-project cancellation or delay after capacity is installed is O4.
4. If power converts and Construction Industries and Resource Industries both enter durable replacement/buildout cycles, the result is O2.
5. If power converts but the machine/dealer/rental cycle resets, the result is O3.
6. The remaining path—power conversion with mixed or normal machine conditions—is O1.

“Early” owner-cash margin below means forecast years 1–4; “mature” means years 5–10. Every range is a judgment for the model stage, not management guidance.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **Power-led expansion** | P&E backlog and frame agreements substantially convert; reciprocating and turbine capacity ramps near schedule; primary-power service revenue builds gradually. CI and RI follow mixed rather than synchronized cycles. Revenue initially absorbs 4–5% MP&E capex, inventory, and commissioning costs. **Owner-cash margin: 11–14% early, 13–16% mature.** Cat Financial receivable growth is funded with matched net borrowing; MP&E does not take on a permanent leverage increase. | **36%** | **Judgment.** Support: actual Q3 Power Generation sales-to-users +75%; $78 billion backlog with 58% expected within twelve months; customer and hyperscaler commitments; capacity fungibility; long-lived service opportunity. Contrary evidence: exceptionally long order horizon; undisclosed counterparty and deposit mix; staged and terminable customer arrangements; permitting risk; competing capacity; execution and tariff pressure. | By **2028–2030**: actual large-engine and turbine output versus planned capacity; delivered and canceled backlog; customer project energization; P&E margins; prime-power installed fleet; services revenue and agreement attachment. |
| **O2** | **Synchronized buildout** | Power capacity converts while construction rental, infrastructure, compact equipment, mining replacement, rebuilds, and autonomy all expand. Inventory and receivable investment make early owner cash lag earnings; utilization and services later improve cash conversion. **Owner-cash margin: 10–14% early, 14–17% mature.** Cat Financial expands originations with matched term and wholesale funding; no permanent increase in MP&E leverage. | **20%** | **Judgment.** Support: four sequential backlog increases across all primary segments; CI sales-to-users +20% and seven consecutive growth quarters; high RI utilization and fleet age; three strong RI order quarters; favorable copper, gold, and oil-sands activity; $1 billion compact-equipment plant. Contrary evidence: weak residential construction, exceptional rental-fleet loading that may be pull-forward, dealer inventory remaining above the prior year, RI ramp costs, and historical machinery cyclicality. | By **2027–2030**: CI retail sales and rental utilization after current fleet loading; dealer inventory and used values; compact-plant utilization; mining deliveries and rebuild activity; fleet age and autonomous-system adoption; segment margins after ramp costs. |
| **O3** | **Machine-cycle reset** | P&E commitments largely convert, but dealer, rental, residential/nonresidential construction, or mining equipment demand contracts. Pricing and utilization fall while dealer inventories and finance receivables shrink. Working-capital release partly cushions lower earnings. **Owner-cash margin: 6–10% early, 10–13% mature.** Cat Financial reduces originations and matched borrowing without a funding crisis; no equity raise is required. | **25%** | **Judgment.** Support: U.S. construction spending down 2.7% year over year; expected $1.6 billion Q4 dealer inventory reduction; unusually strong rental and major-project loading; 2025 dealer merchandising discount on previously sold inventory; historically cyclical CI/RI demand. Contrary evidence: current retail growth, project backlog, remaining U.S. infrastructure spending, elevated mining-fleet age, strong commodity economics, and rebuild demand. | Primarily by **2027–2028**: dealer inventory turns, rental utilization and disposals, used-equipment values, CI/RI sales-to-users, order cancellations, finance originations, past dues, and segment pricing versus cost. |
| **O4** | **Capacity overhang** | Data-center or other power projects are delayed, resized, canceled, or fail to secure permits/financing after Caterpillar has installed substantial capacity. Customer advances and cancellation recoveries offset only part of underutilization, restructuring, discounting, or asset redeployment. CI and RI cannot absorb the gap. **Owner-cash margin: 1–7% early, 8–11% mature.** Uncommitted MP&E capex is curtailed; Cat Financial debt scales with receivables. This path assumes no Cat Financial default. | **13%** | **Judgment.** Support: capacity nearly triples; order horizon extends to 2029–2030; Caterpillar does not disclose customer concentration or deposit coverage; customer frameworks contain staged funding and termination provisions; Texas permit pause; SoftBank’s sector procurement revision despite non-refundable advances. Contrary evidence: 58% of backlog is expected within twelve months; management describes line of sight and slot reallocation; customer deposits and cost reimbursement provide some protection; actual cloud capital spending is large; engines and turbines can serve oil and gas, marine, mining, and industrial markets. | By **2027–2030**: frame agreements becoming funded purchase orders; backlog aging and cancellations; Texas and other permits; customer energization; installed-capacity utilization; price concessions; slot redeployment; restructuring, impairment, or idle-capacity disclosure. |
| **O5** | **Aftermarket erosion** | Equipment demand may remain adequate, but regulation, data portability, independent repair, dealer disintermediation, or price competition structurally reduce Caterpillar’s capture of parts, maintenance, digital, and lifecycle revenue. Prime-power installations therefore generate less lifetime service value than expected. **Owner-cash margin: 8–11% early, 7–10% mature.** Capex and finance borrowing track a smaller service and receivable base; no financing crisis is assumed. | **5%** | **Judgment.** Support: EU Data Act rights for connected-product users and third parties; adjacent U.S. right-to-repair enforcement; nonexclusive, terminable dealer agreements; absent disclosure of service margin, agreement retention, or data-driven conversion. Contrary evidence: extensive installed network, CVAs and service guarantees, high-hours prime-power use, proprietary machine integration, 1.6-million-plus connected fleet, and demonstrated customer reliance on parts availability and uptime. | By **2027–2030**: services revenue against the $30 billion target; service-price realization; CVA and long-term-service attachment/renewal if disclosed; independent repair and parts share; EU data-access implementation; dealer economics and any service-margin disclosure. |
| **O6** | **Funding break** | A deep equipment downturn combines with sharply higher Cat Financial losses and impaired commercial-paper or term-debt access. Net borrowing reverses into debt repayment; Caterpillar injects capital or support, sells assets, suspends distributions, or restructures obligations. **Owner-cash margin: negative 8% to 0% early, 4–8% after restructuring.** No buybacks or dividends are assumed during the stress phase; financing is obtained only through liquidity facilities, parent support, secured or government-backed funding, asset sales, or restructuring. | **1%** | **Judgment.** Support: a roughly $36 billion borrowing base, commercial-paper dependence, leverage and coverage covenants, and maturity concentration make finance-company distress a mechanism distinct from operating weakness. Contrary evidence dominates: 1.31% past dues, 0.91% allowance, minimal current losses, unused facilities, covenant compliance, parent support, investment-grade funding, and demonstrated ability to fund through 2009. | Quarterly through **2027–2030**: Cat Financial past dues, write-offs, allowance coverage, commercial-paper access, debt spreads and maturities, unused bank capacity, leverage and interest-coverage covenants, parent capital injections, support-agreement use, or restructuring/default. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| AI and cloud infrastructure demand | Analysts, call Q&A, news, CAT management | Caterpillar Q3 transcript pp. 1–4 and 16–24; Meta, Amazon, Microsoft and Alphabet Q3 2026 filings’ capex and commitment disclosures | **Drives O1; conditions O2 and O4.** Actual customer spending and Caterpillar sales validate demand, but demand alone does not establish project completion or Caterpillar order conversion. |
| Backlog duration, customer mix and enforceability | Analyst call Q&A and management | Caterpillar Q3 transcript pp. 16–24; 2025 10-K Item 1 backlog definition; Atlas Q3 10-Q “Purchase Commitments”; ProPetro Caterpillar framework filing | **Drives O4; conditions O1.** Caterpillar calls backlog firm and has near-term conversion, but does not disclose concentration, deposits or cancellation protection; customer agreements show both meaningful obligations and staged or terminable elements. |
| Revised sector procurement plans | News and customer announcements | SoftBank FY2026 Q2 consolidated report, p. 73 | **Conditions O4.** Confirms that a heavily funded AI power-equipment program can be revised at substantial cost. It is not Caterpillar-specific and therefore does not itself prove O4. |
| Texas data-center permits and infrastructure limits | News, government announcement | Texas Governor directives of August 3 and September 21, 2026; TCEQ October 19 response | **Conditions O4.** Project permitting, grid and water constraints can delay conversion. Rejected as a separate outcome because the effect is project-specific and cross-cutting. |
| Engine and turbine capacity ramp | Management targets and analyst questions | Caterpillar Q1 2026 deck p. 6; Power & Energy presentation pp. 12–18; CONEXPO transcript pp. 8–10 | **Conditions O1 and O2; drives the severity of O4.** Capacity is necessary for delivery but creates fixed-cost and utilization exposure if orders move. |
| Prime-power service monetization | Management and analyst questions | Caterpillar Power & Energy presentation pp. 9–16; CONEXPO transcript pp. 6–8; 2025 investor-day transcript | **Conditions O1 and O2; its structural failure can drive O5.** Higher utilization creates a credible service opportunity, but realized margins, attachment and retention remain undisclosed. |
| Rival capacity and slot additions | Analyst questions and trade discussion | GE Vernova Q3 release and Form 10-Q p. 28; Cummins Q3 release | **Conditions O1 and O4.** Rival filings validate demand but also show that Caterpillar does not possess uncontested capacity or pricing. Rejected as a separate outcome. |
| Broad construction and mining replacement | Management and call Q&A | Caterpillar Q3 transcript pp. 2–7 and 20–24; $1 billion North Carolina compact-plant announcement | **Drives O2.** Requires distinct CI/RI utilization, dealer, fleet-age and commodity mechanisms beyond the power cycle. |
| Dealer inventory, rental loading and construction weakness | Analyst call Q&A, government data and management | Caterpillar Q3 transcript; Caterpillar 2025 10-K Note 2; U.S. Census September 2026 construction report, Table 1 | **Drives O3; conditions O2.** Channel loading and weak end-market data can produce a machine downturn even while P&E converts. |
| Tariffs and price/cost recovery | Management guidance and call Q&A | Caterpillar Q3 transcript pp. 14–15; Q3 earnings release | **Conditions O1–O5; rejected as a standalone outcome.** The approximately $2.2 billion gross tariff cost and $520 million refund affect margins and timing but do not define a distinct business mechanism. |
| Connected-product data and right to repair | Regulatory announcements and practitioner discussion | EU Regulation 2023/2854, recitals 14–15 and Articles 1, 3 and 4; FTC Deere settlement, July 8, 2026 | **Drives O5.** The rules create a present access mechanism that could reduce service capture, though no primary evidence yet shows material Caterpillar erosion. |
| Cat Financial credit and wholesale funding | Filings and analyst questions | Cat Financial Q3 2026 10-Q pp. 29–30; Cat Financial Q3 release; Caterpillar 2009 10-K credit and liquidity notes | **Drives O6.** Financing distress is distinct from operating impairment, but current credit, liquidity and historical evidence support only a small probability. |
| Fabick dealership and RPMGlobal acquisitions | Company announcements and management | Caterpillar Fabick announcement; Caterpillar transaction disclosures | **Rejected as standalone; conditions O2/O5.** They may extend distribution, autonomy or service capability, but disclosed evidence does not establish an enterprise-scale mechanism or quantify Fabick’s purchase price and earnings effect. |
| Resource Industries leadership transition | Company announcement | Caterpillar management-transition announcement of October 15, 2026 | **Rejected.** No primary evidence links the succession to a different operating mechanism; execution will instead be observed within O2 or O3. |