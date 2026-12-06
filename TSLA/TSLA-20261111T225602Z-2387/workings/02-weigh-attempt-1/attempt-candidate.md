# TSLA — Weigh

**Valuation date:** November 11, 2026  
**Security:** Tesla, Inc. common stock, ticker TSLA, Nasdaq Global Select Market.

## Conclusion

Seven mutually exclusive ten-year outcomes survive investigation:

- SpaceX combination: **15%**
- Autonomy network: **23%**
- Robot labor: **5%**
- Vehicle revival: **17%**
- Energy engine: **25%**
- Commodity squeeze: **12%**
- Funding rupture: **3%**

The probabilities are unconditional judgments based only on primary evidence and total exactly **1.000000000**. Analyst estimates, ratings, price targets, consensus, Tesla’s market quotation and reverse-DCF reasoning were excluded.

The outcome ordering prevents overlapping tails:

1. O1 applies if a SpaceX combination closes before Tesla restructures.
2. Otherwise O7 applies if default or restructuring occurs during the forecast.
3. If Tesla remains standalone and solvent, O2–O6 identify the business mechanism that becomes the durable owner-cash engine. O3 requires autonomy not to become that engine; O4–O6 require neither autonomy nor Optimus to do so.

## Correction to the research stage

**The earlier earnings-normalization figure was wrong.** Tesla released **$6.54 billion** of deferred-tax-asset valuation allowance in 2023, but only **$5.93 billion benefited 2023 net income**. The proper normalized owner-cash calculation subtracts $5.93 billion, not $6.54 billion. Tesla’s 2023 Form 10-K states both amounts separately in MD&A and Note 14. [Tesla, 2023 Form 10-K, pp. 33 and 84](https://www.sec.gov/Archives/edgar/data/1318605/000162828024002390/tsla-20231231.htm).

Consequently, normalized 2023 owner cash is:

\[
(14{,}997-5{,}930)+4{,}667-8{,}899-2{,}248+2{,}580
=\$5{,}167\text{ million}
\]

or **5.34% of revenue**, not the earlier implied $4.557 billion and 4.71%.

## Starting economics and owner cash

All amounts below are USD millions. Owner cash follows the policy bridge:

\[
\text{normalized common NI}+\text{D\&A}-\text{capex}-\text{WC investment}
-\text{other reinvestment}+\text{net borrowing}
\]

SBC remains expensed and is not added back. Historical net borrowing is included, so the margins are not measures of unlevered operating performance.

| Period | Common NI | D&A and impairment | Capex | WC investment | Net borrowing | Owner cash | Owner-cash margin | Classification |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| 2023 reported | 14,997 | 4,667 | 8,899 | 2,248 | 2,580 | 11,097 | 11.47% | Filing facts and derived amount; distorted by tax benefit |
| 2023 normalized | 9,067 | 4,667 | 8,899 | 2,248 | 2,580 | 5,167 | 5.34% | Derived; removes $5,930 tax benefit |
| 2024 | 7,091 | 5,368 | 11,342 | (81) | 3,244 | 4,442 | 4.55% | Filing facts and derived amount |
| 2025 | 3,794 | 6,148 | 8,527 | (642) | 40 | 2,097 | 2.21% | Filing facts and derived amount |
| TTM September 2026 | 3,218 | 6,704 | 15,407 | (4,154) | 1,486 | 155 | 0.15% | Filing facts and derived, unnormalized amount |

Sources are Tesla’s consolidated statements of cash flows in the [2025 Form 10-K, pp. 42 and 53](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm) and [Q3 2026 Form 10-Q, pp. 8 and 39](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

The TTM reproduction is:

\[
3{,}218+6{,}704-15{,}407-(-4{,}154)+1{,}486=\$155
\]

The $2.002 billion 2026 SpaceX investment is excluded from this operating benchmark because the acquired SpaceX interest is treated separately as a non-operating asset. Future purchases would be other reinvestment; the model must not deduct them and separately add the same acquired asset twice.

The calculations, probability test and explicit outcome-margin mixes are reproduced in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261111T225602Z-2387/workings/02-weigh-outcomes.ps1), SHA-256 `460D2FFE915D7DDD6ACE1B15D58E5D707150158C1CF59DDD3BA42C9332F82205`.

## Candidate investigation

### Automotive and supervised software

Evidence supporting recovery:

- Q3 2026 deliveries were 486,532 and inventory was 11 days; Tesla reported its largest passenger-vehicle backlog in four years. Active paid FSD subscriptions reached 1.74 million, up 67% year over year, and management reported FSD attach above 75% on new North American deliveries. FSD remains explicitly **supervised**. [Tesla, Q3 2026 Update, pp. 3 and 5](https://ir.tesla.com/_flysystem/s3/sec/000162828026066738/tsla-20261021-gen.pdf).
- Management stated a goal of approximately five million annual vehicles by 2030, supported by increased battery and product capacity. That is a management target, not an adopted forecast. [Tesla, Q3 2026 Q&A webcast](https://ir.tesla.com/webcast-2026-10-21); [Quartr transcript, opening remarks and factory Q&A](https://stockanalysis.com/stocks/tsla/transcripts/712902-q3-2026/).

Contrary evidence:

- TTM deliveries remained approximately 1.73 million, below 2023’s 1.809 million. The research-stage automotive-sales proxy shows gross profit per cash delivery falling from $13,908 in 2022 to $5,992 in 2025.
- Global demand is growing, but the same market is attracting low-cost supply: the IEA reports that China produced nearly 75% of the world’s electric cars in 2025, Chinese EV exports doubled, and tight domestic margins pushed manufacturers abroad. The Model Y and Model 3 nevertheless remained the two largest individual BEV models, together representing about 11.6% of global BEV sales. [IEA, *Global EV Outlook 2026*, Executive summary and Manufacturing and trade](https://www.iea.org/reports/global-ev-outlook-2026/executive-summary).

This supports separate **Vehicle revival** and **Commodity squeeze** outcomes rather than assuming either continuation or collapse.

### Autonomous fleet

Supporting evidence:

- Tesla’s fixed-period Robotaxi safety report records approximately **3.1 million autonomous miles through October 18, 2026**, including 862,000 after dark and 113,000 during hours with rain, with no Robotaxi-first-contact injury, airbag deployment or pedestrian/cyclist collision reported. These are company-reported results under Tesla’s stated methodology, not independently audited economics. [Tesla, *Robotaxi Safety Report*, Safety Results and Methodology](https://www.tesla.com/robotaxi/safety).
- Q3 unsupervised miles increased eightfold quarter over quarter. Cybercab production had begun with more than 125,000 units of installed annual capacity, though installed capacity is not the current production rate. [Tesla, Q3 2026 Update, pp. 3 and 6](https://ir.tesla.com/_flysystem/s3/sec/000162828026066738/tsla-20261021-gen.pdf).
- Management expects some customer Model Ys to enter geofenced Robotaxi fleets around Q2 2027 and says Cybercab will mainly be a Tesla-owned transport service. These remain forward statements. [Tesla Q3 call, FSD-unsupervised and Cybercab-ownership Q&A](https://stockanalysis.com/stocks/tsla/transcripts/712902-q3-2026/).

Contrary evidence:

- Tesla’s CFO said Robotaxi was **not yet** at the stated $0.30-per-mile cost objective. Management also acknowledged remaining software limitations, operating-hour and road-speed restrictions, cleaning and fleet-management expense, and regulatory approvals. [Tesla Q3 call, Robotaxi unit-economics and analyst Q&A](https://stockanalysis.com/stocks/tsla/transcripts/712902-q3-2026/).
- Waymo reported more than **270 million fully autonomous miles through June 2026**, providing evidence that commercial autonomy is possible but also that Tesla enters against a much larger independently operated autonomous-mile base. [Waymo, September 24, 2026 safety update](https://waymo.com/blog/).
- As of November 5, California listed Tesla Robotaxi only among companies permitted to test with a safety driver—not among driverless-test or deployment permit holders. California’s new rules require sequential safety-driver and driverless testing, 50,000 light-duty miles at each phase, and a safety case. [California DMV, *Autonomous Vehicle Permit Holders*](https://qr.dmv.ca.gov/portal/vehicle-industry-services/autonomous-vehicles/autonomous-vehicle-testing-permit-holders/); [California DMV, April 28, 2026 regulations announcement](https://www.dmv.ca.gov/portal/news-and-media/new-autonomous-vehicle-regulations-strengthen-oversight-and-enforcement-authorize-trucks-and-transit/).
- NHTSA continues investigating FSD traffic-law violations and degraded-visibility performance, while a separate audit questions Cybercab’s self-certification without traditional controls. [NHTSA PE25-012](https://static.nhtsa.gov/odi/inv/2025/INOA-PE25012-19171.pdf), pp. 1–3; [NHTSA EA26-002](https://static.nhtsa.gov/odi/inv/2026/INOA-EA26002-10023.pdf), pp. 1–4; [NHTSA Cybercab audit, September 4, 2026](https://www.nhtsa.gov/press-releases/investigation-tesla-cybercab-self-certification).

The evidence supports a material autonomy outcome, but not certainty or management’s timing.

### Optimus and robot labor

Supporting evidence:

- Tesla says its Fremont line began producing its first “production-quality” Optimus units. Fremont remained in early ramp and Texas under construction; no installed capacity was disclosed. [Tesla, Q3 2026 Update, p. 6](https://ir.tesla.com/_flysystem/s3/sec/000162828026066738/tsla-20261021-gen.pdf).
- External industrial evidence establishes that humanoid robots can perform repeatable manufacturing tasks: BMW reported that Figure 02 worked about 1,250 hours and handled more than 90,000 components while supporting production of 30,000 vehicles. [BMW Group, *Leipzig debut: BMW Group introduces humanoid robots*, “Test run in Spartanburg”](https://www.bmwgroup.com/en/news/general/2026/humanoid-robot-in-leipzig.html).

Contrary evidence:

- Tesla has disclosed no Optimus external customer revenue, orders, utilization, uptime, service cost or realized unit cost.
- Management said design iteration continues, particularly for the hand, actuators, reliability and onboard intelligence, and that reaching one million annualized units could take at least a year or longer. [Tesla Q3 call, Optimus scaling and Deutsche Bank Q&A](https://earningscalls.dev/transcripts/tesla-inc_tsla_earnings_call_transcript_2026-10-21).
- BMW’s evidence also demonstrates competing systems and customer ability to select rival suppliers.

Robot labor remains a distinct outcome because physical production has begun, but its low probability reflects the absence of customer economics.

### Energy storage

Supporting evidence:

- TTM energy revenue was $12.265 billion. In the first nine months of 2026, revenue was $8.428 billion and gross profit $2.546 billion, a derived **30.21% gross margin**. [Tesla Q3 2026 Form 10-Q, Note 14, p. 28](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).
- Tesla reported its highest energy order rate and backlog, while Texas Megapack production began with planned annual capacity of 50 GWh in addition to 40 GWh in California and 20 GWh in Shanghai. Backlog size and conversion timing were not disclosed. [Tesla, Q3 2026 Update, pp. 3 and 6](https://ir.tesla.com/_flysystem/s3/sec/000162828026066738/tsla-20261021-gen.pdf).
- U.S. developers planned to add 24 GW of utility-scale battery storage in 2026, up from 15 GW in 2025. The IEA expects data-center electricity demand to roughly double between 2025 and 2030, although infrastructure bottlenecks and AI economics make the path uncertain. [EIA, *New U.S. electric generating capacity expected to reach a record high in 2026*](https://www.eia.gov/todayinenergy/detail.php?id=67205); [IEA, *Key Questions on Energy and AI*, Executive summary](https://www.iea.org/reports/key-questions-on-energy-and-ai/executive-summary).

Contrary evidence:

- The 2026 energy margin benefited from a $447 million net tariff refund, so it is not a clean run-rate margin.
- Tesla’s 10-Q says the current tariff regime has a relatively larger impact on energy than automotive. Inventory rose to $4.448 billion from $2.714 billion at year-end 2025. [Tesla Q3 2026 Form 10-Q, pp. 29–32](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).
- Battery cells and active materials remain concentrated in China, while intense competition is depressing upstream margins. [IEA, *Global EV Outlook 2026 — Electric vehicle batteries*](https://www.iea.org/reports/global-ev-outlook-2026/electric-vehicle-batteries).

Energy has the best demonstrated non-automotive revenue, margin and capacity evidence, supporting the largest standalone probability.

### Capital intensity, liquidity and SpaceX

- Tesla expects 2026 capex above $20 billion. Nine-month capex was $13.014 billion, versus $6.134 billion a year earlier, as Tesla funded compute, factories, fleet assets, semiconductor, solar and robotics projects. [Tesla Q3 2026 Form 10-Q, pp. 30 and 32](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).
- Management said Terafab could require tens of billions of dollars through early 2028 and more than $100 billion long term, while the Tesla/SpaceX funding split remained unresolved. This is a management estimate from the call, not contractual capex. [Tesla Q3 call, Deutsche Bank Terafab Q&A](https://earningscalls.dev/transcripts/tesla-inc_tsla_earnings_call_transcript_2026-10-21).
- Tesla had $45.447 billion of cash and short-term investments at September 30. After excluding $231 million of insurance-related restricted investments and the research-stage $10 billion minimum operating-cash judgment, excess cash was $35.216 billion.
- In September Tesla entered $30 billion of undrawn facilities: a $20 billion delayed-draw term facility, an $8 billion five-year revolver and a $2 billion 364-day revolver. The term commitment steps down after 12 and 15 months and expires undrawn after 18 months; the agreements require at least $5 billion of consolidated liquidity. [Tesla September 29, 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1318605/000162828026063820/tsla-20260929.htm).
- Gross liquidity above the minimum, including the facilities, is a derived **$65.216 billion**. This is not permanent cash: availability, covenants, interest and term expiry matter.
- The board has formed a disinterested special committee to explore deeper ties with SpaceX, expressly including a business combination. Tesla says there is no assurance of a transaction, which would require the committee’s recommendation and potentially shareholder approval. [Tesla Q3 2026 Form 10-Q, Other Information, p. 41](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).
- The relationship is already economic: Tesla invested $2.002 billion for a less-than-1% SpaceX interest; its September fair value was $2.865 billion. Tesla recognized $626 million of nine-month Megapack revenue from SpaceX, with $648 million of related deferred revenue. [Tesla Q3 2026 Form 10-Q, Notes 2 and 13](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

The liquidity evidence makes near-term restructuring unlikely, but TTM owner cash of only $155 million and the proposed investment scale require a separate funding-failure tail.

## Candidate disposition

| Candidate | Disposition | Reason |
|---|---|---|
| SpaceX transaction | Retained as O1 | A formal special committee and existing commercial/equity ties establish a present mechanism. It cannot be folded into standalone outcomes because TSLA holders’ claim and financing would change. |
| Autonomous fleet | Retained as O2 | Commercial unsupervised miles, Cybercab production and paid rides exist; technology, permits and economics remain unresolved. |
| Optimus commercialization | Retained as O3 | Production-quality units and a line exist, while customer revenue and unit economics do not. |
| Vehicle/software recovery | Retained as O4 | FSD subscription growth, backlog and capacity support a recovery mechanism that does not require unsupervised autonomy. |
| Energy-led business | Retained as O5 | Revenue, gross profit, deployments, backlog and installed factories are already material. |
| Commodity hardware | Retained as O6 | Declining vehicle unit economics and global low-cost competition support a solvent but low-return path. |
| Default/restructuring | Retained separately as O7 | Required to keep financing failure distinct from operating underperformance. |
| Macro, tariffs, recession, China trade restrictions, cyber event | Conditions inside O2–O7 | They affect several mechanisms and would produce overlapping tails if treated as standalone outcomes. |
| Cybertruck discontinuation | Condition inside O4/O6 | News reports raised it, but no company announcement or SEC filing confirmed it by the valuation date; Q3 materials still listed more than 125,000 units of capacity in production. |
| Generic “AI succeeds/fails” | Rejected | It obscures three separate mechanisms—autonomy, robot labor and supervised software—and would not produce an observable business outcome. |

## Outcome economics

The margins below are **judgments for settled years 8–10**, not company guidance or DCF schedules. They use the required owner-cash bridge after interest, minority claims and SBC expense. The mix arithmetic is derived from explicitly disclosed judgment inputs:

| Outcome | Low calculation | High calculation | Settled owner-cash margin |
|---|---|---|---:|
| O2 Autonomy network | 70% legacy businesses at 5% + 30% autonomy at 30% | 60% legacy at 8% + 40% autonomy at 33% | 12.5%–18.0% |
| O3 Robot labor | 80% legacy at 5% + 20% robotics at 20% | 70% legacy at 8% + 30% robotics at 28% | 8.0%–14.0% |
| O4 Vehicle revival | Manufacturer and supervised-software judgment | Same mechanism with stronger utilization and mix | 5.0%–8.0% |
| O5 Energy engine | 70% core at 3% + 30% energy at 10% | 60% core at 5% + 40% energy at 15% | 5.1%–9.0% |
| O6 Commodity squeeze | Capex and pricing consume nearly all earnings | Some maintenance-capex efficiency remains | 0.0%–2.0% after negative transition years |

The autonomy and robotics component margins are not observed Tesla margins. They are judgments conditional on those businesses becoming material, incorporating continuing fleet, compute, service and manufacturing reinvestment. Missing segment revenue, utilization and cost disclosures prevent a tighter range.

Financing assumptions:

- **O1:** Not determinable without transaction terms, exchange ratio and combined financial statements. The existing SpaceX investment must be eliminated or exchanged once, not separately added again.
- **O2:** Positive net borrowing during fleet, compute and Cybercab buildout; by settled years, operating cash finances maintenance and net borrowing moves toward zero or repayment.
- **O3:** Positive net borrowing during production-line, component and compute buildout; approximately neutral after commercial scale.
- **O4:** Existing cash and operating cash fund product and capacity work; settled net borrowing approximately zero.
- **O5:** Working capital and factory expansion initially use cash and asset-backed financing; settled net borrowing approximately zero.
- **O6:** Discretionary growth capex is cut toward maintenance; no financing expansion beyond ordinary product-backed debt.
- **O7:** Facilities are drawn and additional equity or debt is sought, but cash deficits, covenant pressure or market access cause a default or restructuring. Owner cash remains negative before restructuring; post-reorganization economics are not set here.

## Probability judgments

The judgments are deliberately not empirical frequencies.

- **O1, 15%:** A disinterested committee, a $2 billion equity relationship, Megapack contracts and shared Terafab work make the mechanism more than speculation. Against that, there are no terms, exchange ratio, recommendation or shareholder approval, and Tesla expressly says consummation is not assured.
- **O2, 23%:** Tesla has commercial autonomous miles, production hardware, paid rides, a large supervised-data corpus and expanding fleet operations. The probability remains below one-quarter because current miles are small beside Waymo, Tesla has not disclosed profit or fleet-level cost, California permission is absent, and multiple federal reviews remain open.
- **O3, 5%:** Physical production and external industrial validation support a real branch. The low probability reflects unfinished hardware, no disclosed customer economics and credible rival systems.
- **O4, 17%:** Paid FSD growth, backlog, factory capacity and battery work support recovery without full autonomy. Falling historical deliveries and unit gross profit, a concentrated lineup and Chinese competition weigh against it.
- **O5, 25%:** Energy has the strongest currently demonstrated growth mechanism outside vehicles: material revenue, about 30% nine-month gross margin, factories and backlog. Tariff distortion, inventory growth, battery dependence and competition prevent a higher probability.
- **O6, 12%:** Tesla can remain solvent even if autonomy and robotics do not monetize, but vehicle price competition and investment intensity can leave owner returns near zero. Energy and software prevent this from becoming the dominant judgment.
- **O7, 3%:** The TTM owner-cash deficit risk and extraordinary investment program support a non-zero tail. $45.2 billion of accessible cash and investments, $30 billion of facilities, low recourse debt and current covenant compliance keep it small.

Arithmetic:

\[
0.15+0.23+0.05+0.17+0.25+0.12+0.03
=1.000000000
\]

The sum was tested within \(10^{-9}\), without rescaling.

## Limitations that the model stage must preserve

- Robotaxi revenue, paid rides, fleet count, fare per mile, cleaning expense, remote-assistance cost and segment profit are not disclosed.
- Tesla’s Robotaxi safety results are company-reported over a comparatively small mileage base.
- Optimus has no disclosed external revenue, orders, achieved unit cost, uptime or customer productivity.
- Tesla has not quantified energy backlog in dollars or GWh, and 2026 gross profit includes a tariff refund.
- No SpaceX transaction terms or suitable combined financial statements exist. O1 therefore cannot yet be assigned a reliable DCF path.
- The $30 billion facilities are commitments, not permanent cash, and the $20 billion term commitment declines if not drawn.
- The outcome-margin mix shares and component margins are judgments, not sourced facts. They must be revisited if segment disclosures become available.
- No fair value is assigned in this stage.

## Sources and retrieval

All online sources were retrieved **November 11, 2026 at 17:30 CST**. Filing facts are as of their stated reporting dates.

Primary sources used were Tesla’s 2023 and 2025 Forms 10-K; Q3 2026 Form 10-Q, earnings update, webcast and September credit-facility 8-K; Tesla’s Robotaxi safety report; NHTSA investigation records; California DMV permit records and regulations; Waymo operational disclosures; BMW production disclosures; and IEA/EIA industry data.

Outside sources were used only to identify topics. In particular, [AP’s November 6 Cybertruck report](https://apnews.com/article/6938a145d365f8e31b26bb9c45264b24) was not verified by a Tesla filing or announcement and did not become a sourced fact. [Axios’s SpaceX/Tesla report](https://www.axios.com/2026/10/20/spacex-tesla-merger-talks) was verified against Tesla’s 10-Q. Third-party call transcripts were used as locators for Tesla’s official webcast; probabilities do not use analyst views.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | SpaceX combination | Before restructuring, Tesla and SpaceX close a business combination or common-parent transaction and TSLA holders receive a claim on the combined entity. Tesla’s legacy operations continue, but exchange terms, funding and combined owner-cash margin are not determinable. | **15%** | Formal disinterested committee, existing equity ownership, Megapack contracts and joint infrastructure work support the mechanism. No terms, recommendation or approval exist, and Tesla says closing is not assured. | Definitive agreement and exchange ratio; special-committee recommendation; shareholder and regulatory approvals; closing balance sheet and combined audited financials. |
| O2 | Autonomy network | Standalone Tesla scales regulated unsupervised service across multiple major markets using Cybercab and customer vehicles. Fleet/software becomes a material owner-cash engine; settled owner-cash margin **12.5%–18.0%**. Early company-owned fleet and compute capex require net borrowing, which trends toward zero after scale. | **23%** | Commercial unsupervised miles, paid rides, Cybercab production and supervised-data scale support it. Undisclosed profitability, incomplete software scope, California permit absence, open NHTSA matters and Waymo’s larger operating base argue against inevitability. | Driverless/deployment permits; NHTSA investigation outcomes; customer-vehicle activation; independently reconcilable fleet, paid-mile, revenue, cost-per-mile and owner-cash disclosures, principally during 2027–2031. |
| O3 | Robot labor | Autonomy does not become the primary engine, but Optimus achieves repeat external deployments, measurable labor productivity and commercial manufacturing scale. Settled owner-cash margin **8.0%–14.0%**; borrowing funds early lines and component capacity before becoming approximately neutral. | **5%** | Production-quality units and a manufacturing line now exist, and BMW verifies that humanoids can perform useful plant work. Tesla has no disclosed external revenue, finished cost, uptime or orders; critical hardware remains under iteration and competitors are active. | External customer deliveries and repeat orders; achieved cost, uptime, task productivity, service expense and segment revenue disclosures, principally during 2027–2031. |
| O4 | Vehicle revival | Neither autonomy nor Optimus becomes transformative. Affordable products, Semi and supervised FSD differentiation restore factory utilization and vehicle/software cash economics; energy remains important but secondary. Settled owner-cash margin **5.0%–8.0%**, with approximately neutral net borrowing. | **17%** | Paid FSD growth, current backlog, installed capacity and battery work support recovery. The 2023–25 delivery decline, falling gross profit per vehicle, lineup concentration and low-cost competition are strong contrary evidence. | FY2028–2030 deliveries, realized ASP and automotive-sales gross profit per unit, paid FSD retention and revenue, capacity utilization and owner cash. |
| O5 | Energy engine | Autonomy and Optimus remain non-material; automotive stays mature rather than collapsing. Megapack, Powerwall, grid services and data-center storage become the main incremental cash engine. Settled owner-cash margin **5.1%–9.0%**; working-capital and factory borrowing is temporary. | **25%** | Energy already has material revenue, roughly 30% nine-month gross margin, record company-reported orders and multiple operating factories. Tariffs, refund distortion, inventory growth, supplier dependence and intense battery competition limit durability. | Backlog conversion, deployments and utilization at Texas/Shanghai/California; recurring gross profit excluding refunds/credits; customer concentration, working-capital and segment owner-cash disclosure during 2027–2030. |
| O6 | Commodity squeeze | Autonomy and robots do not monetize; supervised software loses pricing power, vehicle differentiation erodes, and energy growth cannot offset pricing and capex pressure. Tesla remains solvent and cuts growth investment toward maintenance. Owner cash is negative during transition and settles at **0.0%–2.0%** of revenue. | **12%** | Historical unit economics and global supply competition support it. Tesla’s liquidity, energy profitability, software subscriptions, charging distribution and capacity make outright failure less likely than low returns. | Sustained automotive unit gross profit, energy gross profit excluding one-offs, capex reductions, factory utilization and owner cash over 2028–2031. |
| O7 | Funding rupture | Before another standalone mechanism produces durable cash, losses and investment consume liquidity; facilities are drawn but covenant, refinancing or market-access pressure causes default, restructuring or a coercive recapitalization. Owner cash is negative before the event; post-restructuring economics remain unset. | **3%** | TTM owner cash is only $155 million against capex above $20 billion and potentially much larger infrastructure plans. Against that, Tesla has $45.2 billion accessible cash/investments, $30 billion facilities, low recourse debt and current covenant compliance. | Facility draws and availability, consolidated liquidity versus the $5 billion covenant, credit amendments, going-concern language, distressed equity issuance, missed payment, restructuring filing or liquidation. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Robotaxi revenue, profit and paid-mile economics | Wolfe analyst and shareholder Q&A | Tesla said Robotaxi would not materially affect the current quarter, expected it to become noticeable in 2027, and acknowledged it had not reached the $0.30-per-mile objective. [Q3 webcast and transcript](https://stockanalysis.com/stocks/tsla/transcripts/712902-q3-2026/) | **Drives O2.** The business exists, but undisclosed utilization, cost and profit keep success probabilistic. |
| Technology versus regulatory bottleneck | Morgan Stanley analyst Q&A | Management acknowledged remaining software, operating-hour, speed, weather and market-approval constraints; California still lists Tesla only for safety-driver testing. [Call transcript](https://earningscalls.dev/transcripts/tesla-inc_tsla_earnings_call_transcript_2026-10-21); [California permits](https://qr.dmv.ca.gov/portal/vehicle-industry-services/autonomous-vehicles/autonomous-vehicle-testing-permit-holders/) | **Conditions O2 and O4.** Regulatory or technical delay is not a separate outcome because it affects both fleet autonomy and supervised-software demand. |
| Autonomous safety and self-certification | Regulators, news and management | Tesla reports 3.1 million autonomous miles with no counted Robotaxi-first-contact injuries through October 18; NHTSA has open FSD traffic, visibility and Cybercab certification matters. [Tesla safety report](https://www.tesla.com/robotaxi/safety); [NHTSA Cybercab audit](https://www.nhtsa.gov/press-releases/investigation-tesla-cybercab-self-certification) | **Conditions O2/O4/O6.** The favorable and unfavorable evidence is retained symmetrically. |
| Customer-owned Robotaxi vehicles | Shareholder Q&A and management | Tesla anticipated initial customer Model Ys in geofenced fleets around Q2 2027, while stating most Cybercabs would remain Tesla-owned. [Q3 call transcript](https://stockanalysis.com/stocks/tsla/transcripts/712902-q3-2026/) | **Conditions O2.** Customer participation would lower Tesla fleet capital needs; failure leaves more capex on Tesla. |
| FSD competition and pricing | RBC and Bank of America analyst Q&A | Tesla reported 1.74 million paid subscriptions and over 75% new-delivery attach in North America, but FSD remains supervised. [Q3 Update, pp. 3 and 5](https://ir.tesla.com/_flysystem/s3/sec/000162828026066738/tsla-20261021-gen.pdf) | **Drives O4; conditions O2/O6.** Paid retention and realized revenue, not management claims of technical leadership, will settle the benefit. |
| Optimus revenue, unit cost and difficult components | Shareholder and Deutsche Bank Q&A | Tesla disclosed early production but no capacity or customer economics; management identified the hand, actuators, durability and onboard intelligence as unfinished areas. [Q3 Update, p. 6](https://ir.tesla.com/_flysystem/s3/sec/000162828026066738/tsla-20261021-gen.pdf); [call transcript](https://earningscalls.dev/transcripts/tesla-inc_tsla_earnings_call_transcript_2026-10-21) | **Drives O3.** Kept despite valuation difficulty because physical production exists; probability absorbs the commercialization uncertainty. |
| Competing humanoid deployments | Trade/news coverage and customer announcements | BMW reports Figure robots supported 30,000 vehicles over about 1,250 operating hours and is testing other suppliers. [BMW production announcement](https://www.bmwgroup.com/en/news/general/2026/humanoid-robot-in-leipzig.html) | **Conditions O3.** Confirms the market mechanism but rejects any assumption that Tesla has an uncontested position. |
| Energy storage and data-center power demand | Morgan Stanley Q&A, management and industry coverage | Tesla reported record order rate/backlog and new Texas production; EIA plans show 24 GW of 2026 U.S. battery additions, while IEA projects large but uncertain data-center load growth. [Tesla Q3 Update](https://ir.tesla.com/_flysystem/s3/sec/000162828026066738/tsla-20261021-gen.pdf); [EIA](https://www.eia.gov/todayinenergy/detail.php?id=67205); [IEA](https://www.iea.org/reports/key-questions-on-energy-and-ai/executive-summary) | **Drives O5; conditions O6.** Demonstrated segment economics justify an outcome; uncertain backlog conversion and competition remain in its probability. |
| Terafab scale and funding split | Deutsche Bank Q&A and management | Management described tens of billions of capital through early 2028 and more than $100 billion long term, with the Tesla/SpaceX allocation unresolved; the 10-Q guides to 2026 capex above $20 billion. [Q3 call transcript](https://earningscalls.dev/transcripts/tesla-inc_tsla_earnings_call_transcript_2026-10-21); [Q3 10-Q, p. 32](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | **Conditions O1–O7.** It affects every path’s financing and is not a standalone business outcome. |
| SpaceX combination | News, company management and formal company disclosure | Tesla’s board formed a disinterested committee to explore deeper relations, including a business combination; no terms or assurance exist. [Q3 10-Q, p. 41](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | **Drives O1.** Retained as a separate outcome because it changes the security claim and cannot be valued as a condition inside standalone Tesla. |
| Five-million-vehicle target and battery constraint | Management | Management stated an approximately five-million annual vehicle objective for 2030; Q3 materials say battery availability currently limits the ramp. [Q3 webcast](https://ir.tesla.com/webcast-2026-10-21); [Q3 Update, pp. 3 and 6](https://ir.tesla.com/_flysystem/s3/sec/000162828026066738/tsla-20261021-gen.pdf) | **Drives O4; conditions O2/O6.** Treated as a target, not a forecast. Battery supply and realized demand must settle it. |
| Chinese EV competition and exports | Trade press, industry commentary and IEA | IEA reports China produced nearly 75% of 2025 electric cars, Chinese exports doubled, and intense price competition squeezed margins. [IEA Global EV Outlook 2026](https://www.iea.org/reports/global-ev-outlook-2026/manufacturing-and-trade) | **Conditions O4/O6.** Verified industry mechanism; not a standalone shock because it acts through price, volume and unit cost. |
| Cybertruck exit | AP/news reporting | No Tesla announcement or new SEC filing confirmed discontinuation by November 11; Q3 materials continued to list more than 125,000 units of production capacity. [Tesla Q3 Update, p. 6](https://ir.tesla.com/_flysystem/s3/sec/000162828026066738/tsla-20261021-gen.pdf) | **Conditions O4/O6; unverified.** The news claim is not used as a sourced fact or independent outcome. |
| Liquidity and funding availability | Management, filing disclosures and call discussion | Tesla entered $30 billion of facilities, reported no initial draws, and must retain at least $5 billion consolidated liquidity; TTM owner cash was $155 million. [September 29 Form 8-K](https://www.sec.gov/Archives/edgar/data/1318605/000162828026063820/tsla-20260929.htm); [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | **Drives O7; conditions O1–O6.** Default/restructuring remains separate from operating impairment, while ordinary borrowing is specified inside each solvent outcome. |