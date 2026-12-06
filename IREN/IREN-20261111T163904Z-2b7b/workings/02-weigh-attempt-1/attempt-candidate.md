# IREN Limited — Weigh

All monetary amounts are USD. **Sourced fact**, **derived**, and **judgment** identify evidence status. Every linked online source was retrieved **November 11, 2026 at approximately 11:05 CST**. No market quote, consensus estimate, analyst probability, price target, desired valuation result, or reverse DCF was used.

- **Valuation date:** November 11, 2026, read from PowerShell `Get-Date`.
- **Security:** IREN Limited ordinary shares, no par value, traded as **IREN on the Nasdaq Global Select Market**. The outcomes apply to that publicly traded class.
- **Research-stage correction:** none. The new evidence changes the organization of possible futures but does not make an earlier research fact wrong.
- **Result:** four causal paths are retained: repeatable financed expansion, a finite buildout that harvests current contracts, a solvent contract/capacity reset, and creditor control. Their unconditional probabilities are **30%, 43%, 20%, and 7%**.

## Starting evidence

IREN’s future depends on whether its currently demonstrated contract/prepayment/project-finance model can be repeated beyond the present cohorts—not merely on AI demand or the announced power pipeline.

| Evidence at valuation date | Status and implication |
|---|---|
| Q1 FY2027 operating capacity was **93 IT-MW**, operating ARR was **$1 billion**, and AI revenue was **$200 million** | Sourced facts. Operating ARR equals **$10.753 million per IT-MW derived**. The business has moved beyond a pilot but remains small relative to its construction plan. [IREN, Q1 FY2027 presentation, pp. 3, 7 and 14](https://iren.gcs-web.com/static-files/f80da6ea-9d04-489c-ba7f-52f4b38e6680) |
| More than **$4 billion ARR** supported by **0.3 GW** is described as contracted and funded | Management statement, subject to financing conditions, escrow releases, commissioning, testing and acceptance. It implies more than **$13.333 million ARR per IT-MW derived**. [IREN, “Q1 FY27 Results,” assumptions 4–5, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) |
| Horizon 1 was accepted by Microsoft; Horizon 2–4 moved to January 2027 and possibly February following a customer design change and supplier timing | Sourced fact and management guidance. The FY2026 filing already allowed contractual grace periods into early Q2 2027, so the revised date is evidence of delivery sensitivity, not evidence of cancellation. [IREN 2026 Form 10-K, Recent Developments and Risk Factors, pp. 38–39 and 110](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm); [IREN Q1 FY2027 results, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) |
| Contracted backlog was **$20.3 billion**, approximately two-thirds investment-grade | Sourced management measure. Filed components were $6.347 billion of ASC 606 RPO and $13.957 billion of aggregate lease contract value. Backlog remains conditional on delivery and service availability. Approximately **$13.533 billion derived** is investment-grade if “two-thirds” is treated as exactly two-thirds. [IREN Q1 FY2027 Form 10-Q, Note 15](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer); [IREN Q1 FY2027 results, assumptions 3–4](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) |
| Three AI customers supplied **28%, 24%, and 18%** of Q1 revenue | Sourced fact; the three together supplied **70% derived**. A failure by one large cohort can therefore be material even if total backlog remains large. [IREN Q1 FY2027 Form 10-Q, Note 15, “Significant customers”](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer) |
| Latest five-year contract was approximately **$22 million annual revenue per IT-MW** with a customer prepayment covering 90% of GPU capex; a short-term contract was approximately **$40 million per IT-MW** | Sourced management disclosure. The short-term price is not used as durable economics. At $22 million per IT-MW, 300 IT-MW would represent **$6.6 billion derived annualized contractual revenue**, not necessarily GAAP revenue. [IREN Q1 FY2027 results, pp. 1 and 3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) |
| Remaining planned FY2027 capex was approximately **$15 billion**; $9 billion was cash and committed financing/prepayments while $6 billion remained targeted | Sourced management plan. The **$6 billion derived gap** is not an immediate liquidity shortfall because IREN can pace spending, but the 0.8 GW target is not funded on the same basis as the 0.3 GW program. [IREN Q1 FY2027 results, p. 2 and assumption 12](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) |
| September 30 debt principal was **$10.041 billion**, including $8.061 billion recourse; unrestricted cash was $3.522 billion, restricted cash $2.256 billion, and capital commitments $18.947 billion | Sourced facts. Debt less unrestricted cash was **$6.519 billion derived**; commitments were **5.380 times derived** unrestricted cash. Management nevertheless concluded it had at least twelve months’ liquidity. [IREN Q1 FY2027 Form 10-Q, Notes 19 and 24 and “Liquidity”](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer) |
| IREN had issued 76.806 million ordinary shares for approximately $3.7 billion under its current ATM program by October 30 | Sourced fact. It demonstrates access to equity financing, but also shows that solvency and attractive per-share returns are different questions. [IREN Q1 FY2027 Form 10-Q, Note 25](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer) |

The arithmetic, rolling period dates and probability check are reproduced in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261111T163904Z-2b7b/workings/02-weigh-outcomes.ps1). It first confirms that decimal `0.1 + 0.2 = 0.3`, then reports a probability total of **1.000000000000**.

