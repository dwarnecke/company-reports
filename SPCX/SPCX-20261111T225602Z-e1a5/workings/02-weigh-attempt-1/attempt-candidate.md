# SPCX — Weigh stage

Valuation date remains **November 11, 2026**. No market quote, analyst estimate, target price, consensus forecast, or reverse DCF was used. Probabilities and operating assumptions below are subjective judgments chosen from primary evidence.

“Fact” denotes primary-source evidence, “Derived” a reproduced calculation, and “Judgment” an outcome assumption. All linked sources were retrieved November 11, 2026, between approximately 4:56 and 5:24 p.m. CST.

## Correction to the research stage

The research-stage description of the mobile authorization needs qualification. Management said on the Q3 call that SpaceX had received approval “to launch 15,000 Mobile V2 satellites.” The FCC’s January order actually authorizes a total of 15,000 **Gen2 Starlink satellites** across multiple frequency bands. Separately, FCC 26-55 says the application to use the EchoStar spectrum in SpaceX’s new direct-to-device system remains pending.

Therefore:

- Existing Gen2 construction/deployment authority is a fact.
- EchoStar’s transfer to the trust was approved.
- The final spectrum acquisition, service authorization and full direct-to-device operating case are still prospective.

Sources: [FCC Gen2 authorization, January 9, 2026](https://docs.fcc.gov/public/attachments/DOC-417881A1.pdf), pp. 1–2; [FCC 26-55](https://docs.fcc.gov/public/attachments/FCC-26-55A1.pdf), ¶132 and nn. 289–290; [SpaceX September 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), Note 6 and MD&A.

## Starting economics

The research-stage TTM baseline remains unchanged:

- Revenue: **$32.043 billion**.
- Net income attributable to common: **$(3.431) billion**.
- D&A: **$10.851 billion**.
- Capex: **$54.960 billion**.
- Working-capital investment: **$(2.009) billion**, meaning a cash source.
- Other reinvestment: **$0.866 billion**.
- Net borrowing: **$15.901 billion**.
- Reported owner cash flow:

\[
-3.431+10.851-54.960-(-2.009)-0.866+15.901
=\mathbf{-30.496\ billion}.
\]

SBC remains inside net income and is not added back.

The calculations and outcome checks are reproducible in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261111T225602Z-e1a5/workings/02-weigh-outcomes.ps1).

## Targeted investigation

### 1. Is SI demand durable scarcity or temporary spot pricing?

#### Evidence supporting durable economics

- Q3 SI revenue was $7.560 billion, including $7.022 billion of solutions/infrastructure revenue. SI produced $431 million of GAAP operating income despite $1.217 billion of acquisition-related SBC. **[Fact—SpaceX 10-Q, segment note and MD&A]**
- Capacity reached 1.7 GW. Management said deployments were pricing slightly above $50 per watt and generating a sub-one-year payback. It also said short-term contracts were renewing at higher prices and that available capacity could be rented several times over. **[Management claim—SpaceX Q3 transcript, pp. 6–12]**
- The disclosed Anthropic agreement covers approximately 325,000 GPUs and $1.25 billion a month. This is direct evidence that at least one external customer accepted extremely high current pricing. **[Fact—SpaceX final prospectus, pp. 16 and 147]**
- Q3 backlog was $62.959 billion, with approximately $42 billion expected within one year. **[Fact—10-Q, Note 3]**
- Grok Bot reportedly reached 800,000 paid weekly users, while Grok Enterprise customers with more than $1 million run-rate revenue rose 50% sequentially on a pro-forma basis. These are unaudited company metrics, but they provide a possible internal use for capacity if external demand softens. **[Management claim—Q3 transcript, pp. 4–5]**

#### Contrary evidence