## Candidate investigation

No candidate was fixed before the contract, funding, power, competitive and downside evidence was examined.

| Candidate mechanism | Supporting and contrary primary evidence | Decision |
|---|---|---|
| Contract/prepayment financing becomes repeatable | Horizon 1 is accepted; 0.3 GW is funded; two-thirds of backlog is investment-grade; recent deployments have obtained 45%–90% customer prepayments and contract-specific financing. Against that, only 93 IT-MW operated at quarter-end, the 0.8 GW target has a $6 billion targeted funding component, and no complete GPU-refresh cycle has been demonstrated. | Retained as **S1 Repeatable scale** |
| Current funded and contracted cohorts operate, but the model does not repeat at sufficient scale | The current contracts have real counterparties, prepayments and financing, but their advantages are time-boxed and largely expire around 2031. The speculative 35 GW pipeline, NVIDIA relationship and vertical integration are not moats. | Retained as **S2 Finite buildout** |
| A major customer, delivery, supplier, power or technology problem forces cancellation, impairment or lower-priced remarketing while IREN remains solvent | Customer concentration is high; acceptance determines revenue; supplier shortages already delayed Horizon 1; one-third of backlog is not investment-grade; obsolete or displaced mining assets produced $638.8 million of FY2026 impairments. Against that, two-thirds of backlog is investment-grade, Horizon 1 was accepted and project funding reduces upfront exposure. | Retained as **S3 Contract reset** |
| The same operating problem becomes a default or creditor-led recapitalization | Debt principal is $10.041 billion, commitments are $18.947 billion and Microsoft termination can trigger a parent obligation if a funded tranche cannot be remarketed. Against that, IREN has cash, long-dated low-coupon convertibles, equity-market access, funded current cohorts and pacing flexibility. | Retained separately as **S4 Creditor control** |
| Power or regulatory failure as its own outcome | ERCOT and British Columbia can delay or restrict expansion, but the economic consequence depends on whether IREN retains current cohorts, suffers an impairment, or loses financing. | Rejected as a standalone outcome; condition inside S1–S4 |
| AI demand boom or contraction as its own outcome | Demand affects pricing, renewals, financeability and asset utilization but does not itself specify what happens to IREN’s contracts, assets or capital structure. | Rejected as a standalone outcome; condition inside S1–S4 |
| Mirantis creates a distinct software-platform outcome | Mirantis adds orchestration and support capabilities, but IREN has not disclosed standalone revenue, customer retention or a protected switching-cost mechanism sufficient to establish an independent business path. | Merged into S1 as a possible utilization and retention aid |
| NVIDIA partnership produces an automatic 5 GW outcome | NVIDIA and IREN “intend” to support up to 5 GW; the investment right depends on GPU delivery and regulatory conditions. It is neither a purchase commitment nor an exclusive financing obligation. | Conditions S1; rejected as a standalone outcome |
| Bitcoin mining revival | Mining supplied only $28 million of Q1 revenue and management aims to complete the transition. Bitcoin movements can change residual cash during the exit but no longer define the whole company. | Rejected as a separate outcome |
| Cyber, macro, export-control or community shock | Each can cause delay, repricing, loss of capacity or default, but the observable economic result is captured by the operating and capital-structure paths. | Cross-cutting conditions assigned by the partition rule |