- Anthropic can terminate after the initial three months on **90 days’ notice**. The customer retains its model, data and intellectual property. The nominal May 2029 date therefore provides little contractual protection. **[Fact—prospectus, pp. 16 and 147]**
- Customer B supplied 34.5% of Q3 SI revenue and 24.2% of 9M SI revenue; one customer was 27.7% of receivables. The filing does not identify Customer B. **[Fact—10-Q, Note 3]**
- Management intends to allocate roughly half of compute internally and half externally, with a possible 60/40 shift, and prefers spot-rate or short-term contracts to long commitments. This maximizes upside to scarcity but also transfers repricing and utilization risk to SpaceX. **[Management statement—Q3 transcript, pp. 11–12]**
- Competitor supply is expanding rapidly:
  - Alphabet spent $51.4 billion in Q3 technical capex, guided to $195–$205 billion for 2026, reported $561 billion cloud backlog and expects significantly higher 2027 capex. [Alphabet Q3 2026 results and transcript](https://abc.xyz/investor/events/event-details/default.aspx).
  - Meta guided to $135–$145 billion of 2026 capex and plans continued aggressive AI investment. [Meta Q3 2026 results](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/default.aspx).
  - Microsoft indicated approximately $175 billion of calendar-2026 capex after lease reclassification and higher FY27 capex. [Microsoft FY2026 Q4 call](https://www.microsoft.com/en-us/investor/events/fy-2026/earnings-fy-2026-q4).
  - CoreWeave reported the same 1.7 GW active footprint, $132.5 billion backlog and continuing expansion. [CoreWeave Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).
- Servers and networking equipment already had $43.206 billion gross carrying value; construction in progress was $23.745 billion. Depreciation will rise even if utilization or price falls. **[Fact—10-Q, Note 5]**

#### Disposition

Two SI mechanisms remain supported:

1. Scarcity pricing persists long enough for infrastructure to self-fund and for Grok/Cursor to absorb an increasing share—part of O1 and O2.
2. Supply expansion, customer termination or model commoditization lowers utilization and price before fixed costs are recovered—part of O3, O4 and O5.

Management’s $500 billion–$1 trillion 2027 ARR statement is not treated as a separate outcome or adopted forecast. It is a high-end consequence of the first mechanism. It is internally connected to management’s 13+ GW capacity target and reported current pricing, but neither the price nor utilization is contractually secured.

### 2. Can Starship become an economic launch system?

#### Supporting evidence

- Flight 14 reached orbit and deployed 26 operational V3 satellites. Management said that half-loaded mission placed approximately ten Falcon 9 launches’ worth of bandwidth. **[Fact for deployment; management bandwidth comparison—Q3 transcript, pp. 1–3]**
- Q3 brought three new Dragon missions through 2028, 18 national-security launch awards, an Artemis III communications contract, a lunar delivery contract and three Starfall missions. **[Company announcement—Q3 transcript, p. 3]**
- The FAA completed environmental reviews covering return-to-launch-site trajectories and up to 25 annual Starship/Super Heavy launches and landings from Boca Chica. [FAA Starship project record](https://www.faa.gov/space/stakeholder_engagement/spacex_starship), lines describing the final assessments and 25-flight authorization.
- Flight 15 was scheduled for November 13 with a planned booster and ship catch. An observable technical test is therefore imminent, though it occurs after the valuation date. [FAA operations advisory](https://www.fly.faa.gov/adv/adv_spt?s=09%2F1000).

#### Contrary evidence

- Reaching orbit once and deploying payload is not complete reuse. There has been no demonstrated rapid upper-stage reuse, immediate turnaround, routine refueling or customer launch cadence.
- Flight 12 produced an FAA-supervised mishap investigation. Previous flights also required mission-specific corrective work. [FAA general statements](https://www.faa.gov/newsroom/statements/general-statements), May 27, 2026 section.
- Management’s target of weekly launches in first-half 2027 and twice-weekly in the second half materially exceeds the current 25-flight annual Boca Chica authorization. Achieving that cadence requires other licensed sites, broader authorizations, or both.
- Management expects a few hundred V3 satellites before users consistently feel capacity improvement in high-demand areas, with that threshold targeted only around mid-2027. **[Management statement—Q3 transcript, p. 12]**
- TTM Space operating loss was $1.687 billion. Starship is therefore still a substantial development expense rather than a demonstrated source of owner cash.

#### Disposition

Starship is not a stand-alone binary outcome because its economic effect depends on what happens to SI and on management’s capital response. It separates:

- O1, where rapid reuse unlocks Connectivity and internal deployment economics.
- O2, where SI succeeds but the space platform remains Falcon-bound.
- O3, where existing launch and Connectivity economics remain valuable without assuming management’s full cadence.
- O4/O5, where development consumes capital without an adequate economic return.

### 3. Can Connectivity carry the enterprise independently?

#### Supporting evidence

- Consumer subscribers reached 13.6 million, nearly double the prior year, while 9M26 Connectivity operating margin was 40.7%. **[Fact—10-Q MD&A and segment note]**
- Enterprise/government revenue was $5.042 billion in 9M26. Starlink was contracted for roughly 12,000 aircraft, including agreements with three of the four major US carriers. **[Fact/company announcement—Q3 release and transcript, p. 4]**
- Starlink Mobile had 22 million reported monthly users, up 37% sequentially. Existing fixed/mobile partnerships, gateway sites and satellite scale provide distribution that a new entrant must build. **[Company metric—Q3 transcript, p. 4]**
- The FCC has authorized 15,000 total Gen2 satellites and approved the first step of the EchoStar spectrum transaction. **[Fact—FCC orders]**

#### Contrary evidence

- Q3 consumer ARPU declined from $83 to $69 year over year; 9M ARPU declined from $84 to $67. **[Fact—10-Q MD&A]**
- Broadband is mainly month-to-month. Mobile contracts may last one to five years but generally can be terminated at any time. **[Fact—10-Q revenue-recognition discussion]**
- The FCC found that satellite service can experience location- and time-specific congestion.
- Amazon Leo had produced more than 1,000 satellites, placed nearly 400 in orbit, secured more than 100 launches and planned initial service before year-end. It has demonstrated more than 400 Mbps in a US Army trial. [Amazon Leo production and deployment update](https://www.aboutamazon.com/news/amazon-leo/amazon-leo-vulcan-satellites-launch) and [Army demonstration](https://press.aboutamazon.com/2026/10/u-s-army-c5isr-completes-successful-demo-of-amazon-leo-satellite-network).
- The EchoStar transaction requires approximately $19.6 billion consideration, including about 261.8 million new Class A shares valued at $11.1 billion. Final closing is expected in late 2027 but could slip to late 2028. **[Fact—10-Q MD&A]**
- The application to use that spectrum in the contemplated D2D system remains pending.

#### Disposition

Connectivity is the only segment with multi-year evidence of revenue growth and positive GAAP operating income. It therefore anchors O3 and provides a cushion in O2 and O4. It does not eliminate reinvestment risk: satellite replacement, Starship dependency, gateway expansion, spectrum consideration and competition remain outside segment operating income.

### 4. Can the capital structure fund the plan?

#### Near-term support

- September cash and marketable securities totaled approximately $90.2 billion before restricted cash. Research-stage excess liquidity was judged to be $65.152 billion after a $25 billion operating minimum.
- The $5 billion revolver was undrawn at September 30, and the company was then in covenant compliance. **[Fact—10-Q, Note 9]**
- 9M operating cash flow was $13.097 billion, assisted by $4.518 billion of additional deferred-revenue working capital. **[Fact—10-Q MD&A]**
- The Apollo commitment demonstrates access to a further large pool of asset-backed financing.

#### Contrary evidence

- TTM owner cash flow was $(30.496) billion even after $15.901 billion net borrowing.
- Q4 capex guidance of $35–$40 billion implies **$83.069–$88.069 billion** for 2026. Q4 alone equals 53.7%–61.4% of the research-stage excess-liquidity estimate. **[Derived]**
- Non-cancellable commitments were $37.840 billion at September 30, with $25.569 billion due in 2027. The contemplated Apollo GPU leases add approximately $40 billion of principal, payable over roughly five years. Together they identify $77.840 billion of commitments and contemplated principal, although their timing differs and this is not a current-liability total. **[Fact/Derived]**
- The $40 billion Apollo transaction had only a binding commitment letter at the valuation date; pricing and definitive documentation remained outstanding. [SpaceX October 24 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm).
- SpaceX experienced a technical revolver default after the xAI acquisition and required a lender waiver and amendment. It was cured, but demonstrates that control-driven transactions can overrun existing covenant definitions. **[Fact—10-Q, Note 9]**
- The revolver requires consolidated leverage no greater than 3.75×, temporarily 4.25× after qualifying acquisitions. **[Fact—10-Q MD&A]**
- Management’s stated intention to use external compute at spot rates leaves long-lived financed assets exposed to shorter-duration revenue.

#### Disposition

Capital access creates the difference between O4 and O5:

- In O4, lenders, vendors and equity investors continue funding overbuild, allowing the company to avoid restructuring but leaving owners with negative cash flow and dilution.
- In O5, customer cash flows and asset values deteriorate quickly enough that lenders stop extending capital or covenants fail, producing a distinct restructuring outcome.

### 5. Capital-allocation response and governance

Musk controls approximately 82% of voting power and combines CEO, CTO and chair roles. That control can enable rapid retrenchment, but the disclosed compensation conditions, acquisitions, 13–20+ GW compute targets, Terafab aspirations and Mars/space infrastructure objectives favor continued expansion.

The Cursor acquisition created $36.646 billion of goodwill and approximately $23.376 billion of future retention/replacement equity value recognized over about 2.8 years. This raises the cost of retrenchment and creates substantial dilution even if the acquired business performs.

A disciplined SI retreat is nevertheless possible because:

- External contracts are short.
- Capacity can be redirected internally.
- Hardware deployment can eventually be slowed.
- Existing Connectivity operating income is substantial.

The evidence does not establish which response management would choose after a sustained pricing decline. That uncertainty separates O3 from O4 rather than being hidden in a single margin assumption.

### 6. Tesla combination

Both SpaceX and Tesla have formed special committees, but no terms or agreement exist. Musk stated that assuming a transaction is certain would overstate the evidence, and that Tesla would require approval from 50% of all outstanding shares, not merely votes cast. The 10-Q confirms no committee determination. **[Fact—10-Q MD&A; Q3 transcript, pp. 9–10]**

A combination is not retained as a separate outcome because it could occur alongside any operating mechanism and no exchange ratio, financing, perimeter or governance terms exist. It is a condition across all outcomes. If announced, the model would need to replace the security perimeter rather than merely adjust a revenue assumption.

## Candidate disposition

| Candidate considered | Disposition |
|---|---|
| Integrated Starship, Connectivity and SI scaling | Retained as O1. Both causal engines have observable early evidence, but neither has yet demonstrated mature owner cash flow. |
| SI succeeds while Starship remains development-bound | Retained as O2. Terrestrial compute does not require rapid orbital reuse, and current SI evidence is stronger than complete Starship-reuse evidence. |
| Connectivity/launch survives while SI is rationally curtailed | Retained as O3. Connectivity already earns positive GAAP operating income; SI contracts are shorter than the asset life. |
| SI and space projects absorb capital without adequate returns, but financing remains available | Retained as O4. The commitments, governance and current spending rate make persistent overbuild distinct from an orderly retrenchment. |
| Default, distressed exchange, court-supervised restructuring or liquidation | Retained separately as O5, as required. It is not combined with operating impairment. |
| Stand-alone Starship failure | Merged into O2, O3 and O4 according to SI performance and capital response; vehicle failure alone does not determine the group’s complete economics. |
| Stand-alone mobile/direct-to-device success | Made a condition of O1/O3. It depends on spectrum closing, service authorization, satellite deployment and economics. |
| $500 billion–$1 trillion 2027 ARR | Rejected as a separate outcome. It is a management scale assertion inside O1/O2, not a distinct causal mechanism. |
| Terafab success | Condition inside O1/O2. No production chip, yield, unit cost or customer evidence yet supports a separate semiconductor outcome. |
| Tesla combination | Condition across all outcomes. No terms exist and the transaction would redefine the valued security. |
| Generic legal, cyber, macro or regulatory shock | Conditions within affected outcomes, not independent outcomes with overlapping tails. |
| Litigation-led insolvency | Not separately supported. Recorded accrual is $350 million and unaccrued ranges are not estimable; it remains an O4/O5 condition. |

## Outcome economics

The year-10 endpoints below are **judgments**, not management guidance. They size each causal mechanism for the later model stage. Revenue splits are in billions.

Owner-cash margin follows the required bridge:

\[
\text{NI attributable to common}
+\text{D\&A}
-\text{capex}
-\text{WC investment}
-\text{other reinvestment}
+\text{net borrowing}.
\]

SBC remains in net income. Mature going-concern endpoints assume zero net borrowing; near-term financing is described separately.

| ID | Year-10 revenue: Space / Connectivity / SI | NI margin | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner-cash margin | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $15 / $150 / $400 = **$565** | 22% | 12% | (15%) | (1%) | — | — | **18%** | **$101.70bn** |
| O2 | $8 / $80 / $300 = **$388** | 18% | 11% | (14%) | (1%) | — | — | **14%** | **$54.32bn** |
| O3 | $12 / $120 / $35 = **$167** | 16% | 9% | (9%) | (1%) | — | — | **15%** | **$25.05bn** |
| O4 | $8 / $70 / $100 = **$178** | 2% | 15% | (18%) | (1%) | (1%) | — | **(3%)** | **$(5.34)bn** |
| O5 | No going-concern year-10 endpoint | — | — | — | — | — | — | Trigger-year **≤(20%)** | Trigger-year **≤$(20)bn** on an illustrative $100bn revenue base |

These endpoints are below management’s most aggressive revenue assertions. O1 still requires a very large SI business, but not the company’s stated $500 billion–$1 trillion 2027 ARR. O3 does not assume SI disappears: it retains Cursor, X, Grok and a smaller infrastructure operation after external scarcity economics fade.

### Financing by outcome

- **O1:** Apollo leases, existing cash, vendor/customer financing and additional ordinary debt fund the 2027–2029 build. Owner cash turns positive as deployed capacity begins self-funding; mature net borrowing falls to zero.
- **O2:** Similar early financing, but terrestrial SI absorbs a larger share because Starship and V3 deployment lag. Connectivity and launch capex is lower than in O1; SI remains capital intensive.
- **O3:** Existing lease obligations are honored, but new SI procurement and Terafab expansion are curtailed. Asset and goodwill impairments are likely accounting effects; capex falls toward D&A, and Connectivity becomes the principal source of owner cash.
- **O4:** External debt, vendor financing and new equity remain available, but revenue does not cover sustained reinvestment. Dilution and leverage continue; owner cash stays negative despite accounting profitability.
- **O5:** Short-contract repricing or termination coincides with weak utilization and fixed lease payments. Revolver or other covenants fail, refinancing is unavailable on ordinary terms, and a distressed exchange, reorganization or liquidation occurs. The model stage must value this through recovery, not a DCF terminal value.

## Probability judgments

Probabilities are unconditional subjective judgments and sum exactly to **1.00**.

- The combined probability assigned to durable SI scarcity economics is **45%**: O1 plus O2. Current revenue, deployed capacity and external contracts warrant substantial weight, but the 90-day termination right, customer concentration, spot pricing and competitor capex prevent a majority assignment.
- O3 receives the highest individual probability because Connectivity is the only segment with a multi-year record of positive GAAP operating income, while SI assets can at least technically be slowed or redirected.
- O4 is material because the company’s governance, commitments and stated ambitions make a rapid rational retrenchment far from assured.
- O5 is low but non-zero. Large liquidity, an undrawn revolver and current Connectivity earnings weigh against default; TTM negative owner cash, the earlier technical default, $77.8 billion of identified commitments/contemplated lease principal and very short SI revenue duration keep it distinct.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **Integrated flywheel** | Starship achieves repeatable full reuse and high cadence; V3 and Mobile V2 deployment relieve congestion and extend service; SI external contracts renew near scarcity pricing while Grok/Cursor create substantial internal demand. Year-10 revenue is $565bn and owner-cash margin 18%. Near-term expansion is financed with cash, Apollo/vendor debt and customer funding; mature net borrowing falls to zero. | **0.28** | Supporting evidence: Flight 14 reached orbit and deployed V3; Connectivity has 13.6m subscribers and a 40.7% 9M operating margin; SI reached 1.7 GW and positive Q3 operating income; current external pricing and demand are high. Contrary evidence: full reuse is unproven, only a few V3 satellites exist, SI contracts are short, Customer B is concentrated, and capex vastly exceeds owner cash. This is a joint-success branch and therefore receives less than one-third probability. | Repeated booster and ship reuse; weekly commercial Starship cadence; several hundred operational V3 satellites with observed congestion relief; EchoStar closing and D2D authority; diversified SI customers renewing after initial terms; positive owner cash after capex, observable by roughly 2028–2030. |
| **O2** | **Compute pivot** | SI scarcity and internal AI demand remain valuable, but Starship does not achieve rapid reuse during the forecast and Connectivity remains substantially Falcon-bound. Capital is redirected toward terrestrial compute, Grok and Cursor. Year-10 revenue is $388bn and owner-cash margin 14%; SI supplies $300bn. | **0.17** | SI already has more immediate commercial evidence than complete Starship reuse: $7.0bn Q3 solutions/infrastructure revenue, a large external contract and positive Q3 segment operating income. Against that, reliance on short spot-priced contracts, power availability and massive competitor supply makes a compute-led outcome less likely than the combined non-SI branches. | Starship cadence remains well below management targets through 2028 while SI utilization stays high; external compute renews at economic rates; internal Grok/Cursor usage absorbs capacity; terrestrial SI produces positive owner cash after maintenance capex. |
| **O3** | **Connectivity anchor** | External SI scarcity pricing normalizes or a concentrated customer terminates; management curtails new SI infrastructure and Terafab, absorbs impairments and honors existing leases. Falcon, government launch, broadband, aviation, Starshield and selective V3 deployment remain durable. Year-10 revenue is $167bn and owner-cash margin 15%. | **0.30** | Connectivity is already proven at positive GAAP operating margins and has consumer, aviation, enterprise and government demand. SI has a clear duration mismatch between short revenue contracts and long-lived financed assets. The main contrary evidence is management’s control and expansion bias, which could prevent the orderly retrenchment assumed here. | Material decline in compute price/utilization or loss of a large customer followed by disclosed procurement cuts; SI capex falls; Connectivity maintains positive margins and produces enough cash to service Apollo and existing debt; capex approaches D&A by about 2029–2031. |
| **O4** | **Capital overbuild** | SI pricing and utilization underperform while Starship/Connectivity expansion also requires more capital than expected. Management continues building rather than retrenching. Revenue still reaches $178bn, but D&A, capex and other reinvestment leave a negative 3% year-10 owner-cash margin. Debt/vendor funding and equity issuance prevent formal restructuring but dilute owners. | **0.20** | $37.8bn of existing commitments, contemplated $40bn Apollo principal, $35–$40bn Q4 capex, Cursor retention awards and controlled governance create a credible persistence mechanism. Large liquidity, current customer demand and the valuable Connectivity franchise make continued financing more likely than immediate default. | Utilization or compute pricing declines while purchase commitments and capex remain high; repeated negative owner cash; rising debt or large equity issuance; no covenant default, distressed exchange or court process through the forecast. |
| **O5** | **Balance-sheet break** | A major SI termination/repricing and weak asset utilization collide with Apollo lease payments, other commitments and continued space investment. Owner-cash margin falls to at least (20%) in the trigger period; ordinary refinancing closes and the company undergoes a distressed exchange, restructuring or liquidation. This is valued separately through recoveries. | **0.05** | Current liquidity, an undrawn revolver and profitable Connectivity strongly limit probability. The branch remains necessary because revenue duration is much shorter than the financed assets, owner cash is deeply negative, a technical default already required a waiver, and future obligations are large relative to the liquidity cushion. | Missed payment, covenant breach not promptly waived, ratings-driven acceleration, distressed exchange, restructuring agreement, Chapter 11 or liquidation—most plausibly before the 2031 revolver maturity if the adverse mechanism emerges. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| $100bn December ARR and $33–$37bn Q1 2027 revenue | Management guidance | Q3 transcript pp. 7–8; current revenue and backlog in 10-Q | **Drives O1/O2 and tests O3/O4.** December and Q1 results are early observable tests, but do not establish capital returns. |
| $500bn–$1tn 2027 ARR | Management | Q3 transcript pp. 2–3 | **Conditions O1/O2; rejected as its own outcome.** It is a scale claim produced by SI capacity and assumed scarcity pricing, not a separate mechanism. |
| 13+ GW compute by end-2027 | JPMorgan call question and management | Q3 transcript pp. 8–10; 1.7 GW current capacity in 10-Q | **Drives O1/O2; conditions O4/O5.** Capacity is observable, but utilization, price and owner cash determine whether it creates value. |
| Funding the SI build | JPMorgan call question | Management cites operating cash, debt pools and partners; Apollo 8-K supplies a concrete $40bn financing path | **Drives O4/O5 and conditions O1/O2.** The financing exists prospectively, but pricing and closing remain unsettled. |
| Terafab test chip and 2028 volume production | Morgan Stanley call question and management | Q3 transcript pp. 8–9; management puts “big error bars” on the schedule | **Conditions O1/O2.** No produced chip, yield or cost evidence supports a separate outcome. Failure adds capex pressure to O4/O5. |
| External-versus-internal compute allocation | Goldman Sachs call question | Management targets roughly 50/50, may vary 60/40, and prefers spot-rate contracts; transcript pp. 11–12 | **Drives O1/O2 versus O3/O4.** It establishes the repricing exposure and the internal-demand fallback. |
| Customer B reportedly Anthropic | Bloomberg Law/news | Prospectus independently confirms Anthropic’s 325,000-GPU, $1.25bn/month, 90-day-terminable agreement; 10-Q does not identify Customer B | **Conditions every SI outcome.** The contract economics are primary evidence; Customer B’s identity remains unverified and is not assumed. |
| GPU pod finance leases | Company announcement | October 24 8-K, Item 8.01: approximately $40bn principal, five- to 5.25-year schedules, pricing pending | **Drives O4/O5; finances O1/O2.** It converts near-term supply access into fixed future payments. |
| Starship Flight 15 catch and 2027 weekly cadence | Company announcement, call discussion and news coverage | Q3 transcript pp. 1–3; FAA operations advisory and environmental record | **Drives O1; conditions O2/O3/O4.** A successful single catch is evidence, but repeated reuse and licensed cadence resolve the mechanism. |
| Starlink V3 congestion relief | Investor Q&A | Management says a few hundred V3 satellites are needed for noticeable persistent impact, targeted around mid-2027; transcript p. 12 | **Drives O1/O3.** It supplies a specific, observable capacity threshold rather than treating subscriber growth alone as sufficient. |
| Starlink Mobile spectrum and 5G-like capacity | Evercore call question and management | FCC authorized 15,000 total Gen2 satellites and the EchoStar transfer-to-trust; the new D2D use application remains pending | **Conditions O1/O3; corrects the research wording.** Full mobile economics require final closing, authority, satellite deployment and measured service. |
| Amazon Leo rollout | News and competitor announcement | Amazon reports nearly 400 deployed, 1,000 produced, more than 100 launches and initial service in 2026 | **Conditions O3/O4.** It is a credible erosion channel, not proof that Starlink demand disappears. |
| Hyperscaler AI supply expansion | Analyst discussion and competitor announcements | Alphabet, Microsoft, Meta and CoreWeave primary results show very large capex and capacity additions | **Conditions O2/O3/O4.** The same evidence supports current demand and future supply; it does not justify assuming either permanent scarcity or inevitable glut. |
| Potential Tesla combination | Deutsche Bank call question, press reports and management announcement | SpaceX 10-Q confirms special committee; transcript says no terms or agreement and identifies a high Tesla voting hurdle | **Conditions all IDs.** It is not a separate operating outcome because it cross-cuts them and would redefine the valued security. |
| Capital-program return thresholds | Investor Q&A topic | Public question asked for program-level return thresholds; filings and transcript disclose no hurdle rate or maintenance/growth capex split | **Drives O3 versus O4.** The absence of a disclosed rule leaves management’s response to falling returns unresolved. |
| Cursor integration and retention | Company announcement and filing | $42.474bn consideration, $36.646bn goodwill and $23.376bn retention/replacement equity value over about 2.8 years; 10-Q Note 20 | **Conditions O1/O2 and increases O3/O4 cost.** Product adoption can create internal compute demand, while retention expense and goodwill amplify dilution and impairment risk. |
| DSA, privacy, Grok-content and environmental proceedings | Regulators and news | 10-Q Note 16 lists the proceedings; recorded litigation accrual is $350m, broader losses unestimable | **Conditions affected IDs; rejected as a stand-alone outcome.** No primary evidence supports a separate quantified operating mechanism, but adverse rulings can lower margins or accelerate O4/O5. |