## Targeted findings

### Contract conversion and renewal

Microsoft’s $9.7 billion contract uses four broadly equal tranches over an average five-year term, with 20% prepaid for each tranche and credited after month 24. Horizon 1 was accepted in August 2026; the other tranches had contractual grace periods extending into early Q2 2027 before the subsequent customer-requested change. NVIDIA’s five-year contract has approximately $3.4 billion of total value. Together those two contracts represented a substantial majority of contracted revenue before later additions. [IREN 2026 Form 10-K, Risk Factors pp. 58–59 and Recent Developments p. 110](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

The contracts are valuable but do not establish revenue beyond their terms. IREN discloses customer arrangements ranging from month-to-month to five years, renewal uncertainty, technology-obsolescence risk, and the need to re-contract hardware whose life or financing can extend beyond a customer term. [IREN 2026 Form 10-K, Risk Factors, pp. 63–66](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

This makes post-2031 retention—not the current backlog—the decisive evidence for durable scale.

### Financing mechanism

The Microsoft financing was approximately $3.6 billion at a 6% weighted-average rate; together with customer prepayments it funded about 96% of associated GPU capex. Non-investment-grade deployments obtained approximately 9% financing, with customer prepayments taking total GPU funding to at least 90% and sometimes more than 100%. These structures are evidence that financing can follow an accepted contract. They do not demonstrate that uncontracted capacity or data-center shell spending will receive the same treatment. [IREN, FY2026 results, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000051/irenreportsfy26results.htm)

The Q1 illustration uses approximately $20 million of annual revenue, $20 million of data-center capex and $40 million of GPU capex per liquid-cooled IT-MW. A 90% GPU prepayment is therefore **$36 million derived**, leaving **$24 million derived** of gross investment before operating cash flows and financing. This is an illustrative payback presentation, not audited unit economics. [IREN Q1 FY2027 presentation, p. 9](https://iren.gcs-web.com/static-files/f80da6ea-9d04-489c-ba7f-52f4b38e6680)

If Microsoft validly terminates a funded tranche and no qualified replacement customer is obtained during the remarketing period, the parent guarantees the allocated project debt net of GPU-disposal proceeds and any upfront termination amount owed to Microsoft. That is the causal link between an operating reset and the creditor-control outcome. [IREN 2026 Form 10-K, contractual obligations and Microsoft financing guarantee, pp. 121–122](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

### Demand and competition

IREN’s latest contracts support a current long-duration revenue-density range of approximately **$11–$22 million per IT-MW judgment**, anchored by $10.753 million operating ARR per IT-MW, more than $13.333 million for the funded 0.3 GW program, and the latest $22 million five-year contract. The $40 million short-term contract is excluded from durable economics.

Primary competitor evidence supports both demand and caution. CoreWeave reported Q3 2026 revenue of $3.661 billion, more than 1.7 GW of active power and $132.5 billion of backlog, but also $846 million of quarterly net interest expense, a $709 million net loss, and planned 2026 capex of $37–$39 billion. It therefore demonstrates that much greater scale is possible while also showing that strong demand and high gross profitability do not assure cash returns to common owners. [CoreWeave, “Third Quarter 2026 Results,” financial highlights, operating metrics and outlook](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm)

Competitor scale and hyperscaler self-builds attack IREN’s renewal pricing. They do not create a separate outcome because their effect must appear through IREN’s capacity, contracts, margins or financing.

### Power and regulation

IREN’s already installed and energized campuses remain a time-boxed cornered resource. Future Texas expansion is less certain. ERCOT’s Batch Zero process collectively studies projects of at least 75 MW; ERCOT was tracking more than 438 GW of large-load requests, nearly 89% from data centers. Conditionally included projects were subsequently subjected to verification and audit before final classification. [ERCOT, “PUCT Approves ERCOT’s Batch Zero Process,” June 18, 2026](https://www.ercot.com/news/release/06182026-puct-approves-ercots); [ERCOT Market Notice M-A090926-01](https://www.ercot.com/services/comm/mkt_notices/M-A090926-01)

British Columbia initially limits new AI capacity to an aggregate 300 MW during the first two years from February 1, 2026 and requires qualifying projects to pass a competitive process. That increases the scarcity value of existing connections but constrains expansion. [British Columbia, Data Centre Facility and Hydrogen Production Facility Power Supply Regulation, §§2–4](https://www.bclaws.gov.bc.ca/civix/document/id/complete/statreg/8_2026)

Neither the unenergized portion of the 5 GW portfolio nor the speculative 35 GW pipeline supports terminal growth until the utility, regulatory and construction conditions are satisfied.

## Owner-cash economics

For every outcome, owner cash is:

```text
normalized net income attributable to common
+ D&A
- capex
- working-capital investment
- other identified reinvestment
+ net borrowing
```

SBC remains an expense and is not added back. Owner-cash margin is this amount divided by revenue.

Current filings do not disclose segment D&A, maintenance versus expansion capex, GPU refresh requirements or fully loaded site contribution. The following ranges are therefore **outcome judgments**, not measured historical margins or DCF schedules:

| Outcome | Capacity and contract economics | Owner-cash margin guardrail | Financing path |
|---|---|---|---|
| S1 Repeatable scale | At least 1.0 GW accepted by P5; usually 1–2 GW. Durable multi-year revenue density principally $11–$22 million per IT-MW. At least 0.8 GW remains contracted or renewed in later periods. | P1–P5 cumulative **0%–8% judgment** during construction; P6–P10 **8%–15% judgment** after working-capital reversals, full refresh capex, interest and SBC. | Customer prepayments and contract-backed project debt continue to fund most GPU capex; corporate cash, data-center financing and equity fund the residual. |
| S2 Finite buildout | Present and selected additional cohorts are accepted; capacity generally peaks around 0.25–0.8 GW, but the business does not meet the repeatability test. Revenue declines or becomes more episodic after initial contracts expire. | P1–P5 **0%–8% judgment**; P6–P10 **(5%)–3% judgment** as contracts expire and refresh capex is not supported by equally attractive replacements; ten-year cumulative **(2%)–5%**. | Current committed sources plus limited project finance and possible equity; IREN paces or cancels uncommitted expansion rather than financing every target. |
| S3 Contract reset | A material customer or deployment is cancelled, rejected, reduced or impaired and cannot be economically replaced within the defined window. Surviving assets are remarketed at lower utilization or economics. | P1–P5 **(15%)–0% judgment**; possible later stabilization at **(5%)–5%**; ten-year cumulative normally negative. | Customer refunds, asset remarketing, parent obligations, equity and secured financing preserve solvency, but expansion capital is constrained. |
| S4 Creditor control | An uncured default, formal insolvency or creditor-led recapitalization interrupts the operating path. | Negative through the triggering event. Post-restructuring cash belongs to the reorganized capital structure; unchanged common equity is valued through recovery, not an operating DCF. | Ordinary financing is unavailable or insufficient; rescue, debtor-in-possession or creditor-exchange capital controls the result. |

Net borrowing can make owner cash positive during a construction period even when operating economics are poor. The model stage must therefore show the full bridge and cannot interpret a financing-driven positive margin as evidence of profitability.

## Probability judgments

These are unconditional subjective judgments based on primary evidence, not empirical frequencies.

### S1 Repeatable scale — 30%

Supporting evidence:

- Horizon 1 is accepted, the 0.3 GW program is described as contracted and funded, and operating AI revenue reached $200 million.
- Approximately two-thirds of backlog is investment-grade.
- Recent contracts showed increasing multi-year pricing and prepayments as high as 90% of GPU capex.
- Existing energized sites and contract-specific funding are real, albeit time-boxed, moats.
- The NVIDIA partnership provides technical and commercial support, though not a purchase commitment. NVIDIA and IREN expressly describe the 5 GW amount as an intended deployment over time. [NVIDIA and IREN, “Strategic Partnership to Accelerate Deployment of up to 5 Gigawatts,” pp. 1–2](https://nvidianews.nvidia.com/_gallery/download_pdf/69fcf77b3d6332af6ab94912/)

Contrary evidence:

- Only 93 IT-MW operated at September 30.
- The 0.8 GW target requires financing beyond the sources currently described as committed.
- Three customers supplied 70% of Q1 revenue.
- No normalized positive owner-cash period or GPU replacement cycle has been demonstrated.
- CoreWeave and hyperscalers have materially greater operating scale and funding.
- ERCOT, BC and equipment suppliers can delay or reduce available capacity.

The 30% branch requires repeated post-valuation contracting, successful acceptance, financeability and retention after the current contract terms. It does not assume that the 35 GW pipeline converts.

### S2 Finite buildout — 43%

This is the largest probability because delivery of meaningful current capacity is better supported than either durable scale or a material failure:

- Horizon 1 is operating and the remaining initial program is late in construction.
- Current contracts and prepayments make orderly performance more likely than an immediate cancellation.
- Current lock-in and financing advantages naturally end with contract expiry, primarily around 2031.
- The company can pace the 0.8 GW build if financing, contracting or GPU availability is unattractive.
- Current evidence does not establish that renewals, pricing or customer prepayments will repeat across a full hardware cycle.

Contrary evidence is the post-quarter signing activity, rising pricing, 90% prepayments and the large existing power portfolio, all of which could turn a finite buildout into S1.

The branch assumes current cohorts are substantially accepted and no defined material reset occurs, but one or more scale/retention tests fail.

### S3 Contract reset — 20%

Supporting evidence:

- Concentration makes one customer or deployment economically material.
- Acceptance and service availability determine revenue and may create credits, refunds, reduced capacity or termination.
- Supplier shortages and a post-acceptance Microsoft design change have already altered delivery timing.
- Some AI customers are early-stage private companies.
- One-third of backlog is not investment-grade.
- Dedicated hardware can be difficult to remarket on equivalent terms.
- IREN’s transition history includes large impairments, showing that purpose-built compute assets can lose economic value rapidly.

Contrary evidence includes investment-grade counterparties, accepted Horizon 1 capacity, substantial customer prepayments, project funding and actual equity-market access.

The 20% branch requires a material contract/capacity failure that is not economically replaced in time, while equity, asset sales, refinancing or operating cash prevents creditor control.

### S4 Creditor control — 7%

Supporting evidence:

- $10.041 billion of debt principal, $18.947 billion of commitments and the $6 billion targeted FY2027 funding component create substantial execution dependence.
- $8.061 billion of debt is recourse.
- A failed Microsoft remarketing can produce direct parent obligations.
- GPU financing costs of approximately 9% and rapid obsolescence can make refinancing difficult after a contract failure.
- $6.431 billion of principal falls after FY2031, overlapping the expiry of important initial contracts.

Contrary evidence:

- The funded 0.3 GW program, two-thirds investment-grade backlog and customer prepayments reduce near-term mismatch.
- Cash plus restricted cash was $5.778 billion.
- Most convertibles have low coupons and later maturities.
- IREN has demonstrated access to equity funding and can slow uncommitted capex.
- Management concluded the company had at least twelve months’ liquidity.

The 7% branch requires more than an operating disappointment: a payment default, formal insolvency or coercive creditor recapitalization must occur.

### Probability arithmetic

```text
P(S4)                                      7.000000%
P(S3)                                     20.000000%
P(S1)                                     30.000000%
P(S2)                                     43.000000%
                                          -----------
Total                                    100.000000%

P(S3 | no S4)                             21.505376%
P(S1 | no S3 or S4)                       41.095890%
P(S2 | no S3 or S4)                       58.904110%
```

The conditional percentages merely reproduce the unconditional judgments; they were not used to rescale a deficient total.

## Partition rule

Periods are twelve-month periods from the valuation date, not fiscal years:

| Period | End date |
|---|---|
| P1 | November 11, 2027 |
| P2 | November 11, 2028 |
| P3 | November 11, 2029 |
| P4 | November 11, 2030 |
| P5 | November 11, 2031 |
| P6 | November 11, 2032 |
| P7 | November 11, 2033 |
| P8 | November 11, 2034 |
| P9 | November 11, 2035 |
| P10 | November 11, 2036 |

Definitions used in the tests:

- **Accepted capacity** means commissioned AI IT capacity placed in service, accepted where the customer contract requires acceptance, and producing recognized revenue. Land, grid applications, buildings without compute and management ARR targets do not count.
- **Material reset event** means at least one of:

  - pre-expiry cancellation, rejection, default or permanent capacity reduction affecting at least **50 IT-MW**, chosen because each Microsoft Horizon tranche is approximately that size;
  - loss or reduction of a customer group responsible for at least **15%** of the preceding twelve months’ AI revenue;
  - impairment or permanent abandonment of at least **25%** of preceding-quarter AI PP&E, excluding ordinary scheduled refresh and remaining Bitcoin-miner disposals.

- **Economic replacement** requires replacement within twelve months—or by P10 if earlier—with accepted capacity having at least 80% of the lost annual contractual revenue per IT-MW and at least 80% of its former customer-prepayment plus committed project-finance coverage. The 80% thresholds are partition judgments designed to distinguish ordinary repricing from a change in mechanism.
- **Creditor control** means bankruptcy, administration, receivership, liquidation, an uncured payment default after contractual grace periods, or a creditor-led exchange/recapitalization in which pre-transaction ordinary holders retain less than 50% of the economic interest in the continuing business. An ordinary public equity issuance, even if highly dilutive, is not by itself creditor control.

At every P1–P10 endpoint, apply these tests in order:

1. **S4 Creditor control first.** If a creditor-control event occurred at any time through that endpoint, assign S4. S4 overrides an earlier operating classification because the capital structure through which common holders own the business has changed.
2. **S3 Contract reset second.** If no S4 occurred, assign S3 when a material reset event has not received an economic replacement within twelve months or by P10. A delay or design change that is cured and accepted without crossing these tests remains in S1 or S2.
3. **S1 Repeatable scale third.** If neither S4 nor S3 applies, assign S1 only if all of the following are observed:

   - by P5, at least **1.0 GW** of accepted, revenue-producing AI IT capacity;
   - at least **0.4 GW** of that capacity comes from contracts executed after November 11, 2026 with at least two unaffiliated customer groups; and
   - accepted contracted capacity is at least **0.8 GW** at three or more P6–P10 endpoints, including P10. Renewals and replacement contracts count.

4. **S2 Finite buildout is the residual.** Every future with no S4 or S3 event that fails one or more S1 scale or retention tests is S2. This includes orderly delivery and expiry of current contracts, paced expansion, limited renewals, or late capacity additions insufficient to establish repeatability during the forecast.

Cross-cutting shocks are assigned by consequence:

- A macro, cyber, export-control, regulatory, power, supplier or community shock causing creditor control goes to S4.
- The same shock causing the defined unreplaced contract or asset reset goes to S3.
- If it merely changes timing, cost, pricing or capacity without triggering S3/S4, it changes the economics inside S1 or S2.
- Normal contract expiry without default is S2 unless the S1 renewal tests are met.

Pairwise overlap test:

- **S1/S2:** separated by the explicit S1 scale and retention tests; S2 is the residual.
- **S1/S3:** any qualifying unreplaced reset is tested before scale, so both cannot apply.
- **S1/S4:** creditor control is tested first and overrides scale.
- **S2/S3:** a qualifying unreplaced reset is S3; orderly under-scale performance is S2.
- **S2/S4:** creditor control is tested first.
- **S3/S4:** creditor control takes precedence; S3 contains only solvent resets.

The ordered tests plus the S2 residual cover every possible future exactly once.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **S1** | **Repeatable scale** | At least 1.0 GW accepted by P5, including at least 0.4 GW under post-valuation contracts with two customer groups; at least 0.8 GW retained at three P6–P10 endpoints including P10. Durable revenue density principally $11–$22m per IT-MW. P6–P10 owner-cash margin **8%–15% judgment** after full reinvestment. Customer prepayments and project debt remain repeatable, with equity/data-center finance funding the residual. | **30%** | Accepted Horizon 1, funded 0.3 GW, investment-grade backlog and recent 90% prepayment evidence support the mechanism. Limited operating scale, the $6bn targeted funding component, competition, concentration and no completed refresh cycle argue against making it the leading outcome. | Leading evidence by **P5**; final retention test at **P10** |
| **S2** | **Finite buildout** | Current and selected additional cohorts operate, generally peaking around 0.25–0.8 GW, but scale or retention tests fail. Contract revenue declines or becomes episodic after initial five-year terms. Ten-year cumulative owner-cash margin **(2%)–5% judgment**. IREN paces expansion and uses current commitments, selective project finance and possible equity rather than financing the whole target. | **43%** | Current funded contracts support substantial operation, while evidence for repeatable renewals beyond approximately 2031 remains insufficient. This path needs neither a cancellation nor a financing crisis. | Final at **P10**, although failure of the P5 scale test is an early indicator |
| **S3** | **Contract reset** | A material customer, supplier, power, technology or delivery failure causes an unreplaced cancellation, rejection, impairment or lower-priced remarketing, but IREN remains solvent. P1–P5 owner-cash margin **(15%)–0% judgment** and ten-year cumulative margin normally negative. Financing shifts to refunds, asset-backed borrowing, equity and constrained reinvestment. | **20%** | Customer concentration, acceptance conditions, early-stage counterparties, supplier delays, obsolescence and parent exposure support the path. Investment-grade contracts, prepayments and equity access prevent it from automatically becoming S4. | When the replacement window expires, subject to S4 precedence through **P10** |
| **S4** | **Creditor control** | An uncured default, formal insolvency, liquidation or creditor-led recapitalization transfers control or most economics away from existing ordinary holders. Owner cash is negative through the trigger; later cash belongs to a reorganized structure. | **7%** | Debt, commitments, recourse exposure and contract-linked parent guarantees create a real but secondary tail. Cash, funded current cohorts, low-coupon convertibles, equity access and pacing flexibility keep it below the solvent paths. | Immediately observable upon the triggering event; final by **P10** |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Microsoft delivery delay or alleged cancellation | Data Center Dynamics reporting and Macquarie’s Paul Golding in Q1 call Q&A. [Data Center Dynamics, “Microsoft design change delays IREN’s data center delivery in Texas”](https://www.datacenterdynamics.com/en/news/microsoft-design-change-delays-irens-data-center-delivery-in-texas/); [Q1 FY2027 call transcript, Paul Golding Q&A](https://stockanalysis.com/stocks/iren/transcripts/740046-q1-2027/) | Horizon 1 was accepted; Horizon 2–4 had contractual grace periods, and management attributed the revised January/February timing to a Microsoft-requested network change and supplier timing. [IREN 2026 10-K, pp. 38–39 and 110](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm); [Q1 results, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) | **Conditions S1/S2 and can drive S3.** The stronger cancellation claim is rejected because no primary evidence supports it. |
| $6 billion FY2027 funding requirement | Investor forums, sell-side discussion, and Goldman Sachs’ Michael Ng in the call Q&A. [Q1 call transcript, Michael Ng Q&A](https://earningscalls.dev/transcripts/iren-limited_iren_earnings_call_transcript_2026-11-05) | Planned remaining capex is $15bn, with $9bn of cash/committed financing/prepayments and $6bn of targeted sources subject to market conditions; construction can be paced. [IREN Q1 results, p. 2 and assumptions 5 and 12](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) | **Drives S1 versus S2 and conditions S4.** It is not a current default but makes the 0.8 GW target conditional. |
| Backlog quality versus GAAP revenue | Analysts, investor forums and management announcements | Filed RPO is $6.347bn and aggregate lease contract value $13.957bn; headline backlog also includes estimated future amounts and requires delivery and service availability. [IREN Q1 10-Q, Note 15](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer); [Q1 results, assumptions 3–4](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) | **Conditions every operating outcome.** Backlog is not treated as guaranteed revenue or an independent outcome. |
| Investment-grade customers versus prepayment from lower-credit customers | Cantor Fitzgerald’s Brett Knobloch in Q1 call Q&A | Two-thirds of backlog is investment-grade; three current customers supplied 70% of revenue; recent prepayments reached 90% of GPU capex. [Q1 call transcript, Brett Knobloch Q&A](https://www.benzinga.com/news/26/11/62962064/iren-q1-2027-earnings-call-transcript); [IREN Q1 10-Q, Note 15](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer) | **Drives S3 and conditions S1/S2 financing.** Prepayment lowers deployment exposure but does not remove later payment or concentration risk. |
| NVIDIA “up to 5 GW” partnership | NVIDIA/IREN announcement and trade coverage | The parties intend to support up to 5 GW; NVIDIA received a conditional five-year right to buy up to 30m shares at $70, linked to GPU deliveries and regulation. [NVIDIA and IREN partnership release, pp. 1–2](https://nvidianews.nvidia.com/_gallery/download_pdf/69fcf77b3d6332af6ab94912/); [IREN 2026 10-K, Recent Developments](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm) | **Conditions S1; standalone outcome rejected.** It is support and prospective alignment, not a committed 5 GW purchase or protected moat. |
| Rising pricing and illustrative payback | Management announcement and analyst questions about hardware-cost pass-through | Q1 three-year pricing was $19m–$23m per IT-MW, five-year pricing about $17m, and post-quarter contracts $22m–$40m; the $60m/IT-MW capex and payback figures are explicitly illustrative. [IREN Q1 call transcript, prepared remarks and hardware-pricing Q&A](https://stockanalysis.com/stocks/iren/transcripts/740046-q1-2027/); [Q1 presentation, pp. 8–9](https://iren.gcs-web.com/static-files/f80da6ea-9d04-489c-ba7f-52f4b38e6680) | **Conditions S1/S2 economics.** The $40m figure is short-term and rejected as a durable revenue assumption. |
| ERCOT and community constraints | Regulator announcements, news and Goldman Sachs call Q&A | Sweetwater is conditionally included; Batch Zero applicants face verification; ERCOT tracks over 438 GW of requests. [ERCOT Batch Zero release](https://www.ercot.com/news/release/06182026-puct-approves-ercots); [ERCOT verification notice](https://www.ercot.com/services/comm/mkt_notices/M-A090926-01) | **Conditions S1/S2 and can drive S3.** Regulatory or community opposition is cross-cutting, with assignment based on its observable consequence. |
| British Columbia power allocation | Provincial announcement and regulatory discussion | New AI capacity is capped at an aggregate 300 MW for the first two years and allocated competitively, subject to specified exceptions and readiness tests. [British Columbia regulation, §§2–4](https://www.bclaws.gov.bc.ca/civix/document/id/complete/statreg/8_2026) | **Conditions S1/S2.** It increases the value of existing energized connections while limiting new expansion. |
| Specialized-cloud competition and financing intensity | Sell-side and trade discussion of “neocloud” economics | CoreWeave reported 1.7 GW active power and $132.5bn backlog, but also $846m quarterly interest expense, a $709m net loss and $37bn–$39bn planned annual capex. [CoreWeave Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm) | **Conditions S1–S3; standalone industry outcome rejected.** It supports demand and entry while demonstrating the financing and margin burden. |
| Mirantis software layer | Management announcement and company presentations | IREN paid approximately $544m, principally in shares, to acquire Mirantis and describes it as adding orchestration, management and support capabilities. [IREN 2026 10-K, Recent Developments and Note 9](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm) | **Conditions S1; standalone outcome rejected.** No protected customer lock-in, standalone economics or network effect has yet been demonstrated. |
| Bitcoin exit | Management guidance and company filing | Bitcoin revenue declined to $28m in Q1 and management aims to have substantially completed the transition away from mining. [IREN Q1 results, p. 1](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm); [IREN 2026 10-K, Business](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm) | **Rejected as a separate outcome.** Residual mining cash, additional disposal proceeds or impairments remain conditions within the four paths. |